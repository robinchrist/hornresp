"""Hornresp 60.60 Bessel/Struve approximations and recurrence-start searches.

The finite series, coefficient precision, thresholds and branch quirks are
preserved. The complex Bessel routine is at 0x01117470; see
analysis/initial/evidence/bessel-coefficients.json for its exact coefficient bits.
"""

from math import cos, floor, log, pi, sin, sqrt

from hornresp_math import complex_sqrt, complex_log
from hornresp_math import complex_magnitude, complex_real_power, real_log10
from hornresp_math import _extended_complex_trig


RECIPROCAL_GAMMA = (
    1.0, 0.577215664901533, -0.655878071520254, -0.0420026350340952,
    0.166538611382292, -0.0421977345555443, -0.009621971527877001,
    0.007218943246663, -0.0011651675918591, -0.0002152416741149,
    0.0001280502823882, -0.0000201348547807, -0.0000012504934821,
    0.000001133027232, -0.0000002056338417, 0.000000006116095,
    0.0000000050020075, -0.0000000011812746, 1.043427e-10,
    7.782299999999999e-12, -3.6968e-12, 5.1e-13, -2.06e-14,
    -5.4e-15, 1.4e-15, 1e-16,
)


def real_gamma(x: float) -> float:
    """0x0112af00: reciprocal-polynomial gamma, including its pole sentinel."""
    if x == floor(x):
        if x <= 0:
            return 1e300
        value = 1.0
        for n in range(2, int(x)):
            value *= n
        return value
    reduced = x
    product = 1.0
    if abs(x) > 1:
        reduced = abs(x)
        integer = floor(reduced)
        for n in range(1, integer + 1):
            product *= reduced - n
        reduced -= integer
    polynomial = RECIPROCAL_GAMMA[-1]
    for coefficient in reversed(RECIPROCAL_GAMMA[:-1]):
        polynomial = polynomial * reduced + coefficient
    value = 1 / (reduced * polynomial)
    if abs(x) > 1:
        value *= product
        if x < 0:
            value = -pi / ((x * value) * sin(x * pi))
    return value


def real_bessel_j0(x: float) -> float:
    """0x010f7570: native rational/asymptotic J0 approximation."""
    magnitude = abs(x)
    if magnitude < 8:
        y = x * x
        numerator = 57568490574 + y * (-13362590354 + y * (651619640.7
                    + y * (-11214424.18 + y * (77392.33017 - y * 184.9052456))))
        denominator = 57568490411 + y * (1029532985 + y * (9494680.718
                      + y * (59272.64853 + y * (267.8532712 + y))))
        return numerator / denominator
    z = 8 / magnitude
    y = z * z
    angle = magnitude - 0.785398164
    p = 1 + y * (-0.001098628627 + y * (0.00002734510407
                + y * (-0.000002073370639 + y * 0.0000002093887211)))
    q = -0.01562499995 + y * (0.0001430488765 + y * (-0.000006911147651
                           + y * (0.0000007621095161 - y * 0.0000000934945152)))
    return sqrt(0.636619772 / magnitude) * (p * cos(angle) - q * (sin(angle) * z))


def real_bessel_y0(x: float) -> float:
    """0x010f7e30: native Y0 approximation; positive inputs are validated."""
    if x < 8:
        y = x * x
        numerator = -2957821389 + y * (7062834065 + y * (-512359803.6
                    + y * (10879881.29 + y * (-86327.92757 + y * 228.4622733))))
        denominator = 40076544269 + y * (745249964.8 + y * (7189466.438
                      + y * (47447.2647 + y * (226.1030244 + y))))
        return numerator / denominator + (0.636619772 * real_bessel_j0(x)) * log(x)
    z = 8 / x
    y = z * z
    angle = x - 0.785398164
    p = 1 + y * (-0.001098628627 + y * (0.00002734510407
                + y * (-0.000002073370639 + y * 0.0000002093887211)))
    q = -0.01562499995 + y * (0.0001430488765 + y * (-0.000006911147651
                           + y * (0.0000007621095161 - y * 0.0000000934945152)))
    return sqrt(0.636619772 / x) * (p * sin(angle) + q * (cos(angle) * z))


def real_bessel_y1(x: float) -> float:
    """0x010f8760: native Y1 approximation; positive inputs are validated."""
    if x < 8:
        y = x * x
        numerator = x * (-4900604943000 + y * (1275274390000 + y * (-51534381390
                        + y * (734926455.1 + y * (-4237922.726 + y * 8511.937935)))))
        denominator = 24995805700000 + y * (424441966400 + y * (3733650367
                      + y * (22459040.02 + y * (102042.605 + y * (354.9632885 + y)))))
        return numerator / denominator + (real_bessel_j1(x) * log(x) - 1 / x) * 0.636619772
    z = 8 / x
    y = z * z
    angle = x - 2.356194491
    p = 1 + y * (0.00183105 + y * (-0.00003516396496
                 + y * (0.000002457520174 - y * 0.000000240337019)))
    q = 0.04687499995 + y * (-0.0002002690873 + y * (0.000008449199096
                           + y * (-0.00000088228987 + y * 0.000000105787412)))
    return sqrt(0.636619772 / x) * (p * sin(angle) + q * (cos(angle) * z))


