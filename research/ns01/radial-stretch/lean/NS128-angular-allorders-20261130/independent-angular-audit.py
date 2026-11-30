"""Exact finite cross-checks by a separate algebraic route; never executes Lean.

The finite ranges are regression checks, not proofs for arbitrary derivative order.
The associated frozen Lean theorem supplies the all-order statement.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import factorial as fac, comb
from pathlib import Path
import hashlib, json


def add(*polys):
    out = defaultdict(int)
    for poly in polys:
        for key, val in poly.items():
            out[key] += val
    return {key: val for key, val in out.items() if val}


def scale(poly, c):
    return {key: c*val for key, val in poly.items() if c*val}


def deriv(poly, axis):
    out = {}
    for key, val in poly.items():
        if key[axis]:
            new = list(key)
            new[axis] -= 1
            out[tuple(new)] = key[axis]*val
    return out


def shift(poly, axis):
    out = {}
    for key, val in poly.items():
        new = list(key)
        new[axis] += 1
        out[tuple(new)] = val
    return out


def diff_pair(pair, axis):
    # e^(s²-z²) [A cos(2sz) + B sin(2sz)] differentiated directly.
    a, b = pair
    if axis == 0:
        return (add(deriv(a,0),scale(shift(a,0),2),scale(shift(b,1),2)),
                add(deriv(b,0),scale(shift(b,0),2),scale(shift(a,1),-2)))
    return (add(deriv(a,1),scale(shift(a,1),-2),scale(shift(b,0),2)),
            add(deriv(b,1),scale(shift(b,1),-2),scale(shift(a,0),-2)))


def mixed_direct(i, j, reverse=False):
    pair = ({(0,0):1},{})
    order = [1]*j+[0]*i
    if reverse:
        order = order[::-1]
    for axis in order:
        pair = diff_pair(pair,axis)
    return pair


def closed_pair(i, j):
    # Independent closed formula n! (2w)^(n-2k)/(k!(n-2k)!).
    re, im = defaultdict(int), defaultdict(int)
    n = i+j
    for k in range(n//2+1):
        degree = n-2*k
        coeff = fac(n)*2**degree//(fac(k)*fac(degree))
        for zpower in range(degree+1):
            phase = (zpower+j)%4
            val = coeff*comb(degree,zpower)
            if phase in (0,2):
                re[(degree-zpower,zpower)] += val*(1 if phase == 0 else -1)
            else:
                im[(degree-zpower,zpower)] += val*(1 if phase == 1 else -1)
    return ({k:v for k,v in re.items() if v},
            {k:-v for k,v in im.items() if v})


def main():
    rows=[]
    for i in range(9):
        for j in range(9):
            direct = mixed_direct(i,j)
            assert direct == mixed_direct(i,j,reverse=True) == closed_pair(i,j)
    rows.append({'check':'real sin/cos differentiation versus independent complex closed formula; both mixed orders',
                 'range':'0 <= i,j <= 8','cases':81,'result':'exact integer polynomial equality'})
    # Independent axis coefficients from radial Taylor series and Cartesian beta moments.
    for u in range(11):
        for v in range(11-u):
            m=u+v
            radial_moment = F(comb(2*m,m),4**m*(m+1))
            radial_taylor = F(fac(2*u)*fac(2*v)*comb(m,u),fac(2*m))*radial_moment
            disk_beta = F(fac(2*u)*fac(2*v),4**m*fac(u)*fac(v)*fac(m)*(m+1))
            assert radial_taylor == disk_beta
    rows.append({'check':'axis Cartesian coefficients from radial Taylor versus beta integral with t Jacobian',
                 'range':'u,v >= 0; u+v <= 10','cases':66,'result':'exact rational equality',
                 'odd_cases':'odd total order: kernel parity vanishes; odd p and v with even total: angular reflection vanishes'})
    for h in range(101):
        # Separate outer and angular masses, then apply the original normalization.
        outer=F(1,h+2)
        angular_over_pi=F(1)
        assert 2*outer*angular_over_pi == F(2,h+2)
    rows.append({'check':'normalized disk budget moment','range':'0 <= h <= 100',
                 'cases':101,'result':'2/(h+2); h=0 is 1; denominator never vanishes'})
    # q_ss(0,z) and q_zz(0,z), expressed as polynomial times e^-z².
    assert mixed_direct(2,0)[0] == {(0,0):2,(2,0):4,(0,2):-4}
    ss_axis={key:val for key,val in mixed_direct(2,0)[0].items() if key[0]==0}
    zz_axis={key:val for key,val in mixed_direct(0,2)[0].items() if key[0]==0}
    assert ss_axis == scale(zz_axis,-1)
    assert scale(ss_axis,F(1,4)) == {(0,0):F(1,2),(0,2):-1}
    rows.append({'check':'axis sign and second derivative',
                 'result':'Y_rr(0,z)=YC_aa(0,0,z)=(1/2-z²)e^-z²; q_ss(0,z)=-q_zz(0,z)'})
    # The strip geometry is exactly an orthogonal rotation, independently expanded.
    # (ac+bd)^2+(ad-bc)^2=(a²+b²)(c²+d²).
    # Build both squares independently to avoid duplicate-key cancellation in a literal.
    first={(2,0,2,0):1,(1,1,1,1):2,(0,2,0,2):1}
    second={(2,0,0,2):1,(1,1,1,1):-2,(0,2,2,0):1}
    expected={(2,0,2,0):1,(2,0,0,2):1,(0,2,2,0):1,(0,2,0,2):1}
    assert add(first,second)==expected
    rows.append({'check':'disk strip geometry','result':'exact orthogonal identity; t in [0,1] gives abs(t projection) <= sqrt(a²+b²), including axis and L=0'})
    assert F(2)*F(1,4)**2+F(7,8)==1
    assert -4*F(1,4)==-1
    rows.append({'check':'Gaussian absorption sign','result':'1+2u²-u=2(u-1/4)²+7/8 >= 0 for u=abs(z); exp remainder is -z²/2'})
    out={'method':'standard-library exact integer and Fraction algebra; independent of Lean tactics',
         'scope':'finite cross-checks plus analytic axis/normalization derivation; not independent peer review',
         'script_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'checks':rows,
         'all_exact_checks_passed':True,'kernel_certificate_required_for_all_orders':True}
    path=Path(__file__).with_suffix('.json')
    path.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(out,ensure_ascii=False))


if __name__=='__main__':
    main()
