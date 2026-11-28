"""Native profile acoustic sampling and wavefront geometry (0x8A5E60).

This module does not substitute the 40-point drawing/export grid for the
separate acoustic area/length arrays. Material preparation and the numeric
Con/Exp/Par filling split retain their distinct native reverse/forward paths.
Application-level filling orientation remains a separate binding.
"""
from math import asin, atan, exp, isfinite, log, pi, sqrt, tan

from hornresp_profiles import le_cleach_profile, _profile_radius_unchecked


def acoustic_profile_samples(profile, throat_area, mouth_area, length, *, parameter=None,
                             cutoff_hz=None, sound_speed=34400.0, radiation_angle=2.0,
                             curved_wavefront=True, grid_parameter=0.0, mouth_tangent_angle=90):
    """Return native reverse and forward acoustic area/length arrays, indexed from zero.

    radiation_angle is the native Ang multiplier (4,2,1,.5, or zero), not radians.
    grid_parameter supplies native 0x1187750; its UI identity is not established.
    Exp/Hyp with curved_wavefront=False bypass this native sampling body.
    A zero Lec mouth area takes its end from mouth_tangent_angle.
    """
    if profile not in {"Bes", "Exp", "Hyp", "Obl", "Rad", "Sph", "Tra", "Lec"}:
        raise ValueError("this native sampler handles special profiles and curved Exp/Hyp")
    if profile in {"Exp", "Hyp"} and not curved_wavefront:
        raise ValueError("native Exp/Hyp bypass sampled geometry when the wavefront option is off")
    if not all(isfinite(v) for v in (throat_area, mouth_area, length, sound_speed,
                                     radiation_angle, grid_parameter)):
        raise ValueError("native profile inputs must be finite")
    if (min(throat_area, length, sound_speed) <= 0 or radiation_angle < 0
            or mouth_area < 0 or (mouth_area == 0 and profile not in {"Lec", "Sph"})):
        raise ValueError("positive dimensions/sound speed and nonnegative Ang are required")
    if profile != "Exp" and profile != "Tra" and (parameter is None or not isfinite(parameter)):
        raise ValueError(f"{profile} requires a finite parameter")
    if profile in {"Sph", "Tra", "Lec", "Obl"} and (cutoff_hz is None or cutoff_hz <= 0):
        raise ValueError(f"{profile} requires positive cutoff")
    infinite_oblate = profile == "Obl" and radiation_angle == 0
    if infinite_oblate:
        coverage = asin(sqrt(throat_area * pi) * cutoff_hz / (0.2 * sound_speed))
        a = pi * tan(coverage) ** 2
        b = 2 * sqrt(throat_area * pi) * tan(parameter * pi / 180)
        length = (-b + sqrt(b * b - 4 * a * (throat_area - 99999.99))) / (2 * a)

    if profile == "Bes" and parameter == 0:
        raise ValueError("native Bes m=0 bypasses radius population; use the cylindrical solver")
    count = 100 if grid_parameter > 0.5 else max(100, 2000 if length > 1600 else round(1.25 * length))
    if profile == "Obl" and length * cutoff_hz / sound_speed > 4:
        count = min(2000, round(2 * length))
    step = length / count
    angle = 4.0 if radiation_angle == 0 else radiation_angle
    mode = 1.0 if curved_wavefront else 0.0
    r1 = sqrt(throat_area / pi)
    radii = [r1]
    if profile == "Lec":
        shape = le_cleach_profile(throat_area, mouth_area, cutoff_hz, parameter,
                                 mouth_tangent_angle=mouth_tangent_angle, sound_speed=sound_speed)
        tangent = shape["mouth_tangent_angle"]
        if tangent > 90:
            argument = log((16 + sqrt(16 ** 2 - 4)) / 2) * (1 - (tangent - 90) / 90) ** 1.833
            angle *= (exp(argument) + exp(-argument)) / 16
        points = shape["coordinates"]
        end = min(shape["mouth_index"], shape["maximum_x_index"])
        mouth_area = pi * points[end - 1][1] ** 2
        cursor, radii = 0, []
        for index in range(count + 1):
            x = step * index
            radius = 0.0
            for point in range(cursor, shape["mouth_index"] - 1):
                x0, r0 = points[point]
                x1, radius1 = points[point + 1]
                if x1 >= x:
                    radius = r0 + (radius1 - r0) * (x - x0) / (x1 - x0)
                    cursor = point
                    break
            radii.append(radius)
        radii[-1] = sqrt(mouth_area / pi)
    elif profile == "Tra":
        maximum = sound_speed / (2 * pi * cutoff_hz)
        maximum_area = pi * maximum ** 2

        def remaining(radius):
            root = sqrt(maximum ** 2 - radius ** 2)
            return maximum * log((maximum + root) / radius) - root

        offset = remaining(r1)
        for index in range(1, count + 1):
            x = step * index
            low, high = throat_area, maximum_area
            for _ in range(256):
                area = (high + low) / 2
                if offset - remaining(sqrt(area / pi)) < x:
                    low = area
                else:
                    high = area
                if abs(high - low) < 1e-5:
                    break
            else:
                raise ValueError("native tractrix sampler did not converge")
            radii.append(sqrt(area / pi))
    elif profile in {"Exp", "Hyp"}:
        t = 1.0 if profile == "Exp" else parameter
        a, b, c = t + 1, -sqrt(4 * mouth_area / throat_area), 1 - t
        rate = log((-b + sqrt(b * b - 4 * a * c)) / (2 * a)) / length
        for index in range(1, count + 1):
            x = step * index
            radii.append(r1 / 2 * ((t + 1) * exp(x * rate) + (1 - t) * exp(-x * rate)))
        mode = 1.0 if t < 1 else 1 / t
    elif infinite_oblate:
        # Native keeps the step from the initial virtual 99999.99-cm² mouth,
        # even if its following tangent-angle search changes the global length.
        slope = tan(parameter * pi / 180)
        coverage = atan(sqrt((99999.99 - throat_area
                             - 2 * sqrt(throat_area * pi) * length * slope)
                            / (pi * length ** 2)))
        spread = tan(coverage) ** 2
        tangent = atan((r1 * slope + length * spread) / sqrt(99999.99 / pi))
        if tangent != 0 and tangent / coverage < 0.99:
            low, high = length, 99999.99
            for _ in range(256):
                length = (high + low) / 2
                radius = sqrt(length ** 2 * spread + (r1 + 2 * length * slope) * r1)
                tangent = atan((r1 * slope + length * spread) / radius)
                if tangent < 0.99 * coverage:
                    low = length
                else:
                    high = length
                if abs(high - low) < 1e-5:
                    break
            else:
                raise ValueError("infinite oblate tangent search did not converge")
        radii += [sqrt((step * i) ** 2 * spread + (r1 + 2 * step * i * slope) * r1)
                  for i in range(1, count + 1)]
        mode = 0.0
    else:
        for index in range(1, count + 1):
            radii.append(_profile_radius_unchecked(profile, throat_area, mouth_area, length, step * index,
                                         parameter=parameter, cutoff_hz=cutoff_hz, sound_speed=sound_speed))
        if profile == "Obl":
            mode = 0.0
        elif profile == "Rad" and curved_wavefront:
            delta = sqrt(mouth_area / pi) - r1
            native_parameter = parameter * min(delta, length) / (delta ** 2 + length ** 2)
            mode = 1.0 if native_parameter < 1 else 1 / native_parameter
    forward_areas = [throat_area] + [pi * radius ** 2 for radius in radii[1:]]
    if profile == "Sph" and mouth_area == 0:
        mouth_area = forward_areas[-1]
    forward_lengths = [0.0] + [step] * count
    areas = [throat_area * (2 / angle)]
    lengths = [0.0]
    previous_radius, previous_sag = sqrt(areas[0] / pi), 0.0
    for radius in radii[1:]:
        scaled_radius = sqrt(2 / angle) * radius
        sag = previous_sag + sqrt(step ** 2 + (scaled_radius - previous_radius) ** 2) - step
        areas.append(pi * (scaled_radius ** 2 + (sag * mode) ** 2))
        lengths.append(step + (sag - previous_sag) * mode)
        previous_radius, previous_sag = scaled_radius, sag
    return {"areas": tuple(areas), "lengths": tuple(lengths),
            "forward_areas": tuple(forward_areas), "forward_lengths": tuple(forward_lengths),
            "count": count, "length": length, "mouth_area": mouth_area}


