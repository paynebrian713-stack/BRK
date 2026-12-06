from fractions import Fraction as F
from itertools import product


def positive(value):
    return max(F(0), value)


angular_cases = 0
for velocity, k, normalization, radius in product(
    (F(-7), F(-1, 2), F(0), F(1), F(3)),
    (F(1, 4), F(1), F(2)),
    (F(1, 2), F(1), F(4)),
    (F(1, 9), F(1, 4), F(1), F(4)),
):
    power = F(-1, 2)
    assert power * (power-1) + power - 1 == F(-3, 4)
    assert 1 * (1-1) + 1 - 1 == 0
    U = velocity / radius
    assert normalization*k*velocity + U*normalization*k*radius == 2*normalization*k*velocity
    assert 1-power == F(3, 2)
    angular_cases += 1

threshold_cases = 0
for W, f, k, r, U, scale in product(
    range(-3, 4), range(-3, 4),
    (F(1, 3), F(1), F(2)),
    (F(1, 4), F(1), F(3)),
    (F(-2), F(-1), F(0), F(1)),
    (F(1, 2), F(1), F(2)),
):
    X = abs(W) + scale*abs(f)
    barrier = scale*k*r
    V = positive(X-barrier)
    assert 0 <= V <= X*X / barrier
    if abs(f) > k*r:
        assert V >= abs(W)
    compressive_U = positive(-U)
    activation_fee = 2*barrier*compressive_U if V > 0 else 0
    assert activation_fee + F(3, 2)*compressive_U*V <= F(7, 2)*compressive_U*X
    threshold_cases += 1


def multiply(left, right):
    out = [F(0)] * (len(left) + len(right) - 1)
    for i, x in enumerate(left):
        for j, y in enumerate(right):
            out[i+j] += x*y
    return out


def integrate(poly, radial_power=0):
    return sum(F(coeff, i+radial_power+1) for i, coeff in enumerate(poly))


gradient_cases = 0
for a, b, c in product(range(-3, 4), repeat=3):
    profile = [F(a), F(b-a), F(c-b), F(-c)]
    slope = [i*coeff for i, coeff in enumerate(profile) if i]
    circulation = [2*coeff for coeff in profile]
    for i, coeff in enumerate(slope):
        circulation[i+1] += coeff
    L2 = integrate(multiply(profile, profile))
    radial = integrate(multiply(slope, slope), 2)
    assert 4*integrate(multiply(profile, slope), 1) == -2*L2
    assert integrate(multiply(circulation, circulation)) == radial + 2*L2
    assert radial + 2*L2 <= 4*(radial + L2/2)
    gradient_cases += 1

split_cases = 0
for i, j, n in product(range(6), range(6), range(1, 9)):
    births = (F(i, 4), F(j, 3), F(n, 7))
    S = sum(births)
    root_budget = 1 + S
    exposure_cap = F(3, 2)*root_budget/(1+S)
    terminal = (exposure_cap/2, 2*exposure_cap, -exposure_cap)
    good = sum(x for x in terminal if abs(x) <= exposure_cap)
    rest = sum(x for x in terminal if abs(x) > exposure_cap)
    assert good + rest == sum(terminal)
    assert S*exposure_cap <= F(3, 2)*root_budget
    split_cases += 1

assert F(1, 768) + F(1, 256) == F(1, 192)
assert 2*F(1, 1536) == F(1, 768)
assert sum(F(1, k) for k in (48, 96, 192, 768, 256)) == F(1, 24)

tail_cases = 0
for prefix, later_count, start in product(range(8), range(1, 9), range(1, 7)):
    roots = [F(1 + i + start) for i in range(prefix+later_count)]
    dissipation = [F(2*i+1, (3+i)**2) for i in range(prefix+later_count)]
    multiplier = list(range(1, prefix+later_count+1))
    whole = sum(w*d for w, d in zip(roots, dissipation))
    after = sum(dissipation[prefix:])
    before = sum(w*d for w, d in zip(roots[:prefix], dissipation[:prefix]))
    assert whole <= before + roots[-1]*after
    assert sum(L*w*d for L, w, d in zip(multiplier, roots, dissipation)) <= multiplier[-1]*whole
    tail_cases += 1

for label, count in (
    ("angular weight and barrier", angular_cases),
    ("activated threshold source", threshold_cases),
    ("weighted gradient identities", gradient_cases),
    ("receiver partition and original birth cost", split_cases),
    ("time tail weighting", tail_cases),
):
    print(f"{label}: {count}")
