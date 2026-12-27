"""Retrospective checks only: no NS solution is constructed or sampled."""
from fractions import Fraction as Q
from itertools import product
from math import log1p, log, exp
from random import Random
from collections import defaultdict
import sympy as sp


def analytic():
    x, k, z = sp.symbols('x k z', positive=True)
    h = sp.sqrt(k**2 / 4 + z)
    f = sp.exp(k*x/2) * (sp.cosh(h*x) - k*sp.sinh(h*x)/(2*h))
    assert f.subs(x, 0) == 1 and sp.diff(f, x).subs(x, 0) == 0
    assert sp.simplify(sp.diff(f, x, 2)-k*sp.diff(f, x)-z*f) == 0
    assert sp.simplify(sp.diff(f, x)-sp.exp(k*x/2)*z*sp.sinh(h*x)/h) == 0
    y, t, eta = sp.symbols('y t eta', real=True)
    s2 = sp.exp(-2*x)
    p, u, w, g = [sp.Function(name)(x, y, t) for name in ('p','u','w','g')]
    def diff(a):
        return sp.diff(a,x,2)+eta**2*s2*sp.diff(a,y,2)
    def adv(a):
        return (w-2)*sp.diff(a,x)-s2*g*sp.diff(a,y)-s2*sp.diff(a,t)
    flux = (sp.diff(p*sp.diff(u,x)-u*sp.diff(p,x)+(w-2)*p*u,x)
            + sp.diff(eta**2*s2*(p*sp.diff(u,y)-u*sp.diff(p,y))-s2*g*p*u,y)
            - sp.diff(s2*p*u,t))
    div = sp.diff(w,x)-s2*sp.diff(g,y)
    assert sp.expand(p*(adv(u)+diff(u))-u*(diff(p)-adv(p))-flux+div*p*u) == 0
    print('Adjoint flux and reflected martingale ODE checked. SymPy', sp.__version__)


def last_visit():
    # A directed chain with merging and two futures at every site.
    # Use exact discrete exposures and a per-visit survival weight.
    # Include all start layers. A future gate applied before disintegration
    # would change the conditional law.
    checked = high = 0
    for case in range(12):
        T = 6
        m = {(i,j): Q(1+(i+case+j)%3,2) for i in range(T) for j in (0,1)}
        survive = {(i,j): Q(5+((i*j+case)%2),6) for i,j in m}
        prob = {(i,j): Q(1+(i+j+case)%3,4) for i,j in m}
        reward = [Q(1+case%3, 2), Q(5,4)]
        def transition(x, y):
            return survive[x]*(prob[x] if y else 1-prob[x])
        p = defaultdict(Q)
        pl = defaultdict(Q)
        paths = []
        K = Q(1)
        for i,j in m:
            for suffix in product((0,1), repeat=T-i):
                xs = [(i+n,y) for n,y in enumerate((j,)+suffix)]
                pay = m[i,j]
                cost = Q()
                # Forward factors for a prefix with probabilities of all
                # unchosen suffixes included but no future damping.
                bare = Q(1)
                for x, dest in zip(xs, xs[1:]):
                    bare *= prob[x] if dest[1] else 1-prob[x]
                for x,dest in zip(xs, xs[1:]):
                    p[x] += bare*pay
                    cost += m[x]
                    if cost <= K:
                        pl[x] += bare*pay
                    bare /= prob[x] if dest[1] else 1-prob[x]
                    pay *= transition(x,dest[1])
                paths.append((xs[:-1],pay*reward[suffix[-1]]))
        assert max(pl.values()) <= K
        for R in (Q(2),Q(3),Q(4)):
            E = {x for x in m if p[x] > R}
            high += len(E)
            for rem in (Q(0),Q(1,3),Q(2,3)):
                total = low = tail = Q()
                for xs, mass in paths:
                    u, after = Q(), Q(1)
                    vals = []
                    for x in xs:
                        u += m[x]
                        vals.append((x,u))
                    if u>K:
                        tail += mass
                    for x,v in reversed(vals):
                        if x in E:
                            part = mass*after*(1-rem)
                            total += part
                            if v<=K:
                                low += part
                            after *= rem
                pay = {(T,j):reward[j] for j in (0,1)}
                for i in reversed(range(T)):
                    for j in (0,1):
                        x = (i,j)
                        pay[x] = (rem if x in E else 1)*sum(
                            transition(x,l)*pay[i+1,l] for l in (0,1))
                def projected(weight):
                    return sum(weight[x]*(1-rem)*sum(transition(x,l)*pay[x[0]+1,l]
                               for l in (0,1)) for x in E)
                assert projected(p)==total and projected(pl)==low
                assert 2*low <= total <= 2*tail
                checked += 1
    assert high>0
    print('Last-visit identities with merged histories:',checked,'checks,',high,'high nodes.')


