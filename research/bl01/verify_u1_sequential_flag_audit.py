"""Certify the binomial bounds for BL-01's sequential two-moment audit."""

import argparse
import json
from decimal import Context, Decimal, ROUND_CEILING, ROUND_FLOOR
from fractions import Fraction
from itertools import product
from math import ceil, comb
from pathlib import Path


ALPHA = Fraction(1, 100)
RESERVE = Fraction(1, 10_000)
ANCHOR_NULL_UPPER = Fraction(81, 10_000)
ANCHOR_SCALE = (ALPHA - RESERVE) / ANCHOR_NULL_UPPER
NULL = (Fraction("0.535"), Fraction("0.495"))
NOMINAL = (Fraction(69, 128), Fraction(9947, 20_000))

# (scoring rounds, cap, X threshold, Z threshold) from PR #214.
ANCHORS = (
    (2, 970_000, 520_135, 481_336),
    (16, 1_240_000, 664_739, 615_140),
    (64, 1_430_000, 766_488, 709_289),
    (256, 1_630_000, 873_585, 808_387),
)

# Sufficient thresholds for the conditional terminal probability alone.
LOOKS = (
    (1_220_000, 654_346, 605_547),
    (1_240_000, 665_036, 615_437),
    (1_260_000, 675_725, 625_326),
    (1_280_000, 686_413, 635_215),
    (1_300_000, 697_101, 645_103),
    (1_320_000, 707_788, 654_990),
    (1_340_000, 718_474, 664_875),
    (1_360_000, 729_158, 674_759),
    (1_380_000, 739_839, 684_641),
    (1_400_000, 750_516, 694_518),
    (1_420_000, 761_183, 704_384),
)

DOWN = Context(prec=36, rounding=ROUND_FLOOR)
UP = Context(prec=36, rounding=ROUND_CEILING)
ONE, ZERO = Decimal(1), Decimal(0)
WEIGHT_CUTOFF = Decimal("1e-26")


def binomial_tail_bounds(n, k, probability):
    """Enclose P[Bin(n, probability) >= k] by normalizing masses at the mode."""
    if k <= 0:
        return Fraction(1), Fraction(1)
    if k > n:
        return Fraction(0), Fraction(0)

    success = probability.numerator
    failure = probability.denominator - success
    assert 0 < success < probability.denominator
    mode = (n + 1) * success // probability.denominator
    total_lo = total_hi = ONE
    tail_lo = tail_hi = ONE if mode >= k else ZERO
    for step, stop in ((1, n + 1), (-1, -1)):
        mass_lo = mass_hi = ONE
        for j in range(mode + step, stop, step):
            if step == 1:
                num, den = (n - j + 1) * success, j * failure
            else:
                num, den = (j + 1) * failure, (n - j) * success
            numerator, denominator = Decimal(num), Decimal(den)
            mass_lo = DOWN.divide(DOWN.multiply(mass_lo, numerator), denominator)
            mass_hi = UP.divide(UP.multiply(mass_hi, numerator), denominator)
            total_lo = DOWN.add(total_lo, mass_lo)
            total_hi = UP.add(total_hi, mass_hi)
            if j >= k:
                tail_lo = DOWN.add(tail_lo, mass_lo)
                tail_hi = UP.add(tail_hi, mass_hi)

            if mass_hi < WEIGHT_CUTOFF and num < den:
                # Every succeeding ratio is at most num/den.
                remainder = UP.divide(UP.multiply(mass_hi, numerator), Decimal(den - num))
                total_hi = UP.add(total_hi, remainder)
                if step == 1 or j > k:
                    tail_hi = UP.add(tail_hi, remainder)
                break

    lower = DOWN.divide(tail_lo, total_hi)
    upper = min(ONE, UP.divide(tail_hi, total_lo))
    return Fraction(lower), Fraction(upper)


def check_fixed_anchors():
    rows = []
    for rounds, n, mixed, slot in ANCHORS:
        counts = (mixed, slot)
        null_uppers = [binomial_tail_bounds(n, k, p)[1] for k, p in zip(counts, NULL)]
        assert max(null_uppers) < ANCHOR_NULL_UPPER
        miss = nominal_miss_upper(rounds, n, counts)
        assert miss < Fraction(1, 20)
        rows.append({
            "scoring_rounds": rounds,
            "bath_cap": n,
            "counts": counts,
            "null_tail_uppers": [rounded_bound(x, upwards=True) for x in null_uppers],
            "nominal_certificate_probability_lower": rounded_bound(1 - miss),
        })
    return rows


def nominal_miss_upper(rounds, n, counts):
    per_mark = (1 - binomial_tail_bounds(n, k, q)[0] for k, q in zip(counts, NOMINAL))
    return min(Fraction(1), (rounds + 1) * sum(per_mark))