def segment_material_propagation(frequency, airflow_resistivities, *, sound_speed=34400.0,
                                 density=0.001205, density_si=1.205):
    """Seven active filling-array entries from native 0xC05FB0..0xC0722F.

    Resistivities are Fr1 values in mks rayls/m. Entries correspond to native
    array indices1..7; return (wavenumbers, characteristic_impedances). A zero
    resistivity selects the lossless value. The caller's overall filling-enable
    flag is outside this helper: when disabled, native leaves these arrays alone.
    """
    from hornresp_losses import propagation_values

    resistivities = tuple(airflow_resistivities)
    if len(resistivities) != 7:
        raise ValueError("native segment filling preparation has seven entries")
    if frequency <= 0 or min(sound_speed, density, density_si) <= 0:
        raise ValueError("positive frequency, sound speed and densities are required")
    if not all(isfinite(r) and r >= 0 for r in resistivities):
        raise ValueError("airflow resistivities must be finite and nonnegative")
    values = [propagation_values(frequency, sound_speed, density, density_si, r, r != 0)
              for r in resistivities]
    return tuple(v[0] for v in values), tuple(v[1] for v in values)



def partial_filling_geometry(profile, first_area, second_area, length, native_tal=0.0):
    """Native 0xDF99B0 boundary, two stored lengths and unrounded selected litres.

    Arguments retain the original helper's order; native_tal is array
    0x1188950, not the user-visible signed Tal1 percentage. Zero selects full
    material in the propagation dispatchers. The four returned numbers are
    boundary area, 0x11888CC length, 0x11888E8 length and numeric selected volume.
    """
    if profile not in {"Con", "Exp", "Par"}:
        raise ValueError("native distributed filling supports Con, Exp and Par segments")
    if not all(isfinite(v) for v in (first_area, second_area, length, native_tal)):
        raise ValueError("segment dimensions and native Tal must be finite")
    if min(first_area, second_area, length) <= 0 or abs(native_tal) > 100:
        raise ValueError("positive dimensions and native Tal within [-100,100] are required")
    selected_length = (100 - abs(native_tal)) * length / 100
    if native_tal < 0:
        start, end = first_area, second_area
    else:
        start, end = second_area, first_area
    if profile == "Con":
        radius = sqrt(start / pi) + (sqrt(end / pi) - sqrt(start / pi)) * selected_length / length
        boundary = pi * radius ** 2
    elif profile == "Exp":
        boundary = start * exp(selected_length * (log(end / start) / length))
    else:
        boundary = start + (end - start) * selected_length / length
    if native_tal < 0:
        selected_start, selected_end = first_area, boundary
        first_length, second_length = selected_length, length - selected_length
    else:
        selected_start, selected_end = boundary, second_area
        first_length, second_length = length - selected_length, selected_length
    if selected_length == 0:
        volume = 0.0
    elif profile == "Con":
        r1, r2 = sqrt(selected_start / pi), sqrt(selected_end / pi)
        volume = selected_length * pi * (r1 ** 2 + r1 * r2 + r2 ** 2) / 3 / 1000
    elif profile == "Exp":
        flare = log(selected_end / selected_start) / selected_length
        volume = (selected_start * selected_length if flare == 0 else
                  selected_start / flare * (exp(selected_length * flare) - 1)) / 1000
    else:
        volume = selected_length * ((selected_start + selected_end) / 2) / 1000
    return boundary, first_length, second_length, volume