def allocation(seq, mass, cap):
    # Discrete nearest-neighbour version of the first/last recursion.
    # Zero-mass visits are retained. One cell label per visit.
    n = max(seq)+1
    assert seq[0]==0 and seq[-1]==n-1
    A = [sum(v for j,v in zip(seq,mass) if j==i) for i in range(n)]
    cuts, gaps = {}, []
    def trim(a,b):
        if a>=b:
            return
        ids = {seq[j] for j in range(a,b) if mass[j]>0 and A[seq[j]]>1}
        if not ids:
            gaps.append((a,b))
            return
        i = max(ids,key=lambda j:(A[j],-j))
        left = seq.index(i,a,b)
        right = max(j for j in range(a,b) if seq[j]==i)
        assert i not in cuts
        assert all(j<i for j in seq[a:left]) and all(j>i for j in seq[right+1:b])
        assert all(v==0 or A[j]<=A[i] for j,v in zip(seq[left:right+1],mass[left:right+1]))
        cuts[i]=(left,right+1)
        trim(a,left)
        trim(right+1,b)
    trim(0,len(seq))
    groups = list(cuts.values())+gaps
    assert sorted(j for a,b in groups for j in range(a,b))==list(range(len(seq)))
    assert len(groups)<=2*len(cuts)+1
    def ell(v):
        return log1p(min(v,cap))
    H = sum(map(ell,A))
    assert sum(ell(sum(mass[a:b])) for a,b in groups)<=4*H+1e-10
    assert sum(sum(mass[a:b]) for a,b in gaps)<=2*H+1e-10
    return len(cuts)


def paths():
    rng = Random(120627)
    checked = multi = 0
    for n in range(2,6):
        def visit(seq):
            nonlocal checked, multi
            if seq[-1]==n-1:
                for _ in range(4):
                    mass = [rng.choice([0,0.25,1,2,4,64,10**7]) for _ in seq]
                    count=allocation(seq,mass,rng.choice([1,8,81,10**6]))
                    checked+=1
                    multi+=int(count>=2)
            if len(seq)<10:
                for j in (seq[-1]-1, seq[-1]+1):
                    if 0<=j<n:
                        visit(seq+[j])
        visit([0])
    for _ in range(2000):
        n = rng.randrange(3,25)
        seq=[0]
        for _ in range(120):
            j = max(0,min(n-1,seq[-1]+rng.choice([-1,0,1])))
            seq.append(j)
        seq += list(range(seq[-1]+1,n))
        mass = [rng.choice([0,1/16,0.5,2,15,1000,10**9]) for _ in seq]
        count = allocation(seq,mass,rng.choice([1,3,27,1000]))
        checked += 1
        multi += int(count>=2)
    print('Layer recursions:',checked,'including',multi,'with multiple cuts.')