def real_bessel_j1(x: float) -> float:
    """0x010b0fa0: real J1 approximation used by the piston pattern.

    Preserve the native split at abs(x) == 8 and its rounded coefficients.
    This is a separate approximation from complex_bessel's J1 output.
    """
    magnitude = abs(x)
    if magnitude < 8:
        y = x * x
        numerator = x * (72362614232 + y * (-7895059235 + y * (242396853.1
                      + y * (-2972611.439 + y * (15704.4826 - y * 30.16036606)))))
        denominator = 144725228442 + y * (2300535178 + y * (18583304.74
                        + y * (99447.43394 + y * (376.9991397 + y))))
        return numerator / denominator
    z = 8 / magnitude
    y = z * z
    angle = magnitude - 2.356194491
    p = 1 + y * (0.00183105 + y * (-0.00003516396496
                 + y * (0.000002457520174 - y * 0.000000240337019)))
    q = 0.04687499995 + y * (-0.0002002690873 + y * (0.000008449199096
                           + y * (-0.00000088228987 + y * 0.000000105787412)))
    value = sqrt(0.636619772 / magnitude) * (p * cos(angle) - q * (sin(angle) * z))
    return -value if x < 0 else value


def scaled_struve_h1(x: float) -> float:
    """0x010b18d0: x*H1(x) approximation used in radiation reactance.

    The native cutoff compares x itself to 20, without taking its magnitude.
    Preserve its finite series, asymptotic coefficients and iteration limits.
    """
    term = 1.0
    if x <= 20:
        total = 0.0
        for n in range(1, 61):
            term = ((-term * x) * x) / ((4.0 * n) * n - 1.0)
            total += term
            if abs(term) < abs(total) * 1e-12:
                break
        result = total * (-2.0 / pi)
    else:
        total = 1.0
        count = 25 if x > 50 else floor(0.5 * x)
        for n in range(1, count + 1):
            term = (-term * ((4.0 * n) * n - 1.0)) / (x * x)
            total += term
            if abs(term) < abs(total) * 1e-12:
                break
        z = 4.0 / x
        y = z * z
        p = 0.3989422819 + y * (0.0029218256 + y * (-0.000223203
                  + y * (0.0000580759 + y * (-0.000020092 + y * 0.0000042414))))
        q = z * (0.0374008364 + y * (-0.00063904 + y * (0.0001064741
                  + y * (-0.0000398708 + y * (0.00001622 - y * 0.0000036594)))))
        angle = x - pi * 0.75
        oscillation = (2.0 / sqrt(x)) * (p * sin(angle) + q * cos(angle))
        result = oscillation + (2.0 / pi) * (1.0 + total / (x * x))
    return result * x


def recurrence_log_estimate(order: float, x: float) -> tuple[float, float]:
    """0x0112c490: return the logarithmic estimate and adjusted order.

    The native routine overwrites a nonpositive order with 1. Its callers are
    recurrence-start searches at 0x0112b9b0 and 0x0112beb0.
    Preserve the rounded 6.28 and 1.36 constants.
    """
    order = 1.0 if order <= 0 else order
    return (0.5 * real_log10(6.28 * order)
            - order * real_log10(1.36 * x / order), order)


def recurrence_start_order(x: float, decimal_target: float) -> float:
    """0x0112b9b0: at most 20 integer secant steps on the log estimate.

    This returns the native iteration's result, without adding a convergence
    guarantee or changing singular divisions into a different search method.
    """
    x = abs(x)
    previous = floor(1.1 * x) + 1
    return _recurrence_search(x, previous, decimal_target)


def recurrence_start_for_order(x: float, order: float, decimal_target: float) -> tuple[float, float]:
    """0x0112beb0: return the start order plus ten and the adjusted input order.

    The initial estimate selects either the magnitude-based seed or the requested
    order. As in the native routine, a nonpositive requested order becomes one.
    """
    x = abs(x)
    estimate, order = recurrence_log_estimate(order, x)
    half_target = 0.5 * decimal_target
    if estimate <= half_target:
        previous, target = floor(1.1 * x), decimal_target
    else:
        previous, target = order, estimate + half_target
    return _recurrence_search(x, previous, target) + 10, order


