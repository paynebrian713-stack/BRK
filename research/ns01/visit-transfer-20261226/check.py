"""Retrospective finite consistency checks, not an NS solver."""
from fractions import Fraction as F
from random import Random
import sympy as sp

rng = Random(26122604)
r, length, z, scale, kap = sp.symbols("r L z M kappa", positive=True)
W = sp.Function("W")(z)
y = (2*z/length-1)/r
# Equation (3), checked before endpoint evaluation.
left = sp.diff(W,z)**2 + sp.diff(y*W**2,z)
right = (sp.diff(W,z)+y*W)**2+(2/(r*length)-y**2)*W**2
assert sp.expand(left-right)==0
assert y.subs(z,0)==-1/r and y.subs(z,length)==1/r
assert sp.simplify(1/r**2-y**2-4*z*(length-z)/(length*r)**2)==0
D0 = sp.symbols("D_0", positive=True)
assert sp.simplify((1/(2*r*length)).subs(length,D0/(kap*scale**2*r))
                   -kap*scale**2/(2*D0))==0
assert sp.simplify((2*scale/r)/(kap*scale**2/(2*D0))
                   -4*D0/(kap*r*scale))==0
# Constant W=1, L=1, r=10: dropping the endpoint term breaks (4).
assert F(1,2*10**2)<F(1,2*10)+F(1,4*10**2)
print("Trace identity, endpoint signs and cell length", sp.__version__)

# Finite interval game on equally spaced time atoms. Compare checking
# all subsets, contiguous blocks, and disjoint expanded blocks.
def cuts(a,c,d,b):
    n=len(a)
    ratio=F(0)
    naive=F(0)
    for end in range(n):
        for start in range(end+1):
            lo=max(0,start-d)
            hi=min(n,end+d+1)
            cost=sum(c[lo:hi])
            val=sum(a[start:end+1])
            if val:
                assert cost>0
                ratio=max(ratio,F(val,cost))
            naive+=max(0,val-b*cost)
    best=[F(0)]*(n+1)
    for k in range(1,n+1):
        best[k]=best[k-1]
        for end in range(k):
            if min(n,end+d+1)!=k:
                continue
            for start in range(end+1):
                lo=max(0,start-d)
                gain=sum(a[start:end+1])-b*sum(c[lo:k])
                best[k]=max(best[k],best[lo]+gain)
    return ratio, best[n], naive

def all_sets(a,c,d,b):
    n=len(a)
    ratio=gap=F(0)
    for mask in range(1,1<<n):
        val=sum(a[i] for i in range(n) if (mask>>i)&1)
        if not val:
            continue
        expanded=mask
        for k in range(1,d+1):
            expanded |= (mask<<k)|(mask>>k)
        cost=sum(c[i] for i in range(n) if (expanded>>i)&1)
        assert cost>0
        ratio=max(ratio,F(val,cost))
        gap=max(gap,val-b*cost)
    return ratio,gap

total=partial=overcount=0
for n in range(2,11):
    for trial in range(32):
        a=[rng.randrange(13) for _ in range(n)]
        c=[rng.randrange(1,10) for _ in range(n)]
        d=rng.randrange(min(4,n))
        b=F(rng.randint(1,12),8)
        ratio, gap, naive=cuts(a,c,d,b)
        assert (ratio,gap)==all_sets(a,c,d,b)
        assert naive>=gap
        total+=1
        partial+=gap>0
        overcount+=naive>gap
assert 0<partial<=total and overcount>0
assert cuts([0,7,0],[4,0,3],1,F(1))[:2]==(1,0)
print("Block vs all sets, positive deficits, naive overcounts",total,partial,overcount)

# Same time-slice visits may overlap, but a separate visit is never
# counted for each selection of second-input times from the same pair.
pooled=advantage=0
for trial in range(300):
    n,d=14,4
    a=[0]*n
    load=[0]*n
    c=[0]*n
    for _ in range(rng.randint(2,9)):
        i=rng.randint(0,n-d-1)
        j=i+rng.randint(2,d)
        amount=rng.randrange(1,20)
        # Demand can be entirely in the gap. Capacity on its two visits.
        a[rng.randint(i+1,j-1)]+=2*amount
        load[i]+=amount
        load[j]+=amount
        c[i]=max(c[i],amount)
        c[j]=max(c[j],amount)
    factor=max(F(load[i],c[i]) if c[i] else 0 for i in range(n))
    ratio,gap,_=cuts(a,c,d,factor)
    assert ratio<=factor and gap==0
    pooled+=int(ratio<=1)
    advantage+=int(ratio<factor)
assert advantage>0
print("300 shared-visit examples: unit transfer, below crude bound",pooled,advantage)

# Discrete check of the padded deletion implication and the need for padding.
# This checks sets only; the continuous derivative step belongs to the notes.
unmarked=missed=0
for _ in range(350):
    N=60
    logs=[rng.randrange(4)]
    for _ in range(1,N):
        logs.append(logs[-1]+rng.randint(-3,5))
    h=[x+rng.randint(0,1) for x in logs]  # tenths of log units
    m=[min(h[j:]) for j in range(N)]
    marked={m[j]//10 for j in range(12,N,12)}
    X={j for j in range(N) if m[j]==h[j] and m[j]//10 not in marked}
    active={j for j in range(N) if rng.randrange(4)==0}
    D=rng.randint(1,5)
    wide={i for j in active for i in range(max(0,j-D),min(N,j+D+1))}
    hulls={}
    for s0 in X & wide:
        hulls.setdefault(m[s0]//10,[]).append(s0)
    for n, inds in hulls.items():
        assert max(inds)-min(inds)<12
        unmarked+=1
    for l in range(0,N,10):
        Q=set(range(l,l+10))
        cb=max(logs[l:l+10])-min(logs[l:l+10])+3
        for j in active & Q:
            deleted=any(min(inds)-D<=j<=max(inds)+D and
                        10*n-cb<=logs[j]<=10*(n+1)+cb
                        for n,inds in hulls.items())
            needs=any(abs(i-j)<=D for i in X & Q & wide)
            assert deleted or not needs
            missed+=int(needs and j not in X)
assert unmarked>0 and missed>0
print("350 time tests: contact groups, unpadded misses",unmarked,missed)

b,theta=F(1,864),F(3,16)
G_r=4*b*9/theta
G_z=theta+4*b*F(4,3)/theta
Sigma=4*b*F(17,9)/theta
extra=4/theta*F(1,200)
assert G_r==F(2,9) and G_z==F(3,16)+F(8,243)<G_r
assert Sigma==F(34,729)
assert F(7,64)-extra==F(13,4800)
assert F(1,3)-G_r-extra==F(1,225)
assert 1-Sigma==F(695,729)
assert F(23,3)/54**2==F(23,8748)>b
print("Exact positive margins",F(7,64)-extra,F(1,3)-G_r-extra,1-Sigma)