def consequences():
    rng=Random(267)
    for _ in range(2000):
        a=rng.uniform(.002,.998)
        k=2-a
        alpha=(1-a)/(2*k)
        b=(1/(1-alpha)+k)/2
        assert 1-alpha-1/b>0 and b<k
        n=rng.randrange(2,50)
        cap=rng.randrange(1,1000)
        weights=[rng.uniform(0,3) for i in range(n)]
        mass=sum(weights)
        vals=[10**rng.uniform(-7,8) for i in range(n)]
        def ell(z):
            return log1p(min(z,cap))
        val=sum(w*z for w,z in zip(weights,vals))
        left=sum(w*ell(z) for w,z in zip(weights,vals))
        assert left<=mass*ell(val/mass)+1e-9
        assert mass*ell(val/mass)<=max(mass,1)*ell(val)+1e-9
        m=rng.randrange(1,n)
        assert sum(map(ell,vals))<=m*ell(sum(vals[:m])/m)+sum(vals[m:])+1e-9
    print('2000 checks on margins, Jensen and concentration.')
    print('L, sum/L for k=floor(L/log L), sum/L for diffuse unit loads')
    for L in [100,10000,10**8,10**16,10**32]:
        k=int(L/log(L))
        print(L,round(k*log1p(L/k)/L,6),round(log(2),6))
    # Scalar consistency only, not a field realization.
    for L in (200,300,500,1000):
        depths=[L/60+j for j in range(L//18)]
        pairs=[(L*exp(-2*d),1/L,d) for d in depths]
        assert abs(sum(y for _,y,_ in pairs)-len(depths)/L)<1e-12
        assert abs(sum(x for x,_,_ in pairs)-L*exp(-L/30)*(1-exp(-2*len(depths)))/(1-exp(-2)))<1e-10
        assert all(abs(exp(d)*(x*y)**0.5-1)<1e-12 for x,y,d in pairs)
    print('4 scalar admissibility examples for the bound in (35).')


def shear():
    x, s, d, rho, eta, sigma, Vz, Br = sp.symbols(
        'x s d rho eta sigma Vz Br', positive=True)
    # D = -log s, physical derivative of the radial velocity in z,
    # and of the axial velocity in r.
    w_y = rho*d*Vz
    g_D = -rho*sigma**2*Br/d
    scaled = s**2*sigma**4*(Vz-Br)/(d*rho)
    assert sp.simplify((eta**2*w_y+g_D-scaled).subs(
        {rho:sigma*s,eta:sigma/d})) == 0
    p,w,h,L,delta,z = sp.symbols('p w h L delta z', positive=True)
    psi = sp.Function('psi')
    u = p*s**2*h/(delta*L*w)
    t = p*w*psi(u)
    dp = sp.diff(psi(x),x).subs(x,u)
    assert sp.simplify(sp.diff(t,h)-p**2*s**2*dp/(delta*L))==0
    assert sp.simplify(sp.diff(t,p)-w*(psi(u)+u*dp))==0
    k1 = z*L/eta*sp.exp(-2*d)
    k2 = z**2*L**3/eta**2*sp.exp(-3*d)
    assert sp.simplify(eta*k1*sp.exp(2*d)-z*L)==0
    assert sp.simplify(eta**2/L*k1*sp.exp(3*d)-z*eta*sp.exp(d))==0
    assert sp.simplify(eta**2/L*k2*sp.exp(3*d)-(z*L)**2)==0
    # Exact periodic integration by parts for a polynomial primitive.
    y = sp.Symbol('y')
    speed = 2+y*(1-y)
    height = 1+y**2*(1-y)
    primitive = p*h*w**3/3+p**2*h**2*w**2/2
    print('Shear sign, two cutoff derivatives and two thresholds checked.')
    for c in (1,2):
        density = 1+c*y*(1-y)**2
        terms = [sp.expand(sp.diff(primitive,v).subs(
            {p:density,w:speed,h:height})*sp.diff(a,y))
            for v,a in [(p,density),(h,height),(w,speed)]]
        totals = [sp.integrate(term,(y,0,1)) for term in terms]
        assert sum(totals)==0 and totals[0] and totals[1]
        assert (totals[2]==0) == (c==1)
        print('Polynomial primitive terms:',totals)


if __name__ == '__main__':
    analytic()
    last_visit()
    paths()
    consequences()
    shear()