def material_segment_matrices(profile, first_area, second_area, length, frequency,
                              airflow_resistivity, *, native_tal=0.0,
                              sound_speed=34400.0, density=0.001205, density_si=1.205):
    """Return distinct native reverse-load and forward-state filling matrices.

    This numeric API retains the argument order and Tal storage of 0xDF99B0,
    0x1165F30 (raw2=second_area, raw3=first_area), and 0x11667F0. It does not
    establish their caller's UI orientation. Partial paths use the two lengths
    in different positions; a single shared transfer matrix is insufficient.
    Fr1 is airflow resistivity in mks rayls/m; zero disables material dispatch.
    """
    from hornresp_losses import propagation_values
    from hornresp_segments import (conical_transfer, exponential_transfer,
                                   lossless_exponential_transfer, lossless_parabolic_transfer,
                                   parabolic_transfer)

    boundary, left_length, right_length, _ = partial_filling_geometry(
        profile, first_area, second_area, length, native_tal)
    if not all(isfinite(v) and v > 0 for v in (frequency, sound_speed, density, density_si)):
        raise ValueError("frequency, sound speed and densities must be positive and finite")
    if not isfinite(airflow_resistivity) or airflow_resistivity < 0:
        raise ValueError("airflow resistivity must be finite and nonnegative")
    air_k, air_z = 2 * pi * frequency / sound_speed, density * sound_speed
    material_k, material_z = propagation_values(frequency, sound_speed, density, density_si,
                                               airflow_resistivity, airflow_resistivity != 0)

    def matrix(s1, s2, part_length, material):
        if part_length == 0:
            return ((1.0, 0.0), (0.0, 1.0))
        wave, impedance = (material_k, material_z) if material else (air_k, air_z)
        if profile == "Con":
            return conical_transfer(s1, s2, part_length, wave, impedance)
        if profile == "Exp":
            transfer = exponential_transfer if material else lossless_exponential_transfer
        else:
            transfer = parabolic_transfer if material else lossless_parabolic_transfer
        return transfer(s1, s2, part_length, wave, impedance)

    if airflow_resistivity == 0 or abs(native_tal) == 100 or native_tal == 0:
        result = matrix(first_area, second_area, length,
                        airflow_resistivity != 0 and abs(native_tal) != 100)
        return result, result
    material_first = native_tal < 0
    matrices = []
    for first_part, second_part, first_material in (
            (right_length, left_length, not material_first),
            (left_length, right_length, material_first)):
        (a, b), (c, d) = matrix(first_area, boundary, first_part, first_material)
        (e, f), (g, h) = matrix(boundary, second_area, second_part, not first_material)
        matrices.append(((a * e + b * g, a * f + b * h),
                         (c * e + d * g, c * f + d * h)))
    return tuple(matrices)


