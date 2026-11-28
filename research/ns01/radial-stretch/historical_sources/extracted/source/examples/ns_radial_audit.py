"""Fixed-source radial resolvent audit; analytic proof is in NS_RADIAL_ENVELOPE.md.

Numerical quadrature is a diagnostic, never an all-parameter certificate.
Lean checks only explicitly conditional scalar composition lemmas.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time

import mpmath as mp
from brk_mcp.storage import Store
from examples.register_ns_recovery import RESEARCH, protected_rows

ROOT = Path(__file__).resolve().parents[1]
PIN = 'fc4f59e577feb1a4956671bc04ac18aaaf8cd842'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def quadrature(f, breaks, degree=4):
    return mp.quadgl(f, sorted(set(breaks)), maxdegree=degree)


def diagnostics():
    mp.mp.dps = 20
    rows = []
    for literal in ['0.0001', '0.01', '0.1', '1', '3', '10', '100']:
        x = mp.mpf(literal)
        I, K = mp.besseli(1, x), mp.besselk(1, x)
        left = K**2/x**2*quadrature(lambda y: y**3*mp.besseli(1, y)**2, [0, min(x, 1), x])
        points = [x, x+1, x+8, x+40]
        if x < 1:
            points.extend([v for v in [mp.mpf('.001'), mp.mpf('.01'), mp.mpf('.1'), mp.mpf('1')] if v > x])
        right = I**2/x**2*quadrature(lambda y: y**3*mp.besselk(1, y)**2, points)
        F = left+right
        y = x+40
        tail_bound = I**2/x**2*9*mp.exp(-2*y)*(y*y/2+y/2+mp.mpf(1)/4)
        scaled = F/min(1, 1/x)
        assert 0 < scaled < 24 and tail_bound < mp.mpf('1e-25')
        rows.append({'x': literal, 'F_truncated': str(F), 'F_over_min': str(scaled),
                     'analytic_upper_bound_on_omitted_tail': str(tail_bound)})
    # Independent ODE/Wronskian diagnostics and a manufactured solution.
    wronskians, manufactured = [], []
    for literal in ['0.1', '1', '3']:
        x = mp.mpf(literal)
        Ip = mp.diff(lambda t: mp.besseli(1, t), x)
        Kp = mp.diff(lambda t: mp.besselk(1, t), x)
        wr = mp.besseli(1, x)*Kp-Ip*mp.besselk(1, x)+1/x
        assert abs(wr) < mp.mpf('1e-17')
        wronskians.append({'x': literal, 'I_Kprime_minus_Iprime_K_plus_1_over_x': str(wr)})
        def kernel(s):
            return (s/x)*mp.besseli(1, min(s, x))*mp.besselk(1, max(s, x))
        def h(s):
            return (9-4*s*s)*mp.exp(-s*s)
        value = quadrature(lambda s: kernel(s)*h(s)*s, [0, x, 6, 12])
        expected = mp.exp(-x*x)
        error = abs(value-expected)
        assert error < mp.mpf('1e-8')
        row = {'r': literal, 'computed': str(value), 'expected_exp_minus_r_squared': str(expected),
               'absolute_error': str(error)}
        if x == 1:
            wrong = quadrature(lambda s: kernel(s)*h(s)*s**3, [0, x, 6, 12])
            assert abs(wrong-expected) > mp.mpf('.01')
            row['wrong_extra_radial_weight_value'] = str(wrong)
            row['wrong_measure_detected'] = True
        manufactured.append(row)
    # Higher quadrature order cross-check, not a rigorous quadrature interval.
    x = mp.mpf(1)
    refined = mp.besselk(1, x)**2*quadrature(lambda y: y**3*mp.besseli(1,y)**2, [0,1],5)
    refined += mp.besseli(1,x)**2*quadrature(lambda y: y**3*mp.besselk(1,y)**2,[1,2,9,41],5)
    assert abs(refined-mp.mpf(rows[3]['F_truncated'])) < mp.mpf('1e-8')
    return {'mpmath_version': mp.__version__, 'precision_decimal_digits': mp.mp.dps,
            'quadrature': 'Gauss-Legendre, maxdegree 4; one maxdegree 5 cross-check',
            'point_count': len(rows), 'samples': rows, 'wronskians': wronskians,
            'manufactured_solution': 'v=exp(-r^2), h=(9-4*r^2)*exp(-r^2), kappa=1',
            'manufactured_checks': manufactured, 'refined_F_at_1': str(refined),
            'rigorous_numerical_interval': False, 'universal_proof_from_samples': False}


def run(out, db_path):
    out = Path(out).resolve()
    out.mkdir(parents=True, exist_ok=False)
    started = time.perf_counter()
    store = Store(db_path)
    before = store.state(RESEARCH)
    protected = protected_rows(store)
    parents = [store.candidate(RESEARCH, n) for n in [13,14]]
    if [p['payload'].get('record_type') for p in parents] != ['historical-consumer-recovery', 'historical-ns-budget-and-elliptic-audit']:
        raise ValueError('Unexpected parent source records')
    source = ROOT/'analysis_case/NSRadialEnvelope.lean'
    frozen = out/'FrozenRadialEnvelope.lean'
    frozen.write_bytes(source.read_bytes())
    env = dict(os.environ)
    env.pop('LEAN_PATH', None)
    env.pop('LEAN_SRC_PATH', None)
    lake = Path(os.environ['USERPROFILE'])/'.elan/bin/lake.exe'
    def execute(args):
        return subprocess.run(args, cwd=ROOT/'analysis_case', env=env,
                              capture_output=True, text=True, encoding='utf-8', timeout=150)
    version = execute([str(lake), 'env', 'lean', '--version'])
    commit = execute(['git','-C',str(ROOT/'analysis_case/.lake/packages/mathlib'),'rev-parse','HEAD'])
    if version.returncode or 'version 4.36.0,' not in version.stdout or commit.returncode or commit.stdout.strip() != PIN:
        raise RuntimeError('Pinned Lean/mathlib unavailable; unverified')
    result = execute([str(lake), 'env', 'lean', str(frozen)])
    log = result.stdout+result.stderr
    (out/'lean.log').write_text(version.stdout+log, encoding='utf-8')
    if result.returncode or 'error:' in log or 'warning:' in log:
        raise RuntimeError('Lean rejected source; see lean.log')
    axioms = {}
    for name in ['near_region','far_region','combine_regions','evaluation_bound']:
        match = re.search(r"'BRKRadialEnvelope\."+name+r"' depends on axioms: \[([^\]]*)\]",log)
        if not match:
            raise ValueError('Missing axiom output '+name)
        used = {s.strip() for s in match[1].split(',') if s.strip()}
        if not used <= {'propext','Classical.choice','Quot.sound'}:
            raise ValueError('Unexpected axioms')
        axioms[name] = sorted(used)
    numeric = diagnostics()
    (out/'numerical.json').write_text(json.dumps(numeric,indent=2),encoding='utf-8')
    document = ROOT/'NS_RADIAL_ENVELOPE.md'
    document_bytes = document.read_bytes()
    (out/'analytic-proof.md').write_bytes(document_bytes)
    payload = {
        'record_type': 'ns-radial-resolvent-analytic-audit', 'parent_candidates': [13,14],
        'historical_source_sha256': parents[0]['payload']['source']['sha256'],
        'source_provenance': 'new local derivation from standard Bessel identities, not recovered original full proof',
        'analytic_statement': '|k^2*(k^2-A_r)^(-1)h(r)|^2 <= 24*k^2*min(1,1/(abs(k)*r))*||h||_L2(rdr)^2',
        'derived_sufficient_relation': 'Q_R <= 24*M_R under disclosed Fourier/elliptic/regularity hypotheses',
        'bound_status': 'analytic derivation with conditional scalar sublemmas Lean checked; full operator theorem not Lean verified',
        'constant': 24, 'constant_optimality_claim': False,
        'domain': 'R3 axisymmetric; whole axial line; r>0, k!=0; regular-axis and decaying-infinity Green inverse',
        'source_space': 'L2((0,infinity),r dr), not L2(r^3 dr)',
        'initial_proof_class': 'smooth compactly supported radial source away from axis; point evaluations extend by L2(rdr) density',
        'consumer_activation': 'not_authorized', 'binding_status': 'unresolved',
        'domain_compatible_with_active_study': False,
        'formal_settlement': False, 'full_operator_statement_lean_verified': False,
        'creates_transport_certificate': False, 'reverse_implication': 'not-established', 'scc': 'not-established',
        'formal_scope': 'conditional near/far arithmetic, min envelope, and scalar Cauchy-Schwarz composition only',
        'formalization_gaps': ['Bessel function definitions and integral representation bounds',
                               'Green inverse formula, axis and infinity boundary conditions',
                               'weighted L2 Cauchy-Schwarz and source-space density extension',
                               'Fourier-Plancherel, measurability and Tonelli for concrete PDE fields',
                               'analytic-to-frozen-core target binding'],
        'remaining_consumer_debts': ['moving-band time integrability or joint viscous absorption',
                                     'original exact consumer and pointwise-vs-cumulative acceptance',
                                     'joint dissipation allocations and all remaining nonlinear terms'],
        'information_loss': 'Q and M discard signed interaction cancellations; only a sufficient route, not a replacement objective',
        'lean_version': version.stdout.strip(), 'mathlib_commit': PIN,
        'actual_axiom_dependencies': axioms,
        'lean_source_sha256': sha(frozen.read_bytes()),
        'lean_log_sha256': sha((out/'lean.log').read_bytes()),
        'analytic_proof_sha256': sha(document_bytes), 'numerical_sha256': sha((out/'numerical.json').read_bytes()),
        'numerical_summary': {'samples': numeric['point_count'], 'wrong_radial_measure_detected': True,
                              'universal_proof_from_samples': False},
        'operation': 'local explicit AUDIT; no automatic router authorization claimed',
        'model_tokens': None, 'model_cost_usd': None,
        'wall_seconds_before_registration': time.perf_counter()-started,
        'sources': ['https://dlmf.nist.gov/10.32#E2', 'https://dlmf.nist.gov/10.32#E8',
                    'https://dlmf.nist.gov/10.32#E9', 'https://dlmf.nist.gov/10.28#E2'],
    }
    run_hash = sha(json.dumps(payload,sort_keys=True).encode())
    receipt = store.submit(RESEARCH,before['head'],'ns-radial-audit-'+run_hash[:24],'note',payload)
    stored = store.candidate(RESEARCH,receipt['candidate_id'])
    after = store.state(RESEARCH)
    checks = {'protected_tables_unchanged': protected_rows(store)==protected,
              'core_state_unchanged': {k:v for k,v in before.items() if k!='candidate_count'}==
                                      {k:v for k,v in after.items() if k!='candidate_count'},
              'candidate_payload_exact': stored['payload']==payload,
              'candidate_unverified': stored['evidence_status']=='candidate-unverified',
              'real_lean_passed': result.returncode==0,
              'numerical_diagnostics_passed': True}
    report = {'receipt':receipt,'checks':checks,'before':before,'after':after,
              'new_settlements':0,'consumer_changed':False,'full_operator_lean_verified':False}
    for name,obj in [('candidate.json',payload),('report.json',report)]:
        (out/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2),encoding='utf-8')
    if not all(checks.values()):
        raise AssertionError(checks)
    return {'receipt':receipt,'checks':checks,'new_settlements':0}


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--db',default=str(ROOT/'data/brk.sqlite3'))
    p.add_argument('--out',required=True)
    args=p.parse_args()
    print(json.dumps(run(args.out,args.db),indent=2))
