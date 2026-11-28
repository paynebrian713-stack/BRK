"""Fixed local analytic audit: symbolic identities and genuine Lean sublemmas.

No submitted code execution, full NS formalization, or settlement adapter.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time

import sympy as sp
from brk_mcp.storage import Store
from examples.register_ns_recovery import RESEARCH, protected_rows

ROOT = Path(__file__).resolve().parents[1]
PIN = 'fc4f59e577feb1a4956671bc04ac18aaaf8cd842'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def symbolic_checks():
    r = sp.Symbol('r', positive=True)
    z = sp.Symbol('z', real=True)
    phi = sp.Function('phi')(r, z)
    ur = -r*sp.diff(phi, z)
    uz = 2*phi+r*sp.diff(phi, r)
    U = ur/r
    omega = (sp.diff(ur, z)-sp.diff(uz, r))/r
    div = sp.simplify(sp.diff(r*ur, r)/r+sp.diff(uz, z))
    residual = sp.simplify(sp.diff(U, r, 2)+3/r*sp.diff(U, r)+sp.diff(U, z, 2)-sp.diff(omega, z))
    assert div == 0 and residual == 0
    # Smooth finite-energy, divergence-free instantaneous field, not an NS trajectory.
    f = r*sp.exp(-r*r-z*z)
    def integ(expr):
        return sp.simplify(sp.integrate(sp.integrate(expr, (z, -sp.oo, sp.oo)), (r, 0, sp.oo)))
    H = integ(f*f/r)
    Z = integ(sp.diff(f, z)**2*r)
    B = sp.integrate(r*r*sp.exp(-2*r*r), (r, 0, sp.oo))
    assert sp.simplify((H+Z)/B) == 3
    return {'streamfunction_divergence_residual': str(div),
            'L5_U_minus_Omega_z': str(residual),
            'instantaneous_swirl_example': 'u_theta=r*exp(-r^2-z^2), u_r=u_z=0',
            'H_infinite': str(H), 'Z_infinite': str(Z), 'B_infinite': str(B),
            'H_plus_Z_over_B': '3',
            'example_is_ns_solution_trajectory': False,
            'scope': 'exact symbolic identities and one analytic test field; not a universal PDE proof'}


def run(out, db_path):
    started = time.perf_counter()
    out = Path(out).resolve()
    out.mkdir(parents=True, exist_ok=False)
    store = Store(db_path)
    before = store.state(RESEARCH)
    protected = protected_rows(store)
    parent = store.candidate(RESEARCH, 13)
    if parent['payload'].get('record_type') != 'historical-consumer-recovery':
        raise ValueError('Historical candidate 13 does not match expected source')
    source = ROOT/'analysis_case/NSIndependentBudget.lean'
    frozen = out/'FrozenNSBudget.lean'
    frozen.write_bytes(source.read_bytes())
    env = dict(os.environ)
    env.pop('LEAN_PATH', None)
    env.pop('LEAN_SRC_PATH', None)
    lake = Path(os.environ['USERPROFILE'])/'.elan/bin/lake.exe'
    def execute(args):
        return subprocess.run(args, cwd=ROOT/'analysis_case', env=env,
                              capture_output=True, text=True, encoding='utf-8', timeout=150)
    version = execute([str(lake), 'env', 'lean', '--version'])
    commit = execute(['git', '-C', str(ROOT/'analysis_case/.lake/packages/mathlib'), 'rev-parse', 'HEAD'])
    if version.returncode or 'version 4.36.0,' not in version.stdout or commit.stdout.strip() != PIN:
        raise RuntimeError('Pinned Lean/mathlib mismatch; no verification claimed')
    result = execute([str(lake), 'env', 'lean', str(frozen)])
    log = result.stdout+result.stderr
    (out/'lean.log').write_text(version.stdout+log, encoding='utf-8')
    if result.returncode or 'warning:' in log or 'error:' in log:
        raise RuntimeError('Lean check failed; see lean.log')
    axioms = {}
    for name in ['slice_budget', 'independent_time_budget', 'fixed_frequency_density']:
        match = re.search(r"'BRKNSBudget\."+name+r"' depends on axioms: \[([^\]]*)\]", log)
        if not match:
            raise ValueError('Missing actual axiom output: '+name)
        used = {s.strip() for s in match[1].split(',') if s.strip()}
        if not used <= {'propext', 'Classical.choice', 'Quot.sound'}:
            raise ValueError('Unexpected axioms: '+repr(used))
        axioms[name] = sorted(used)
    symbolic = symbolic_checks()
    (out/'symbolic.json').write_text(json.dumps(symbolic, indent=2), encoding='utf-8')
    payload = {
        'record_type': 'historical-ns-budget-and-elliptic-audit',
        'parent_candidate_id': 13,
        'source_sha256': parent['payload']['source']['sha256'],
        'evidence_level': 'analytic derivation plus Lean-verified conditional sublemmas and symbolic identities',
        'formal_scope': 'real scalar budget composition, abstract measure integral monotonicity, positive-frequency density bound',
        'lean_version': version.stdout.strip(), 'mathlib_commit': PIN,
        'lean_source_sha256': sha(frozen.read_bytes()), 'lean_log_sha256': sha((out/'lean.log').read_bytes()),
        'actual_axiom_dependencies': axioms,
        'symbolic_checks': symbolic,
        'analytic_result': 'B_R <= H_R+Z_R <= full cylindrical gradient dissipation; integral B_R <= E0/nu',
        'assumptions': ['whole axial line; H1 axial slices almost everywhere',
                        'cylindrical swirl geometric term and axial derivative integrable',
                        'unforced NS basic energy inequality in consistent suppressed-2pi units',
                        'E0 = one half initial squared L2 norm in dmu',
                        'unitary axial Fourier convention for the separate low-frequency deduction'],
        'formalization_gaps': ['one-dimensional Sobolev slice inequality',
                              'weighted radial Cauchy-Schwarz, Tonelli and essential supremum measurability',
                              'cylindrical Cartesian gradient identity and NS energy inequality',
                              'Fourier-Plancherel and PDE-to-abstract-integral bridge'],
        'elliptic_relation': '(d_rr+3/r*d_r+d_zz) U = d_z Omega',
        'Q_R_le_C_M_R_status': 'conditional reduction only; uniform radial resolvent evaluation estimate unproved here',
        'remaining_resolvent_lemma': '|k^2*(k^2-d_rr-3/r*d_r)^(-1)h(r)|^2 <= C*k^2*min(1,1/(abs(k)*r))*||h||_L2(rdr)^2',
        'resolvent_domain': 'regular axis branch and decaying infinity branch; same universal C for all r>0, k!=0',
        'non_equivalence': 'no reverse implication or SCC certificate',
        'budget_double_counting_warning': 'an independent Gronwall coefficient uses the already available energy budget; no additional dissipation spending slot is created',
        'domain_compatible_with_active_study': False,
        'consumer_activation': 'not_authorized', 'binding_status': 'unresolved',
        'formal_settlement': False, 'full_ns_statement_lean_verified': False,
        'operation': 'local explicit AUDIT; not claimed as automatic router execution',
        'model_tokens': None, 'model_cost_usd': None,
        'local_wall_seconds_before_registration': time.perf_counter()-started,
    }
    # A rerun measures a new execution; its timing belongs to that run's record.
    run_digest = sha(json.dumps(payload, sort_keys=True).encode('utf-8'))
    receipt = store.submit(RESEARCH, before['head'], 'ns-budget-audit-'+run_digest[:24], 'note', payload)
    stored = store.candidate(RESEARCH, receipt['candidate_id'])
    after = store.state(RESEARCH)
    checks = {'protected_tables_unchanged': protected_rows(store) == protected,
              'core_state_unchanged': {k:v for k,v in before.items() if k!='candidate_count'} ==
                                      {k:v for k,v in after.items() if k!='candidate_count'},
              'payload_readback_exact': stored['payload'] == payload,
              'submission_unverified': stored['evidence_status'] == 'candidate-unverified',
              'real_lean_exit_zero': result.returncode == 0,
              'symbolic_residuals_zero': symbolic['L5_U_minus_Omega_z'] == '0' and symbolic['streamfunction_divergence_residual'] == '0'}
    report = {'receipt': receipt, 'checks': checks, 'before': before, 'after': after,
              'new_settlements': 0, 'consumer_changed': False, 'full_ns_statement_lean_verified': False}
    for name, value in [('candidate.json', payload), ('report.json', report)]:
        (out/name).write_text(json.dumps(value, ensure_ascii=False, indent=2), encoding='utf-8')
    if not all(checks.values()):
        raise AssertionError(checks)
    return {'receipt': receipt, 'checks': checks, 'new_settlements': 0}


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--db', default=str(ROOT/'data/brk.sqlite3'))
    p.add_argument('--out', required=True)
    args = p.parse_args()
    print(json.dumps(run(args.out, args.db), indent=2))
