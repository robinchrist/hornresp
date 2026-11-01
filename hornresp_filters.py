"""Filter arithmetic recovered from Hornresp 60.60; see analysis/equations.md."""

from math import atan, cos, pi, sin, sqrt

from hornresp_math import complex_magnitude, complex_phase
from hornresp_math import real_log10


def linkwitz_components(natural_frequency: float, target_frequency: float,
                         natural_q: float, target_q: float):
    """0x006ed610: default circuit design after native input rounding.

    Supply natural_frequency already rounded to one decimal and natural_q to
    two decimals. VB6 decimal rounding and the caller's zero-target guard are
    outside this arithmetic core. Return (capacitors, resistors, gain_dB, k).
    """
    ratio = natural_frequency / target_frequency
    q_ratio = natural_q / target_q
    gain = 40 * real_log10(ratio)
    k = (ratio - q_ratio) / (q_ratio - target_frequency / natural_frequency)
    c2 = 0.047 * 1e-6
    factor = (2 * natural_q) * (1 + k)
    r1 = 1 / (((pi + pi) * natural_frequency * c2) * factor)
    r2 = (2 * k) * r1
    r3 = r1 * ratio**2
    c1 = c2 * factor**2
    c3 = c1 * (target_frequency / natural_frequency)**2
    return (c1, c2, c3), (r1, r2, r3), gain, k


def linkwitz_circuit_response(frequency: float, capacitances: tuple[float, float, float],
                              resistances: tuple[float, float, float]) -> tuple[float, float]:
    """0x011846f0: return linear amplitude and phase in radians.

    Capacitors use farads and resistors ohms, in native C1/C2/C3 and R1/R2/R3
    order. Preserve atan ratios and exact-zero replacement, not atan2 branches.
    """
    if len(capacitances) != 3 or len(resistances) != 3:
        raise ValueError('The circuit requires three capacitors and three resistors')
    c1, c2, c3 = capacitances
    r1, r2, r3 = resistances
    omega = (pi + pi) * frequency
    square = omega * omega
    numerator_real = 1 - ((square * c1) * c2) * r1**2
    denominator_real = 1 - ((square * c2) * c3) * r3**2
    numerator_imag = (omega * c2) * (r2 + 2 * r1)
    denominator_imag = (omega * c2) * (r2 + 2 * r3)
    numerator_norm = sqrt(numerator_real**2 + numerator_imag**2)
    denominator_norm = sqrt(denominator_real**2 + denominator_imag**2)
    numerator_extra = sqrt(4 + ((omega * r3) * c3)**2)
    denominator_extra = sqrt(4 + ((omega * c1) * r1)**2)
    amplitude = (((r3 / r1) * numerator_norm) / denominator_norm * numerator_extra) / denominator_extra
    if numerator_real == 0:
        numerator_real = 1e-99
    if denominator_real == 0:
        denominator_real = 1e-99
    phase = -((atan(((omega * c3) * r3) / 4) - atan(((omega * c1) * r1) / 4)
               + atan(numerator_imag / numerator_real)) - atan(denominator_imag / denominator_real))
    return amplitude, phase


def biquad_coefficients(kind: int, frequency: float, shape: float, gain_db: float):
    """0x009bd180: one band's unnormalized numerator and denominator.

    Preserve native kind aliases, including positive 35. Unknown kinds leave
    stored coefficients unchanged; return None to make that behavior explicit.
    """
    amplitude = sqrt(10**(gain_db / 20))
    angle = (pi + pi) * frequency / 480000
    sine, cosine = sin(angle), cos(angle)
    alpha = sine / (2 * shape)
    beta = sqrt(amplitude) / shape
    if kind in (-1, -11, -21, -31):
        numerator = (1 + alpha * amplitude, -2 * cosine, 1 - alpha * amplitude)
        denominator = (1 + alpha / amplitude, -2 * cosine, 1 - alpha / amplitude)
    elif kind in (-2, -12, -22, -32):
        plus, minus = amplitude + 1, amplitude - 1
        numerator = (amplitude * (plus - minus * cosine + beta * sine),
                     (2 * amplitude) * (minus - plus * cosine),
                     amplitude * (plus - minus * cosine - beta * sine))
        denominator = (plus + minus * cosine + beta * sine,
                       -2 * (minus + plus * cosine), plus + minus * cosine - beta * sine)
    elif kind in (-3, -13, -23, -33):
        plus, minus = amplitude + 1, amplitude - 1
        numerator = (amplitude * (plus + minus * cosine + beta * sine),
                     (-2 * amplitude) * (minus + plus * cosine),
                     amplitude * (plus + minus * cosine - beta * sine))
        denominator = (plus - minus * cosine + beta * sine,
                       2 * (minus - plus * cosine), plus - minus * cosine - beta * sine)
    elif kind in (-4, -14, -24, -34, -5, -15, -25, 35):
        if kind in (-4, -14, -24, -34):
            numerator = ((1 - cosine) / 2, 1 - cosine, (1 - cosine) / 2)
        else:
            numerator = ((1 + cosine) / 2, -1 - cosine, (1 + cosine) / 2)
        denominator = (1 + alpha, -2 * cosine, 1 - alpha)
    else:
        return None
    return numerator, denominator


