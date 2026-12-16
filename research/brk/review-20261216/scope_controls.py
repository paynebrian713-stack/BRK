"""Retrospective scope controls. Python standard library. No claims about NS solutions."""
from fractions import Fraction as Q
import json


def check(value, note):
    if not value:
        raise ValueError(note)


def angular(b, p, gram_expected, cap_expected, estimate_expected):
    # The last inequality of a previously checked real implication.
    r, a, eps = Q(0), Q(1), Q(1, 2)
    gram = p**2 <= a*b
    cap = b <= eps**2*a
    lhs, rhs = r+p-a, r-(1-eps)*a
    check(min(a, b, eps) >= 0, 'sign assumptions')
    check((gram, cap, lhs <= rhs) == (gram_expected, cap_expected, estimate_expected),
          'angular witness')
    return dict(r=str(r), a=str(a), eps=str(eps), b=str(b), p=str(p),
                gram=gram, cap=cap, lhs=str(lhs), rhs=str(rhs), bound=lhs <= rhs)


def share(third, admissible):
    # Illustrative coefficients only, not the unknown physical data.
    values = [Q(1, 4), Q(1, 4), third]
    check(max(values) < 1 and min(values) >= 0, 'individual bounds')
    check((sum(values) < 1) == admissible, 'joint strict inequality')
    return dict(shares=list(map(str, values)), total=str(sum(values)),
                positive_remainder=admissible)


def controls():
    return dict(
        conditional_bound=[
            angular(Q(1, 4), Q(1, 2), True, True, True),
            angular(Q(1), Q(1), True, False, False),
            angular(Q(1, 4), Q(1), False, True, False),
        ],
        strict_joint_share=[share(Q(3, 8), True), share(Q(1, 2), False), share(Q(5, 8), False)],
        scope='retrospective rational examples only',
        live_verifier_called=False,
        consumer_binding='not-established',
        debt_settlement=False,
    )


if __name__ == '__main__':
    print(json.dumps(controls(), indent=2))
