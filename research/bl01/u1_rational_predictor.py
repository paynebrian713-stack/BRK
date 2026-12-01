"""Four-state predictor for PR180's independent-score U(1) protocol.

Inputs are the current older/newer stored signs. Returns an exact rational
report for the fresh scoring probe, before either memory slot is overwritten.
The companion proof specifies the state, instruments and noise assumptions.
"""
from fractions import Fraction

TABLE = {
    (-1, -1): Fraction(547, 500000),
    (-1,  1): Fraction(-487, 500000),
    ( 1, -1): Fraction(487, 500000),
    ( 1,  1): Fraction(-547, 500000),
}

def predict(older, newer):
    if type(older) is not int or type(newer) is not int:
        raise ValueError('Both records must be integer signs -1 or 1.')
    try:
        return TABLE[older, newer]
    except KeyError as error:
        raise ValueError('Both records must be integer signs -1 or 1.') from error

def predict_mixed_score(older, newer, visibility=Fraction(3, 4)):
    """Independent scoring input (I + visibility*sigma_z)/2, calibrated exactly."""
    visibility = Fraction(visibility)
    if not 0 <= visibility <= 1:
        raise ValueError('Scoring visibility must lie between 0 and 1.')
    return visibility * predict(older, newer)