def tal_percent_to_native(tal_percent):
    """frmSpeaker 0xD7B130: an entered integer Tal percentage to stored value.

    Numeric zero means no material; either signed100 means full material.
    General VB string parsing and its fractional-input rounding are separate.
    """
    if not isfinite(tal_percent) or abs(tal_percent) > 100 or tal_percent != round(tal_percent):
        raise ValueError("Tal percentage must be an integer within [-100,100]")
    return 100.0 if tal_percent == 0 else (100.0 if tal_percent > 0 else -100.0) - tal_percent


def normal_filled_segment_transfer(profile, throat_area, mouth_area, length, frequency,
                                   airflow_resistivity, *, tal_percent=100.0,
                                   sound_speed=34400.0, density=0.001205, density_si=1.205):
    """Normal serial Con/Exp/Par matrix with actual entered-Tal placement.

    The qualified frmSpeaker path places positive entered Tal at the mouth,
    negative entered Tal at the throat. This follows the original key handler,
    geometry caller and solver, and disagrees with the supplied help text.
    Use the returned matrix with transform_impedance or propagate_pair.
    Compound/reversed branches and other profiles are outside this binding.
    """
    if profile not in {"Con", "Exp", "Par"}:
        raise ValueError("normal serial filling is qualified for Con, Exp and Par only")
    native_tal = tal_percent_to_native(tal_percent)
    # Normal load0x1165810 pairs with forward0x11667F0, the second matrix here.
    return material_segment_matrices(profile, throat_area, mouth_area, length, frequency,
        airflow_resistivity, native_tal=native_tal, sound_speed=sound_speed,
        density=density, density_si=density_si)[1]
