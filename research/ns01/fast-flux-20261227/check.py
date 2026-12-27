"""Retrospective algebra and finite-path checks. Does not simulate NS."""
from fractions import Fraction as Q
from itertools import product
from math import log1p
from random import Random
import sympy as sp


def algebra():
    D, y, t = sp.symbols("D y t", real=True)
    phi = sp.Function("phi")(D, y, t)
    s = sp.exp(-D)
    W = phi.diff(y)
    g = phi.diff(D) / s**2
    assert sp.simplify(W.diff(D) - s**2*g.diff(y)) == 0
    d, eta, vz, br, bz = sp.symbols("d eta vz br bz", positive=True)
    sigma = eta*d
    rho = sigma*s
    omega_scaled = sigma**4*(vz-br)/(d*rho)
    assert sp.simplify(s**2*omega_scaled-(-rho*br*sigma**2/d+eta**2*rho*d*vz)) == 0
    assert sp.simplify((s**2*sigma**2*bz)**2/s**2 - rho**2*sigma**2*bz**2) == 0
    K, L, z, r, N, P, sc, u, c = sp.symbols("K L z r N P sc u c", positive=True)
    height = c*L**4*eta**(-2)*sc
    k1 = z*L*r**2/eta
    k2 = z**2*L**3*r**3/eta**2
    k3 = u*L*height*r**4
    def same(x,y):
        assert sp.simplify(x-y)==0, (x,y)
    same((r/eta**2/K**2)*L*eta**2*K**2*r**3/r**4, L)
    same(L*eta**2*k2**2*r**3, z**4*L**7*r**9/eta**2)
    same(eta**2*k2**2/(r*L), z**4*L**5*r**5/eta**2)
    same(L*eta**2*k3**2*r**3, u**2*c**2*L**11*sc**2*r**11/eta**2)
    same(eta**2*k3**2/(r*L), u**2*c**2*L**9*sc**2*r**7/eta**2)
    same(k3/k1, (u*c/z)*L**4*sc*r**2/eta)
    same(k3/k2, (u*c/z**2)*L**2*sc*r)
    amp = N*P/eta**2
    width = eta**2*r
    duration = r**2/amp
    same(amp**2*width*duration/(r**2*N*P), r)
    same(amp**2*width*duration/(r**3*N*P), 1)
    R, m, x = sp.symbols("R m x", positive=True)
    same(sp.integrate(2*sp.pi*x/(m**2+x**2), (x,0,R)),
         sp.pi*(sp.log(m**2+R**2)-2*sp.log(m)))
    print("Divergence, vorticity, Fourier integral, both thresholds and field scaling:",sp.__version__)


def passage_tree():
    # Time-inhomogeneous two-way branching with attenuation and mergers.
    # The terminal payoff defines Z backwards; it is not a bounded indicator.
    checked = nonzero = 0
    for k in range(24):
        n=6
        z={(n,i): (Q(512) if i==k%2 else Q(1,32)) for i in (0,1)}
        def step(i,j,h):
            prob=Q(1+(k+2*i+j)%5,6)
            damping=Q(4+(k+i+j)%3,6)
            return (prob if h else 1-prob)*damping
        for i in reversed(range(n)):
            for j in (0,1):
                z[i,j]=sum(step(i,j,h)*z[i+1,h] for h in (0,1))
        paths=[]
        for path in product((0,1),repeat=n+1):
            weight=Q(1,2)
            for i in range(n):
                weight*=step(i,path[i],path[i+1])
            pay=weight*z[n,path[-1]]
            paths.append(([z[i,j] for i,j in enumerate(path)],pay))
        assert sum(p for _,p in paths)==(z[0,0]+z[0,1])/2
        for H in (Q(4),Q(10),Q(24),Q(50),Q(120)):
            for xi in (Q(1,2),Q(1,4),Q(1,8)):
                hit=fall=Q()
                for traj,pay in paths:
                    first=next((i for i,x in enumerate(traj) if x>=H),None)
                    if first is None:
                        continue
                    hit+=pay
                    if min(traj[first:])<=H*xi:
                        fall+=pay
                assert fall <= xi*hit
                checked+=1
                nonzero+=int(fall>0)
    assert nonzero > 0
    print("First rise and subsequent loss:",checked,"cases,",nonzero,"positive losses.")


def accounting():
    rng=Random(381427)
    checked=0
    for i in range(1,201):
        theta=Q(i,201)
        kappa=2-theta
        a=(1-1/kappa)/2
        mu=(1-theta)/(4*kappa)
        assert Q(3,4)-a-Q(3,4)/kappa==a/2>0
        assert 2-Q(19,4)*mu>0 and 2-Q(11,4)*mu>0
        assert 1-Q(11,4)*mu>0
        assert 2-Q(25,2)*mu>0 and 2-Q(17,2)*mu>0
    for _ in range(1000):
        k=rng.randint(3,50)
        weights=[rng.randint(1,10) for _ in range(k)]
        n=rng.randint(8,100)
        count=[0]*n
        for w in weights:
            # Each row has signed net 1 minus a small deterministic error.
            missed=[rng.randint(0,15) if rng.random()<.2 else 0 for _ in range(n)]
            divisor=max(1,32*sum(missed))
            good=0
            for j,x in enumerate(missed):
                if 98*divisor-100*3*n*x >= 50*divisor:
                    good+=1
                    count[j]+=w
            assert 2*good>=n
        assert 3*sum(4*c>=sum(weights) for c in count)>=n
        cap=rng.randint(1,10000)
        masses=[rng.random() for i in range(k)]
        vals=[10**rng.uniform(-4,6) for i in range(k)]
        vol=sum(masses)
        ell=lambda x: log1p(min(cap,x))
        assert sum(w*ell(x) for w,x in zip(masses,vals))<=(
            max(1,vol)*ell(sum(w*x for w,x in zip(masses,vals)))+1e-9)
        checked+=1
    assert Q(1,4)-3*Q(1,32)-Q(1,64)>Q(1,8)
    print("200 exact threshold margins and",checked,"counting and Jensen checks.")


if __name__ == "__main__":
    algebra()
    passage_tree()
    accounting()
