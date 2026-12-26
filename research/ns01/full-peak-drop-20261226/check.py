"""Retrospective finite checks. No numerical or formal NS certification."""
from fractions import Fraction as F
from math import floor
from random import Random
import sympy as sp

rng = Random(26122603)
s, t, r, z = sp.symbols("s t r z", positive=True)
D = lambda a: 2*s*(1-s)*sp.diff(a, s)
u = r**2/(r**2 + 16*t)
assert sp.simplify(r*sp.diff(u,r)-2*u*(1-u)) == 0
assert sp.simplify(r**2*sp.diff(u,t)+16*u**2) == 0
w = 4*s-3*s**2
chi = sp.expand(4*w-D(w))
Q = sp.expand(D(D(w))-4*w-16*s**2*sp.diff(w,s))
H = s**2*(37-12*s)
assert sp.expand(Q + D(H)) == 28*s**3
assert sp.expand(chi-4-4*(1-s)*(3*s*s+s-1)) == 0
assert sp.factor(sp.diff(s*(37-12*s)**2,s)) == (12*s-37)*(36*s-37)
assert 23*28-625 == 19
assert sp.expand(sp.Rational(4,3)-w-3*(s-sp.Rational(2,3))**2)==0
assert sp.expand(chi-4*s-4*s*(1-s)*(3*s+1))==0
assert sp.expand(-D(w)-s*(sp.Rational(1,3)-12*(1-s-sp.Rational(1,6))**2))==0

# Verify the square with a symbolic profile; integral of D_r(H F^2)
# vanishes against dr/r dz. Check the entire scalar fourth-power rule.
Y = sp.Function('Y')(s)
lhs = 23*D(Y)**2+Q*Y**2
rhs = 23*(D(Y)+H*Y/23)**2+(Q+D(H)-H**2/23)*Y**2
assert sp.expand(rhs-lhs-D(H*Y**2)) == 0
f = sp.Function("f")(t,r,z)
ur, uz = sp.symbols("ur uz")
def parabolic(g):
    return (sp.diff(g,t)+ur*sp.diff(g,r)+uz*sp.diff(g,z)
            -sp.diff(g,r,2)-sp.diff(g,r)/r-sp.diff(g,z,2))
grad2 = lambda g: sp.diff(g,r)**2 + sp.diff(g,z)**2
assert sp.expand(parabolic(f**4)-4*f**3*parabolic(f)+3*grad2(f**2))==0
print("Fourth power, adjoint coefficients and integrated square", sp.__version__)

# Scalar no-drift swirl heat test, not a solution to the coupled problem.
g = r*t**(-sp.Rational(5,2))*sp.exp(-(r*r+z*z)/(4*t))
assert sp.simplify(parabolic(g).subs({ur:0,uz:0})+g/r**2)==0
# Under g^4 r dr dz, E[r^2]=3t, E[r^-2]=1/(2t), E[z^2]=t/2.
def radial(n):
    return sp.integrate(r**n * sp.exp(-r*r/t), (r,0,sp.oo))
def axial(n):
    return sp.integrate(z**n * sp.exp(-z*z/t), (z,-sp.oo,sp.oo))
v = sp.simplify(t**-10*radial(5)*axial(0))
angular = sp.simplify(radial(3)/radial(5))
gr = sp.simplify(4*angular-4/t+radial(7)/radial(5)/t**2)
gz = sp.simplify(axial(2)/axial(0)/t**2)
assert gr == 1/t and gz == 1/(2*t)
assert sp.simplify(sp.diff(v,t)/v+4*angular+3*gr+3*gz)==0
assert sp.simplify(sp.diff(v,t)/v+27*gr+4*gz)==45/(2*t)
print("Scalar heat profile: V(t) / V(1) =",sp.simplify(v/v.subs(t,1)))

# Check the sup envelope against all earlier starts of (3).
# Generate admissible signed increments y and exact rational heights.
traces = contacts = negative = 0
for trial in range(300):
    V = [F(rng.randint(3,24))]
    Y = [F(0)]
    upper = V[0]
    for k in range(15):
        v = F(rng.randint(3,24))
        y = F(4,3)*v-upper - F(rng.randint(0,12),2)
        upper = max(v,upper+y)
        Y.append(Y[-1]+y)
        V.append(v)
        assert max(a+Y[-1]-b for a,b in zip(V,Y))==upper
        assert v <= upper <= F(4,3)*v
        contacts += upper==v
        negative += y<0
    traces += 1
assert 0<contacts<4500 and 0<negative<4500
print("Envelope cases, contacts and negative increments", traces, contacts, negative)