def check_early_looks():
    rounds, cap, anchor_x, anchor_z = ANCHORS[2]
    previous, previous_miss = 0, Fraction(1)
    expected_upper = Fraction(0)
    checked = []
    for n, mixed, slot in (*LOOKS, (cap, anchor_x, anchor_z)):
        counts = (mixed, slot)
        for p, end, count in zip(NULL, (anchor_x, anchor_z), counts):
            lower, _ = binomial_tail_bounds(cap - n, end - count, p)
            assert ANCHOR_SCALE * lower >= 1
        miss = nominal_miss_upper(rounds, n, counts)
        expected_upper += (n - previous) * previous_miss
        previous, previous_miss = n, miss
        checked.append({
            "baths": n,
            "counts": counts,
            "nominal_certificate_probability_lower": rounded_bound(1 - miss),
        })
        if n == 1_360_000:
            assert 1 - miss > Fraction("0.83")
        if n == 1_400_000:
            assert 1 - miss > Fraction("0.91")
        if n == cap:
            assert 1 - miss > Fraction("0.95")

    assert expected_upper < 1_300_000
    bath_upper = ceil(expected_upper)
    return {
        "scoring_rounds": rounds,
        "scheduled_looks": checked,
        "nominal_expected_baths_upper_with_cap": bath_upper,
        "nominal_expected_writes_upper_with_cap": (rounds + 1) * bath_upper,
        "max_writes_with_cap": (rounds + 1) * cap,
    }


def exact_small_tail(n, k, probability):
    return sum(Fraction(comb(n, j)) * probability**j * (1 - probability)**(n - j)
               for j in range(max(0, k), n + 1))


def check_finite_examples():
    count = 0
    for n in range(13):
        for k in range(n + 2):
            for probability in (Fraction(1, 3), Fraction(1, 2), NULL[1]):
                lo, hi = binomial_tail_bounds(n, k, probability)
                assert lo <= exact_small_tail(n, k, probability) <= hi
                count += 1

    p0, p, q = Fraction(1, 2), Fraction(499, 1000), Fraction(3, 5)
    terminal_tail = exact_small_tail(11, 10, p0)
    assert p < p0 and terminal_tail < ALPHA and p0**7 < ALPHA
    toy_scale = (ALPHA - RESERVE) / terminal_tail
    crossing = {}
    for n in range(12):
        for k in range(n + 1):
            anchor = exact_small_tail(11 - n, 10 - k, p0)
            likelihood = (q / p0)**k * ((1 - q) / (1 - p0))**(n - k)
            crossing[n, k] = toy_scale * anchor + RESERVE * likelihood >= 1
    assert crossing[9, 9] and not crossing[11, 9]

    reused_error = protected_error = Fraction(0)
    for path in product((0, 1), repeat=11):
        ones = sum(path)
        mass = p**ones * (1 - p)**(11 - ones)
        if sum(path[:7]) == 7 or ones >= 10:
            reused_error += mass
        present = 0
        for n, bit in enumerate(path, start=1):
            present += bit
            if crossing[n, present]:
                protected_error += mass
                break
    assert protected_error <= ALPHA < reused_error
    return {
        "exact_small_binomial_cells_checked": count,
        "exact_paths_checked": 2**11,
        "strict_null_probability": str(p),
        "wrong_repeated_fixed_look_error_lower": rounded_bound(reused_error),
        "protected_finite_look_error_upper": rounded_bound(protected_error, upwards=True),
    }


def rounded_bound(probability, upwards=False):
    scale = 10**12
    units, remainder = divmod(probability.numerator * scale, probability.denominator)
    units += int(upwards and remainder > 0)
    return f"{units // scale}.{units % scale:012d}"


def check_reference(path):
    reference = json.loads(path.read_text(encoding="utf-8"))
    assert tuple(map(Fraction, reference["bad_probability_thresholds"])) == NULL
    assert tuple(map(Fraction, reference["nominal_success_probability_lower_bounds"])) == NOMINAL
    assert Fraction(reference["whole_horizon_false_acceptance_limit"]) == ALPHA
    key_order = ("scoring_rounds", "independent_baths", "mixed_mark_successes", "slot_product_successes")
    assert tuple(tuple(plan[key] for key in key_order) for plan in reference["plans"]) == ANCHORS


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, help="Pinned PR #214 arithmetic archive")
    args = parser.parse_args()
    if args.reference:
        check_reference(args.reference)
    assert ANCHOR_SCALE == Fraction(11, 9)
    result = {
        "evidence": "outward-rounded binomial enclosures and exact finite paths",
        "source": "PR214@6eb0acf645f91cc51e72f1bc52378a6b36c0435c",
        "whole_horizon_false_acceptance_limit": str(ALPHA),
        "likelihood_reserve": str(RESERVE),
        "conditional_tail_scale": str(ANCHOR_SCALE),
        "fixed_anchors": check_fixed_anchors(),
        "capped_early_stop": check_early_looks(),
        "finite_checks": check_finite_examples(),
    }
    out = Path(__file__).with_name("u1-sequential-flag-audit-check-20261204.json")
    out.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(f"Nominal expected preparations at cap <= {result['capped_early_stop']['nominal_expected_baths_upper_with_cap']:,}")
    for check in result["capped_early_stop"]["scheduled_looks"]:
        print(f"{check['baths']:,}: certification probability >= {check['nominal_certificate_probability_lower']}")
    print(result["finite_checks"])


if __name__ == "__main__":
    main()
