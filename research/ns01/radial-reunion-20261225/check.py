"""Retrospective finite algebra and time-grid checks, with no PDE verification."""
from fractions import Fraction as F
from itertools import product
from math import exp
import sympy as sp

def verify_generator():
    b, y = sp.symbols('b y', positive=True)
    t = b**2
    h = t/y
    def dz(f):
        return (1-t)*sp.diff(f,b) + b*(1-y)*sp.diff(f,y)
    def gen(f):
        phiphi = (1-y)*sp.diff(f,y) + (1-t-(1-y)**2)*sp.diff(f,y,2)
        return sp.factor(y*(dz(dz(f)) + phiphi)-2*b*dz(f))
    def sq(f):
        return sp.factor(y*(dz(f)**2+(1-t-(1-y)**2)*sp.diff(f,y)**2))
    loga = sp.log(y)-sp.log(1-t)/2
    assert sp.simplify(gen(loga)+2*h) == 0
    assert sp.simplify(gen(h)-(2-6*h-4*t+2*(h+t)**2)) == 0
    assert sp.simplify(sq(loga)-(2-y)) == 0
    assert sp.simplify(sq(h)-(1-t)*h*(4-t-2*h)) == 0
    print('Logarithm, angular correction, both squared gradients OK')


def bounds():
    assert F(2,7) - F(128,49*12) > 0
    checked = 0
    for i in range(1,41):
        y = F(i,20)
        for j in range(41):
            h = (2-y)*F(j,40)
            t = h*y
            LH = 2 - 6*h - 4*t + 2*(t+h)**2
            assert -2*h-LH/7 <= -F(2,7)
            assert 0 <= (1-t)*h*(4-t-2*h) <= 2
            assert 0 <= t <= 1
            checked += 1
    for a, u in product(range(1,10), range(-12,20)):
        e = max(u,0)**2
        x = a*u-a*a
        defect = F(e,4)-x
        assert defect == F((max(0,u)-2*a)**2,4)+a*max(-u,0)
        assert F(a*a) <= F(e,2)+2*defect
    print('Correction grid and signed speeds', checked, 9*32)


def excursions():
    count = total = incomplete = 0
    # Integer chart. A completed downcrossing runs from +/-2 to +/-1.
    for steps in product((-1, 0, 1), repeat=9):
        z = 0
        sign = 0
        gain = saved = cycles = 0
        for dz in steps:
            if sign:
                gain -= sign*dz
            z += dz
            if sign and abs(z) == 1:
                cycles += 1
                saved = gain
                sign = 0
            if not sign and abs(z) == 2:
                sign = z//2
        assert saved == cycles
        count += 1
        total += cycles
        incomplete += int(gain != saved)
    assert total and incomplete
    print('Paths, completed downcrossings, unfinished changes', count, total, incomplete)

def time_grid():
    # Both sides use the same deterministic cap and common initial time.
    K, kp = 2, 4
    d = 1/12
    scale = exp(kp/(4*(1-2*d)))
    checked = differs = signed = 0
    rates = (-1,0,1,2)
    for v in product(rates, repeat=6):
        p, f = v[:3], v[3:]
        ep = ef = xp = xf = 0
        z = [0.0]
        flags = [False]
        for u,w in zip(p,f):
            ep += max(u,0)**2
            ef += max(w,0)**2
            xp += u-1
            xf += w-1
            flag = ep <= K < ef <= kp
            flags.append(flag)
            z.append(exp(xp) if flag else 0.0)
            signed += int(flag and xp < xf)
        assert sum(int(a != b) for a,b in zip(flags, flags[1:])) <= 2
        var = sum(exp(d*k)*abs(z[k]-z[k-1])/scale for k in range(1,4))
        for span in (1,2,3):
            errors = 0
            for t in range(1,4):
                s = max(0, t-span)
                err = exp(d*s)*abs(z[t]-z[s])/scale
                assert err <= 2+1e-10
                errors += err*err
                differs += int(flags[s] != flags[t])
            assert errors <= 2*span*var + 1e-10
            checked += 1
    assert differs > 0
    # Later observations of one fixed ratio do not require repeated creation.
    assert sum(abs(a-b) for a,b in zip([0]+[1]*100,[1]*101)) == 1
    # Sign of the group can vanish while individual positive parts are large.
    observations = [2,-3,1]*20
    assert sum(observations) == 0 and sum(max(0,x) for x in observations) == 60
    print('Temporal shifts, changed gates, negative advantages', checked, differs, signed)


if __name__ == '__main__':
    verify_generator()
    bounds()
    excursions()
    time_grid()
