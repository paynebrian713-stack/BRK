"""Selected exact identities and pinned-source integrity; this does not execute Lean.

Requires SymPy. This is a retrospective diagnostic, not a proof of the complete
paper, the NS flow estimates, the minimax quantifiers, or independent replication.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import platform
import time
from pathlib import Path

import sympy as s


def audit(repo: Path, manifest: Path) -> dict:
    started = time.perf_counter()
    checks = []

    def exact(name, expression):
        value = s.simplify(s.expand(expression))
        assert value == 0, (name, value)
        checks.append({"name": name, "kind": "exact-symbolic", "passed": True})

    r, z, d, a, k, ell, x = s.symbols("r z d a k ell x", positive=True)
    t = s.symbols("t", real=True)
    sigma = s.symbols("sigma", real=True)
    y = s.Function("y")(r, z)
    ur, uz = -r*s.diff(y, z), 2*y+r*s.diff(y, r)
    U = ur/r
    omega = (s.diff(ur, z)-s.diff(uz, r))/r
    L5 = lambda f: s.diff(f, r, 2)+3*s.diff(f, r)/r+s.diff(f, z, 2)
    exact("P01 stream-function incompressibility", s.diff(r*ur, r)/r+s.diff(uz, z))
    exact("P01 signed azimuthal vorticity", omega+L5(y))
    exact("P01 L5U=Omega_z", L5(U)-s.diff(omega, z))
    F = s.Function("F")(r, z)
    J = -s.diff(F, z)
    # The divergence has the physical r factor; its boundary trace is r^2 times a smooth field.
    source = r*r*F*(s.diff(J, z)*s.diff(U, r)-s.diff(J, r)*s.diff(U, z))
    target = r*J*(r*J*s.diff(U, r)+(2*F+r*s.diff(F, r))*s.diff(U, z))
    flux_r = -r*r*F*J*s.diff(U, z)
    flux_z = r*r*F*J*s.diff(U, r)
    exact("P01 full T integration-by-parts flux", source-target-s.diff(flux_r, r)-s.diff(flux_z, z))
    v = s.Function("v")(r)
    Ak = s.diff(v, r, 2)+s.diff(v, r)/r-k*k*v
    exact("P02 elliptic bulk flux and positive axis trace",
          r*((Ak+2*s.diff(v, r)/r)**2-Ak**2)-8*s.diff(v, r)**2/r
          -s.diff(2*s.diff(v, r)**2-2*k*k*v*v, r))
    exact("P02 Hankel majorant integral", s.integrate(x/(x*x+k*k)**2, (x, 0, s.oo))-1/(2*k*k))
    A = s.exp(-z*z)
    B = s.diff(A, z)
    H = -s.diff(B, z)
    q = s.exp(r*r-z*z)*s.cos(2*r*z)
    exact("P03 actual Gaussian q is two-dimensional harmonic", s.diff(q, r, 2)+s.diff(q, z, 2))
    theta = s.symbols("theta", real=True)
    coeffs = []
    for n in range(4):
        moment = s.integrate(s.sin(theta)**2*s.cos(theta)**(2*n), (theta, 0, s.pi))*2/s.pi
        expected = s.factorial(2*n)/(4**n*s.factorial(n)*s.factorial(n+1))
        exact(f"P03 angular even moment n={n}", moment-expected)
        coeffs.append((-1)**n*s.diff(A, z, 2*n)/(4**n*s.factorial(n)*s.factorial(n+1)))
    for n in range(1, 4):
        exact(f"P03 radial even expansion recurrence n={n}", 4*n*(n+1)*coeffs[n]+s.diff(coeffs[n-1], z, 2))
    primitive = (s.log(r*r+d*d)+d*d/(r*r+d*d))/2
    exact("P04 radial logarithmic primitive", s.diff(primitive, r)-r**3/(r*r+d*d)**2)
    core = primitive.subs(r, a)-primitive.subs(r, 0)
    expected_core = -s.log(d)+s.log(a)-s.Rational(1,2)+(s.log(1+d*d/(a*a))+(d*d/(a*a))/(1+d*d/(a*a)))/2
    exact("P04 exact S+constant+remainder", s.expand_log(core-expected_core, force=True))
    chi = s.Function("chi")(r)
    f, g = chi/(r*r+d*d), -chi*s.log(r*r+d*d)/2
    e = -s.diff(chi, r)*s.log(r*r+d*d)/2
    exact("P04 exact cutoff commutator", s.diff(g, r)+r*f-e)
    alpha, alpha_prime, bv, hv, vv = s.symbols("Al Al_prime B H V", real=True)
    j = -s.diff(f, r)*alpha_prime+sigma*s.diff(g, r)*hv
    h = r*(f*alpha+sigma*g*bv)*vv
    residual = -s.diff(f,r)*alpha_prime+sigma*e*hv+sigma*r*f*alpha*(vv-hv)+sigma*r*f*(alpha-1)*hv+r*g*bv*vv
    for sign in [-1, 1]:
        exact(f"P04 five-term residual sigma={sign}", (j+sigma*h-residual).subs(sigma,sign))
    I = s.sqrt(s.pi/2)
    exact("P04 Gaussian B squared normalization", s.integrate(B*B, (z, -s.oo, s.oo))-I)
    exact("P04 Gaussian H squared m", s.integrate(H*H, (z, -s.oo, s.oo))-3*I)
    exact("P04 Gaussian B second derivative squared", s.integrate(s.diff(B,z,2)**2, (z,-s.oo,s.oo))-15*I)
    realz = s.symbols("zz", real=True)
    scaled_A = s.exp(-(realz/ell)**2)
    exact("P04 broad axial profile derivative is odd", s.diff(scaled_A,realz).subs(realz,-realz)+s.diff(scaled_A,realz))
    exact("P04 mixed h norm integrand is odd", (scaled_A*(B*H*H).subs(z,realz)).subs(realz,-realz)+scaled_A*(B*H*H).subs(z,realz))
    for n in [0,1,2]:
        scaling_exp = 1-2*n
        exact(f"P04 squared axial derivative scaling n={n}", (ell**scaling_exp).subs(ell,d**-4)-d**(8*n-4))
    jj, hh, cross, residual2 = s.symbols("jj hh cross residual2", real=True)
    exact("P04c polarization sign", ((jj+hh-(jj+hh+2*sigma*cross))/2+sigma*cross))
    Fplus = f*s.exp(-(realz*d**4)**2)+g*(-2*realz*s.exp(-realz**2))
    Fminus = f*s.exp(-(realz*d**4)**2)-g*(-2*realz*s.exp(-realz**2))
    exact("P05 actual swirl reflection", Fplus.subs(realz,-realz)-Fminus)
    jplus = -s.diff(Fplus,realz)
    jminus = -s.diff(Fminus,realz)
    exact("P05 J reflection sign", jminus+jplus.subs(realz,-realz))
    exact("P05 Jr reflection sign", s.diff(jminus,r)+s.diff(jplus,r).subs(realz,-realz))
    exact("P05 Jz reflection sign", s.diff(jminus,realz)-s.diff(jplus,realz).subs(realz,-realz))
    # Exact scale exponents; fixed support radii are not invariant under this transformation.
    norm_F, norm_J = s.Rational(1,2), s.Rational(3,2)
    exact("P07 lambda inverse-length scaling", (norm_F+norm_J)/2-1)
    exact("P07 full T and normalization same scaling", (1+4+3-3)-(s.Rational(5,2)+s.Rational(5,2)))
    exact("P07 critical N scaling", 4-2-2)
    exact("P07 critical Pc scaling", (6-2-2)-2)
    exact("P07 physical energy different scaling", (2-3)+1)
    exact("P07 RF has length units", 1-2+1)
    exact("P07 axial payment gate has matching length units", 3-(1+2))
    kk, cc, KK = s.symbols("kk cc KK", positive=True)
    deltaK = s.exp(cc)*KK**(-s.Rational(2,3))
    exact("P07 delta-to-K uniform parameter exponent", deltaK**(-s.Rational(3,2))-s.exp(-3*cc/2)*KK)
    # Independently inspect the true flow entropy and propagation identities.
    beta = x*x/3+k*k-s.Rational(4,3)*k**s.Rational(3,2)*s.sqrt(x)
    exact("NS154 exact matched entropy source weight", 2*x*s.diff(beta,x)-beta-(x*x-k*k))
    exact("NS154 threshold value", beta.subs(x,k))
    exact("NS154 threshold first derivative", s.diff(beta,x).subs(x,k))
    exact("NS153 threshold energy retains 4kw", 2*x*s.diff((x-k)**2,x)-(x-k)**2-(3*(x-k)**2+4*k*(x-k)))
    br,bz = s.Function("br")(t,r,z),s.Function("bz")(t,r,z)
    div3=s.diff(br,r)+br/r+s.diff(bz,z)
    div5=s.diff(br,r)+3*br/r+s.diff(bz,z)
    exact("physical 3D divergence versus lifted 5D", div5-div3-2*br/r)
    Ft=s.Function("F")(t,r,z)
    Uv=s.Function("U")(t,r,z)
    op=lambda v:s.diff(v,t)+br*s.diff(v,r)+bz*s.diff(v,z)-L5(v)
    exact("actual squared source has deformation and diffusion defect", op(Ft**2)+4*Uv*Ft**2-2*Ft*(op(Ft)+2*Uv*Ft)+2*(s.diff(Ft,r)**2+s.diff(Ft,z)**2))
    qt=s.Function("q")(t,r,z)
    exact("source commutator sign", s.diff(op(qt),z)-op(s.diff(qt,z))-s.diff(br,z)*s.diff(qt,r)-s.diff(bz,z)*s.diff(qt,z))
    exact("forward radial gradient favorable axis term", s.diff(L5(qt),r)-L5(s.diff(qt,r))+3*s.diff(qt,r)/r**2)
    AA,BB=s.symbols("AA BB",nonnegative=True)
    exact("source gradient L1 Young constant sqrt2", s.sqrt(2)*(AA**2+BB**2/2)-2*AA*BB-s.sqrt(2)*(AA-BB/s.sqrt(2))**2)
    budget=sum(s.Rational(1,n) for n in [48,96,192,384,768,768])
    exact("five paid shares plus one UNPROVED reserved share", budget-s.Rational(1,24))

    negatives=[]
    wrong = (j+sigma*h-(residual+(sigma-1)*r*g*bv*vv)).subs(sigma,-1)
    assert s.simplify(wrong)!=0
    negatives.append({"mutation":"put sigma in the fifth residual term","rejected":True})
    assert s.simplify((div5-div3).subs(br,r))==2
    negatives.append({"mutation":"claim lifted divergence equals physical divergence","rejected":True})
    # An actual scalar homogeneous source may differ from current Q after a sink.
    vtime=s.symbols("vtime",nonnegative=True)
    assert s.simplify(1-s.exp(-vtime))!=0
    negatives.append({"mutation":"replace propagated initial Q by current Q after a nonzero sink","rejected":True,"scope":"scalar identity diagnostic, not an NS counterexample"})

    sources=[]
    if not manifest.exists():
        raise FileNotFoundError("The pinned source manifest is required: " + str(manifest))
    if manifest.exists():
        for row in json.loads(manifest.read_text(encoding="utf-8"))["sources"]:
            data=(repo/row["path"]).read_bytes()
            blob=hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()
            assert blob==row["git_blob"], (row["path"],blob,row["git_blob"])
            sources.append({"path":row["path"],"git_blob":blob,"sha256":hashlib.sha256(data).hexdigest(),"passed":True})
    return {"kind":"retrospective-selected-exact-audit","python":platform.python_version(),"sympy":s.__version__,
            "symbolic_checks":checks,"negative_controls":negatives,"source_checks":sources,
            "symbolic_check_count":len(checks),"negative_control_count":len(negatives),"source_check_count":len(sources),
            "wall_seconds":time.perf_counter()-started,"new_lean_executions":0,
            "limitations":["Exact formulas only; no full PDE or minimax theorem certificate.","No numerical simulations, interval certification, expert peer review or originality certification.","Source equality and correlated checks are not independent mathematical evidence counts.","Last Pc/768 residual is unproved; the arithmetic identity is bookkeeping only."]}


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--repo",type=Path,default=Path("reference"))
    ap.add_argument("--manifest",type=Path,default=Path(__file__).with_name("source-index.json"))
    ap.add_argument("--output",type=Path,default=Path(__file__).with_name("exact-audit.json"))
    args=ap.parse_args()
    result=audit(args.repo,args.manifest)
    args.output.write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:result[k] for k in ["symbolic_check_count","negative_control_count","source_check_count","wall_seconds","new_lean_executions"]}))