def _recurrence_search(x: float, previous: float, decimal_target: float) -> float:
    previous_value, previous = recurrence_log_estimate(previous, x)
    previous_value -= decimal_target
    current = previous + 5
    current_value, current = recurrence_log_estimate(current, x)
    current_value -= decimal_target
    for _ in range(20):
        next_order = current - floor((current - previous) * (1 / (1 - previous_value / current_value)))
        next_value, next_order = recurrence_log_estimate(next_order, x)
        next_value -= decimal_target
        if abs(next_order - current) < 1:
            break
        previous, previous_value = current, current_value
        current, current_value = next_order, next_value
    return next_order


def real_bessel_sequence(order: float, x: float) -> tuple[list[float], list[float]]:
    """0x01128100: J/Y at fractional(order) + each integer through floor(order).

    The native routine also writes index 1 when order < 1. Its downward search
    can truncate the computed range; untouched entries retain their initial zero.
    Orders must be nonnegative. The native tiny-x branch also admits negative x.
    """
    if order < 0:
        raise ValueError('Bessel sequence requires nonnegative order')
    count = floor(order)
    fraction = order - count
    j_values = [0.0] * max(2, count + 1)
    y_values = [0.0] * len(j_values)
    if x < 1e-100:
        for n in range(count + 1):
            y_values[n] = -1e300
        if fraction == 0:
            j_values[0] = 1.0
        return j_values, y_values
    square = x * x
    two_over_pi = 0.6366197723675801
    base_j, base_y = [], []
    for offset in (0, 1):
        nu = fraction + offset
        if x <= 12:
            total = term = 1.0
            for n in range(1, 41):
                term = ((term * -0.25) * square) / ((n + nu) * n)
                total += term
                if abs(term) < abs(total) * 1e-15:
                    break
            base_j.append(((0.5 * x)**nu / real_gamma(nu + 1)) * total)
        else:
            terms = 8 if x >= 50 else 10 if x >= 35 else 11
            mu = (4 * nu) * nu
            p = term = 1.0
            for n in range(1, terms + 1):
                term = (((term * -0.0078125) * (mu - (4*n - 3)**2))
                        * (mu - (4*n - 1)**2)) / ((n * (2*n - 1)) * square)
                p += term
            q = term = 1.0
            for n in range(1, terms + 1):
                term = (((term * -0.0078125) * (mu - (4*n - 1)**2))
                        * (mu - (4*n + 1)**2)) / ((n * (2*n + 1)) * square)
                q += term
            q = (q * ((mu - 1) * 0.125)) / x
            angle = x - (nu * 0.5 + 0.25) * pi
            scale = sqrt(two_over_pi / x)
            base_j.append((p * cos(angle) - q * sin(angle)) * scale)
            base_y.append((p * sin(angle) + q * cos(angle)) * scale)
    j_values[:2] = base_j
    if 2 <= count <= floor(0.9 * x):
        for n in range(2, count + 1):
            j_values[n] = (2 * (n + fraction - 1) / x) * j_values[n-1] - j_values[n-2]
    elif count >= 2:
        start = int(recurrence_start_order(x, 200))
        if start < count:
            count = start
        else:
            start = int(recurrence_start_for_order(x, count, 15)[0])
        following, current = 0.0, 1e-100
        for n in range(start, -1, -1):
            value = (2 * (n + fraction + 1) / x) * current - following
            if n <= count:
                j_values[n] = value
            following, current = current, value
        scale = base_j[0] / current if abs(base_j[0]) > abs(base_j[1]) else base_j[1] / following
        for n in range(count + 1):
            j_values[n] *= scale
    if x <= 12:
        if fraction != 0:
            for offset in (0, 1):
                nu = fraction + offset
                total = term = 1.0
                for n in range(1, 41):
                    term = ((term * -0.25) * square) / ((n - nu) * n)
                    total += term
                    if abs(term) < abs(total) * 1e-15:
                        break
                negative_j = ((2 / x)**nu / real_gamma(1 - nu)) * total
                base_y.append((base_j[offset] * cos(pi * nu) - negative_j) / sin(pi * nu))
        else:
            logarithm = log(x / 2) + 0.577215664901533
            harmonic, total, term = 0.0, 0.0, 1.0
            for n in range(1, 31):
                harmonic += 1 / n
                term = ((term * -0.25) / (n * n)) * square
                total += term * harmonic
            base_y.append((base_j[0] * logarithm - total) * two_over_pi)
            harmonic, total, term = 0.0, 1.0, 1.0
            for n in range(1, 31):
                harmonic += 1 / n
                term = ((term * -0.25) / (n * (n + 1))) * square
                total += term * (2 * harmonic + 1 / (n + 1))
            base_y.append((base_j[1] * logarithm - 1 / x - (0.25 * x) * total) * two_over_pi)
    y_values[:2] = base_y
    for n in range(2, count + 1):
        y_values[n] = (2 * (n + fraction - 1) / x) * y_values[n-1] - y_values[n-2]
    return j_values, y_values


