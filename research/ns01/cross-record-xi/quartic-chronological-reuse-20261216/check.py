"""Rational checks for the time cut and signed partition in README.md."""

from fractions import Fraction as Q
from itertools import product


def check_time_estimates():
    checked = 0
    for birth in range(57):
        for lag in range(3, 55):
            receiver = birth + lag
            h_birth = Q(1, 4)**birth
            h_receiver = Q(1, 4)**receiver
            assert h_birth/16 - h_receiver >= 3*h_birth/64
            checked += 1

            # Raise each decay factor to power four before comparing.
            if 4*(receiver-3) >= 7*birth:
                assert 4*(birth-receiver)+3*birth <= -12
                assert 4*(birth-receiver)+birth <= -2*birth-12
                assert 4*(receiver-birth) >= 3*birth+12
                checked += 3
            if 4*(receiver-3) >= 5*birth:
                assert 4*(birth-receiver)+birth <= -12
                assert 4*(receiver-birth) >= birth+12
                checked += 2

    for receiver in range(3, 130):
        for ratio in (5, 7):
            cutoff = 4*(receiver-3)//ratio
            deleted = [m for m in range(receiver) if 4*(receiver-3) >= ratio*m]
            assert deleted == list(range(cutoff+1))
            assert cutoff <= receiver-3
            checked += 2
    return checked


def check_signed_partition():
    thresholds = [1, 3, 7, 7, 10, 12]
    launch_times = [0, 0, 2, 4, 7, 8]
    data = [(s, amplitude, Q(s-amplitude, 5-s%2))
            for s, amplitude in product(range(12), range(15))]
    checked = 0

    for first, end in product(range(3), range(20)):
        direct = Q(0)
        via_partition = Q(0)
        for s, amplitude, x in data:
            eligible = [n for n in range(first, len(thresholds))
                        if launch_times[n] <= s and thresholds[n] < amplitude]
            last = eligible[-1] if eligible else first-1
            assert eligible == list(range(first, last+1))
            checked += 1

            y = Q(0)
            for t in range(max(s+1, 3*first), min(end, 3*len(thresholds))):
                n = t//3
                value = Q((t%3-1)*(amplitude-6)+2*s-t, 5+t)
                if launch_times[n] <= s and thresholds[n] < amplitude:
                    direct -= 2*x*value
                if t < 3*(last+1):
                    y += value
            direct -= x*x
            via_partition += y*y - (x+y)**2
        assert direct == via_partition
        checked += 1

    # One birth read twice. Squaring each read separately changes the net.
    x, old, new = Q(2), Q(-3), Q(1)
    total = old+new
    assert total**2-(x+total)**2 == -2*x*total-x*x
    assert (old**2-(x+old)**2)+(new**2-(x+new)**2) != -2*x*total-x*x
    return checked+2


if __name__ == "__main__":
    time_checks = check_time_estimates()
    sign_checks = check_signed_partition()
    print(f"Time estimates: {time_checks}")
    print(f"Signed partition: {sign_checks}")
    print(f"Total: {time_checks+sign_checks}")