def biquad_response(internal_frequency: float, numerator: tuple[float, float, float],
                    denominator: tuple[float, float, float]) -> complex:
    """0x01121850: evaluate one stored biquad using the native 480000 constant.

    The caller's frequency scaling and coefficient generation remain separate
    recovery work. A zero denominator raises rather than adding a new fallback.
    """
    if len(numerator) != 3 or len(denominator) != 3:
        raise ValueError('A biquad requires three numerator and denominator coefficients')
    angle = (pi + pi) * internal_frequency / 480000
    c1, c2 = cos(-angle), cos(-2 * angle)
    s1, s2 = sin(-angle), sin(-2 * angle)
    b0, b1, b2 = numerator
    a0, a1, a2 = denominator
    nr, ni = (b0 + b1 * c1) + b2 * c2, b1 * s1 + b2 * s2
    dr, di = (a0 + a1 * c1) + a2 * c2, a1 * s1 + a2 * s2
    norm = dr * dr + di * di
    return complex((dr * nr + di * ni) / norm, (dr * ni - di * nr) / norm)


def equalizer_response(internal_frequency: float, bands,
                       linkwitz_response: tuple[float, float] | None = None) -> tuple[float, float]:
    """0x0111c020: six bands, returning linear amplitude and phase in radians.

    Each band is (native_kind, enabling_value, numerator, denominator). Kind
    meanings and UI conversion are separate; preserve the observed numeric
    bypass conditions. Supply a Linkwitz amplitude/phase only when enabled.
    """
    if len(bands) != 6:
        raise ValueError('The native equalizer has exactly six bands')
    response = 1 + 0j
    for index, (kind, enabling_value, numerator, denominator) in enumerate(bands):
        if (index == 0 and kind == -16) or kind > -7 or enabling_value == 0:
            continue
        response *= biquad_response(internal_frequency, numerator, denominator)
    amplitude, phase = complex_magnitude(response), complex_phase(response)
    if bands[0][0] == -16 and bands[0][1] > 0 and linkwitz_response is not None:
        amplitude *= linkwitz_response[0]
        phase += linkwitz_response[1]
    return amplitude, phase


# Rounded coefficients initialized at 0x006ad620; preserve the stored decimals.
ACTIVE_FILTER_POLYNOMIALS = (
    {
        1: (1, 1),
        2: (1, 1.4142135624, 1),
        3: (1, 2, 2, 1),
        4: (1, 2.6131259298, 3.4142135624, 2.6131259298, 1),
        5: (1, 3.2360679775, 5.2360679775, 5.2360679775, 3.2360679775, 1),
        6: (1, 3.8637033052, 7.4641016141, 9.1416201727, 7.4641016141, 3.8637033052, 1),
        7: (1, 4.4939592074, 10.097834679, 14.591793886, 14.591793886, 10.097834679, 4.4939592074, 1),
        8: (1, 5.1258308955, 13.137071185, 21.846150969, 25.688355931, 21.846150969, 13.137071185, 5.1258308955, 1),
    },
    {
        1: (1, 1),
        2: (1, 1.7320508076, 1),
        3: (1, 2.481, 2.463, 1.018),
        4: (1, 3.24, 4.5, 3.24, 1.05),
        5: (1, 3.9363, 6.8864, 6.7767, 3.8107, 1),
        6: (1, 4.6717, 9.9202, 12.3583, 9.6223, 4.4952, 1),
    },
)


def active_filter_response(frequency: float, mode: int, highpass_frequency: float,
                           lowpass_frequency: float, highpass_parameter: float,
                           lowpass_parameter: float, enabled: bool = True) -> tuple[float, float]:
    """0x0111c790: native crossover amplitude/phase, including mode quirks.

    Modes 1/3 use polynomial orders; mode 2 uses even orders (squared half-order
    polynomial). Modes 4/5 use Q and second/fourth-order sections. Zero cutoff
    bypasses that section. Mode labels and UI validation are separate.
    """
    if not enabled or (highpass_frequency == 0 and lowpass_frequency == 0):
        return 1.0, 0.0
    if mode not in (1, 2, 3, 4, 5):
        raise ValueError('Unknown native active-filter mode')
    product = 1 + 0j
    both = highpass_frequency != 0 and lowpass_frequency != 0
    for highpass, cutoff, parameter in ((True, highpass_frequency, highpass_parameter),
                                       (False, lowpass_frequency, lowpass_parameter)):
        if cutoff == 0:
            continue
        if mode <= 3:
            order = parameter / 2 if mode == 2 else parameter
            # Native mode 3 uses column zero when both filters are enabled.
            column = 1 if mode == 3 and not both else 0
            if order not in ACTIVE_FILTER_POLYNOMIALS[column]:
                raise ValueError('Order is outside the initialized native table')
            coefficients = ACTIVE_FILTER_POLYNOMIALS[column][order]
            c = coefficients + (0,) * (9 - len(coefficients))
            x = cutoff / frequency if highpass else frequency / cutoff
            real = (((c[0] - c[2] * x**2) + c[4] * x**4) - c[6] * x**6) + c[8] * x**8
            imaginary = ((c[1] * x - c[3] * x**3) + c[5] * x**5) - c[7] * x**7
            product *= complex(real, -imaginary if highpass else imaginary)
        else:
            q = 1 / sqrt(2) if parameter == 0.7 else parameter
            x = frequency / cutoff
            real, imaginary = 1 - x**2, x / q
            norm = real**2 + imaginary**2
            response = complex(real / norm, -imaginary / norm)
            if highpass:
                response = complex((-x**2 * real) / norm, (x**2 * imaginary) / norm)
            if mode == 5:
                response *= response
            product *= response
    if mode == 2:
        product *= product
    if mode <= 3:
        return 1 / complex_magnitude(product), -complex_phase(product)
    return complex_magnitude(product), complex_phase(product)