# Piecewise linear h with downward resets. Exact integration uses ranges
# of the future minimum, including partial contacts and repeated levels.
def check_future(blocks):
    segments, cuts, drops = [], [], F(0)
    for j, block in enumerate(blocks):
        if j:
            drop = blocks[j-1][-1] - block[0]
            assert F(0)<=drop<=F(1,4)  # 1/4 < log(4/3)
            drops += drop
            cuts.append(len(segments))
        segments += [(j,x,y) for x,y in zip(block,block[1:])]
    m = [F(0)]*(len(segments)+1)
    m[-1]=segments[-1][2]
    for i in range(len(segments)-1,-1,-1):
        j,x,y = segments[i]
        assert m[i+1] <= y
        m[i] = min(x,m[i+1])
    reserved = {floor(m[i]) for i in cuts}
    assert len(reserved)<=len(cuts)
    removed, total = F(0), F(0)
    owner = {}
    for i,(j,x,y) in enumerate(segments):
        a,b=m[i],m[i+1]
        total += y-x
        if a<b:
            assert x==a and b<=y
        for k in range(floor(a),floor(b)+1):
            if k in reserved:
                continue
            assert owner.setdefault(k,j)==j
            removed += max(F(0), min(b,k+1)-max(a,k))
    kept = total-removed
    assert kept <= drops+len(reserved)+m[0]-segments[0][1]
    assert kept <= (1+F(1,4))*len(cuts)
    return (removed>0, kept<0, total>drops+len(reserved))

assert check_future([[F(0), F(1000)]])==(True,False,True)
assert check_future([[F(1),F(2),F(-1)]])==(False,True,False)
stats=[0]*3
for trial in range(900):
    blocks, x=[],F(0)
    for _ in range(rng.randint(1,7)):
        points=[x]
        for j in range(rng.randint(1,9)):
            x+=F(rng.randint(-15,18),rng.randint(3,9))
            points.append(x)
        blocks.append(points)
        x -= F(rng.randint(0,4),16)
    for i,val in enumerate(check_future(blocks)):
        stats[i]+=val
assert min(stats)>0
print("900 histories: removal, negative retained change, failure with no removal",stats)

# Cost for a full fall, extremum and exact budget coefficients.
assert sum(F(1,sp.factorial(k)) for k in range(5)) > F(8,3)
R, rgrad, zgrad, x, total = sp.symbols("R rgrad zgrad x total", positive=True)
bill = sp.Rational(17,9)*R+9*rgrad+sp.Rational(4,3)*zgrad
C = R+sp.Rational(3,4)*(rgrad+zgrad)
assert sp.expand(bill-12*C+sp.Rational(91,9)*R+sp.Rational(23,3)*zgrad)==0
assert sp.expand(sp.Rational(108,23)*C**2-zgrad*bill
                 -sp.Rational(23,3)*(zgrad-sp.Rational(18,23)*C)**2
                 -sp.Rational(91,9)*R*zgrad)==0
delta = sp.Rational(23,3)
theta = x*sp.sqrt(delta)/2
bg = 9*x/(2*sp.sqrt(delta))
br = 17*x/(18*sp.sqrt(delta))
assert sp.simplify(theta*zgrad+x*x/(4*theta)*bill
                   -bg*(rgrad+zgrad)-br*R)==0
assert sp.simplify(bg.subs(x,2*sp.sqrt(delta)/27))==sp.Rational(1,3)
print("Total cost, square and ledger coefficients OK")

# Same-radius residual. Here slack >= 0 is the difference i-o-L_*,
# and B_* >= 0 is the positive upper bound before dropping cells.
checks = strict = debt = 0
for i in range(10):
    for o in range(10):
        for need in range(i+1):
            for upper in range(9):
                for slack in range(6):
                    signed=i-o-slack
                    if signed > upper:
                        continue
                    sigma = min(o,upper-signed)
                    residual = max(0, need-i+o-sigma)
                    paid = need-residual
                    assert 0 <= paid <= i-o+sigma
                    assert max(0,o-i) <= sigma <= o
                    assert 0<=residual<=min(need,o-sigma,max(0,need-upper))
                    assert residual==max(0,need-upper-slack)
                    assert 17*sigma+9*residual<=17*o
                    # Radial weight independent of z. Endpoints suffice.
                    for weight3 in (12 if need else 0, 17):
                        assert weight3*(i-o)>=12*paid-17*sigma
                    checks+=1
                    strict+=17*sigma+9*residual<17*o
                    debt+=residual>0
assert 0<debt<strict<checks
print("Same-radius ledgers, strict improvements, residuals",checks,strict,debt)