P0 = (-0.0703125, 0.112152099609375, -0.572501420974731,
      6.07404200127348, -110.017140269247, 3038.09051092238,
      -118838.426256783, 6252951.4934348, -425939216.504767,
      36468400807.0656, -3833534661393.94, 485401468685290.0)
Q0 = (0.0732421875, -0.227108001708984, 1.72772750258446,
      -24.3805296995561, 551.335896122021, -18257.7554742932,
      832859.304016289, -50069589.5319889, 3836255180.23043,
      -364901081884.983, 42189715702841.0, -5827244631566910.0)
P1 = (0.1171875, -0.144195556640625, 0.676592588424683,
      -6.88391426810995, 121.597891876536, -3302.27229448085,
      127641.272646175, -6656367.71881769, 450278600.305039,
      -38338575207.4279, 4011838599133.2, -506056850331473.0)
Q1 = (-0.1025390625, 0.277576446533203, -1.9935317337513,
      27.2488273112685, -603.84407670507, 19718.3759122366,
      -890297.876707068, 53104110.1096852, -4043620325.10775,
      382701134659.86, -44064814178522.8, 6065091351222700.0)


def complex_bessel(z: complex) -> tuple[complex, complex, complex, complex]:
    """Return J0, J1, Y0, Y1, including native zero and branch-axis behavior.

    Exactly zero returns finite -1e300 Y sentinels. A nonzero pure-imaginary
    input reaches a division by zero in the native log/power helpers.
    """
    radius = complex_magnitude(z)
    if radius == 0:
        return 1+0j, 0j, -1e300+0j, -1e300+0j
    w = -z if z.real < 0 else z
    square = w * w
    if radius <= 12:
        j0, term = 1+0j, 1+0j
        for n in range(1, 41):
            term = -0.25 * square * term / (n * n)
            j0 += term
            if complex_magnitude(term) < 1e-15 * complex_magnitude(j0):
                break
        j1, term = 1+0j, 1+0j
        for n in range(1, 41):
            term = -0.25 * square * term / (n * (n + 1))
            j1 += term
            if complex_magnitude(term) < 1e-15 * complex_magnitude(j1):
                break
        j1 *= 0.5 * w
        harmonic, total, term = 0.0, 0j, 1+0j
        for n in range(1, 41):
            harmonic += 1 / n
            term = -0.25 * square * term / (n * n)
            increment = harmonic * term
            total += increment
            if complex_magnitude(increment) < 1e-15 * complex_magnitude(total):
                break
        logarithm = complex_log(w / 2) + 0.577215664901533
        y0 = (2 / pi) * (logarithm * j0) - (2 / pi) * total
        harmonic, total, term = 0.0, 1+0j, 1+0j
        for n in range(1, 41):
            harmonic += 1 / n
            term = -0.25 * square * term / (n * (n + 1))
            increment = (2 * harmonic + 1 / (n + 1)) * term
            total += increment
            if complex_magnitude(increment) < 1e-15 * complex_magnitude(total):
                break
        y1 = 2 / pi * (logarithm * j1 - 1 / w - 0.25 * w * total)
    else:
        count = 8 if radius >= 50 else 10 if radius >= 35 else 12
        # Native component division order matters before ill-conditioned J/Y subtraction.
        norm = w.real * w.real + w.imag * w.imag
        scale = complex_sqrt(complex(w.real * (2 / pi) / norm,
                                     w.imag * (-2 / pi) / norm))
        values = []
        for order, even, odd, leading in ((0, P0, Q0, -0.125), (1, P1, Q1, 0.375)):
            p, q = 1+0j, complex(w.real * leading / norm, w.imag * -leading / norm)
            for n in range(1, count + 1):
                p += even[n - 1] * complex_real_power(w, -2 * n)
                q += odd[n - 1] * complex_real_power(w, -2 * n - 1)
            angle = w - pi * (0.25 + 0.5 * order)
            cosine, sine = _extended_complex_trig(angle)
            values.append((scale * (p * cosine - q * sine),
                           scale * (p * sine + q * cosine)))
        (j0, y0), (j1, y1) = values
    if z.real < 0:
        if z.imag < 0:
            y0 -= 2j * j0
            y1 = -(y1 - 2j * j1)
        elif z.imag > 0:
            y0 += 2j * j0
            y1 = -(y1 + 2j * j1)
        j1 = -j1
    return j0, j1, y0, y1