def passive_filter_response(frequency: float, load: complex, branches,
                            source_resistance: float = 0) -> tuple[float, float, complex]:
    """0x01121f10: four-branch passive ladder, amplitude/phase/input impedance.

    Each branch is (connection, resistance_ohm, capacitance_uF, inductance_mH).
    connection='S' or 'P' describes its internal RLC wiring. The four branches
    occupy series, shunt, series, shunt positions along the signal path. Zero
    components are omitted; a branch whose component sum is zero is bypassed.
    Returned impedance excludes source resistance; transfer includes it.
    """
    branches = tuple(branches)
    if len(branches) != 4:
        raise ValueError('The native passive ladder has four branches')
    omega = 2 * pi * frequency
    impedances = []
    for connection, resistance, capacitance, inductance in branches:
        if connection not in ('S', 'P'):
            raise ValueError('RLC connection must be S or P')
        if resistance + capacitance + inductance == 0:
            impedances.append(None)
        elif connection == 'S':
            xc = -1 / (omega * capacitance * 1e-6) if capacitance else 0
            impedances.append(complex(resistance, xc + omega * inductance * 1e-3))
        else:
            conductance = 1 / resistance if resistance else 0
            susceptance = omega * capacitance * 1e-6
            susceptance += -1 / (omega * inductance * 1e-3) if inductance else 0
            impedances.append(1 / complex(conductance, susceptance))
    z1, z2, z3, z4 = impedances
    output_load = load if z4 is None else z4 * load / (z4 + load)
    second_stage = output_load if z3 is None else z3 + output_load
    first_stage = second_stage if z2 is None else z2 * second_stage / (z2 + second_stage)
    input_impedance = first_stage if z1 is None else z1 + first_stage
    voltage = input_impedance / (input_impedance + source_resistance)
    voltage = first_stage * voltage / input_impedance
    voltage = output_load * voltage / second_stage
    return complex_magnitude(voltage), complex_phase(voltage), input_impedance


def le_cleach_filter_response(frequency: float, load: complex, components,
                              source_resistance: float = 0) -> tuple[float, float, complex]:
    """0x01124680: the separate Le Cleac'h passive network.

    components are the twelve native slots 13..24, ordered
    (R13,C14,C15,L16,R17,C18,R19,C20,L21,R22,C23,L24).
    Units are ohm, uF and mH. The R13/L16 shunt is enabled by C14+L16,
    including the original omission of R13 from that condition.
    """
    components = tuple(components)
    if len(components) != 12:
        raise ValueError('The native Le Cleac\'h network has twelve component slots')
    r13, c14, c15, l16, r17, c18, r19, c20, l21, r22, c23, l24 = components
    omega = 2 * pi * frequency

    def capacitor(capacitance):
        return -1j / (omega * capacitance * 1e-6) if capacitance else 0j

    output_load = complex(load)
    for resistance, capacitance, inductance in ((r22, c23, l24), (r19, c20, l21)):
        if resistance + capacitance + inductance != 0:
            branch = resistance + capacitor(capacitance) + 1j * omega * inductance * 1e-3
            output_load = output_load * branch / (output_load + branch)
    series = capacitor(c15)
    if r17 + c18 != 0:
        series += 1 / complex(1 / r17 if r17 else 0, omega * c18 * 1e-6)
    second_stage = output_load if c15 + r17 + c18 == 0 else output_load + series
    first_stage = second_stage
    if c14 + l16 != 0:
        shunt = complex(r13, omega * l16 * 1e-3)
        first_stage = second_stage * shunt / (second_stage + shunt)
    input_impedance = first_stage + capacitor(c14)
    voltage = input_impedance / (input_impedance + source_resistance)
    voltage = first_stage * voltage / input_impedance
    voltage = output_load * voltage / second_stage
    return complex_magnitude(voltage), complex_phase(voltage), input_impedance
