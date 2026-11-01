"""Hornresp 60.60 profile coordinates, transcribed from 0xFF51B0.

Areas are cm², axial positions and radii cm, cutoff Hz, sound speed cm/s.
The native profile exporter samples 40 equal axial intervals. Sph and Tra
use cutoff and can end at a different area than the supplied mouth area.
See analysis/recovery/profiles/README.md for evidence and native boundaries.
"""

from math import atan, exp, floor, isfinite, log, pi, sqrt, tan


def profile_radius(profile, throat_area, mouth_area, length, position, *,
                   parameter=None, cutoff_hz=None, sound_speed=34400.0):
    """Return the radius on one native profile, using Hornresp's short label.

    Hyp parameter is T, Bes is m, Obl is throat half-angle in degrees,
    Rad is profile radius in cm, and Sph is T. Lec uses its native
    discrete construction and returns the forward branch; profile_coordinates
    includes its returning lip.
    """
    if not all(isfinite(v) for v in (throat_area, mouth_area, length, position)):
        raise ValueError("profile dimensions must be finite")
    if min(throat_area, mouth_area, length) <= 0 or not 0 <= position <= length:
        raise ValueError("positive areas/length and a position within the segment are required")
    if profile not in {"Con", "Exp", "Par", "Bes", "Hyp", "Obl", "Rad", "Sph", "Tra", "Lec"}:
        raise ValueError(f"unknown Hornresp profile: {profile!r}")
    if profile in {"Bes", "Hyp", "Obl", "Rad", "Sph", "Lec"}:
        if parameter is None or not isfinite(parameter):
            raise ValueError(f"{profile} requires its finite profile parameter")
    if profile in {"Sph", "Tra", "Lec"}:
        if cutoff_hz is None or not isfinite(cutoff_hz) or cutoff_hz <= 0 or sound_speed <= 0:
            raise ValueError(f"{profile} requires positive cutoff and sound speed")
    return _profile_radius_unchecked(profile, throat_area, mouth_area, length, position,
                                     parameter=parameter, cutoff_hz=cutoff_hz, sound_speed=sound_speed)


def _profile_radius_unchecked(profile, throat_area, mouth_area, length, position, *,
                              parameter=None, cutoff_hz=None, sound_speed=34400.0):
    """Arithmetic shared with native sampling, which can step a few ulps past L."""
    if profile == "Lec":
        shape = le_cleach_profile(throat_area, mouth_area, cutoff_hz, parameter, sound_speed=sound_speed)
        points = shape["coordinates"]
        if position == length:
            return (sqrt(mouth_area / pi) if shape["mouth_index"] <= shape["maximum_x_index"]
                    else points[shape["maximum_x_index"] - 1][1])
        for index in range(1, shape["mouth_index"]):
            x1, r1 = points[index]
            if x1 > position:
                x0, r0 = points[index - 1]
                return r0 + (r1 - r0) * (position - x0) / (x1 - x0)
        raise ValueError("position is beyond the forward Le Cleac'h profile")
    r1, r2 = sqrt(throat_area / pi), sqrt(mouth_area / pi)
    if profile == "Bes":
        # These special values are dispatched before the power-law solver at 0x10C0D20.
        if parameter == 0:
            return r1
        if parameter in (1, 2, 99999):
            profile = {1: "Par", 2: "Con", 99999: "Exp"}[parameter]
        else:
            origin = length / ((mouth_area / throat_area) ** (1 / parameter) - 1)
            return r1 * (1 + position / origin) ** (parameter / 2)
    if profile == "Con" or (profile == "Hyp" and parameter == 99999.99):
        return r1 + (r2 - r1) * position / length
    if profile == "Par":
        return sqrt((throat_area + (mouth_area - throat_area) * position / length) / pi)
    if profile == "Exp":
        rate = log(mouth_area / throat_area) / length
        return sqrt(throat_area * exp(position * rate) / pi)
    if profile == "Hyp":
        a, b, c = parameter + 1, -sqrt(4 * mouth_area / throat_area), 1 - parameter
        rate = log((-b + sqrt(b * b - 4 * a * c)) / (2 * a)) / length
        area = throat_area / 4 * ((parameter + 1) * exp(position * rate)
                                  + (1 - parameter) * exp(-position * rate)) ** 2
        return sqrt(area / pi)
    if profile == "Obl":
        entry_angle = parameter / 180 * pi
        coverage = atan(sqrt((mouth_area - throat_area
                              - 2 * sqrt(throat_area * pi) * length * tan(entry_angle))
                             / (pi * length ** 2)))
        return sqrt(position ** 2 * tan(coverage) ** 2
                    + (r1 + 2 * position * tan(entry_angle)) * r1)
    if profile == "Rad":
        half_chord = sqrt((r2 - r1) ** 2 + length ** 2) / 2
        offset = sqrt(parameter ** 2 - half_chord ** 2)
        center_x = length / 2 - offset * (r2 - r1) / (2 * half_chord)
        center_y = (r1 + r2) / 2 + offset * length / (2 * half_chord)
        radius = center_y - sqrt(parameter ** 2 - (position - center_x) ** 2)
        return r1 if position == 0 else r2 if position == length else radius
    if profile == "Sph":
        rate = 4 * pi * cutoff_hz / sound_speed
        sphere_radius = 4 / rate * parameter
        sag = sphere_radius - sqrt(sphere_radius ** 2 - r1 ** 2)
        low, high = position, log(1 / (rate * sag)) / rate
        for _ in range(256):
            axial = (high + low) / 2
            residual = axial + sag - sag * exp(axial * rate) - position
            if residual < 0:
                low = axial
            else:
                high = axial
            if abs(residual) < 1e-6:
                return sqrt(2 * sphere_radius * sag * exp(axial * rate)
                            - sag ** 2 * exp(axial * 2 * rate))
        raise ValueError("spherical profile has no convergent native axial solution")
    if profile == "Tra":
        maximum_area = floor(pi * (sound_speed / (2 * pi * cutoff_hz)) ** 2 * 100) / 100
        maximum_radius = sqrt(maximum_area / pi)

        def remaining_axial(radius):
            root = sqrt(maximum_radius ** 2 - radius ** 2)
            return maximum_radius * log((maximum_radius + root) / radius) - root

        offset = remaining_axial(r1)
        low, high = throat_area, maximum_area
        for _ in range(256):
            area = (high + low) / 2
            distance = offset - remaining_axial(sqrt(area / pi))
            if distance < position:
                low = area
            else:
                high = area
            if abs(high - low) < 1e-5:
                return r1 if position == 0 else sqrt(area / pi)
        raise ValueError("tractrix profile has no convergent native area solution")


def profile_area(profile, throat_area, mouth_area, length, position, **options):
    """Cross-sectional area in cm² from the native radius coordinate."""
    return pi * profile_radius(profile, throat_area, mouth_area, length, position, **options) ** 2


def profile_coordinates(profile, throat_area, mouth_area, length, **options):
    """Native export grid (including its possible extra clamped endpoint)."""
    if not isfinite(length) or length <= 0:
        raise ValueError("positive finite length is required")
    if profile == "Lec":
        return le_cleach_export(throat_area, mouth_area, length=length, **options)
    step = length / 40
    result = []
    for index in range(42):
        x = min(index * step, length)
        result.append((x, profile_radius(profile, throat_area, mouth_area, length, x, **options)))
        if x == length:
            return tuple(result)
    raise AssertionError("native export grid failed to reach the endpoint")


def le_cleach_profile(throat_area, mouth_area, cutoff_hz, parameter, *,
                     mouth_tangent_angle=90.0, sound_speed=34400.0):
    """Native Le Cleac'h discrete construction at 0x10C7FA0.

    Return a dictionary with coordinates, slopes, and native one-based indices.
    A zero mouth area selects the requested tangent-angle stop instead of an
    area. The curve includes its returning lip; maximum axial position and
    the selected mouth can consequently be different points.
    """
    from math import cos, sin

    if not all(isfinite(v) for v in (throat_area, mouth_area, cutoff_hz, parameter,
                                     mouth_tangent_angle, sound_speed)):
        raise ValueError("Le Cleac'h inputs must be finite")
    if throat_area <= 0 or mouth_area < 0 or cutoff_hz <= 0 or sound_speed <= 0:
        raise ValueError("positive throat, cutoff and sound speed, and nonnegative mouth are required")
    rate = 2 * pi * cutoff_hz / sound_speed
    step = sound_speed / (2000 * cutoff_hz)

    def wave_area(distance):
        return throat_area * 0.25 * ((1 + parameter) * exp(distance * rate)
                                    + (1 - parameter) * exp(-distance * rate)) ** 2

    distances = [0.0, step, step + step]
    areas = [wave_area(x) for x in distances]
    increment1 = sqrt(areas[1] / pi) - sqrt(areas[0] / pi)
    increment2 = sqrt(areas[2] / pi) - sqrt(areas[1] / pi) - increment1
    angle1 = increment1 / step
    angle2 = angle1 + increment2 / step
    xs = [0.0, step * cos(angle1)]
    xs.append(xs[-1] + step * cos(angle2))
    radii = [sqrt(throat_area / pi)]
    radii.append(radii[-1] + step * sin(angle1))
    radii.append(radii[-1] + step * sin(angle2))
    slopes = [0.0, (radii[1] - radii[0]) / (xs[1] - xs[0]),
              (radii[2] - radii[1]) / (xs[2] - xs[1])]
    slopes[0] = max(0.0, 2 * slopes[1] - slopes[2])
    axial_distance, angle = distances[2], angle2
    maximum_x = maximum_radius = 0.0
    maximum_x_index = maximum_radius_index = 0
    target_radius = sqrt(mouth_area / pi)
    for _ in range(8188):
        axial_distance += step
        area = wave_area(axial_distance)
        area_correction = area - (sqrt(areas[-1]) * 2 - sqrt(areas[-2])) ** 2
        predicted_radius = radii[-3] + 3 * (radii[-1] - radii[-2])
        radius_correction = area_correction / (2 * pi * predicted_radius)
        angle += radius_correction / step
        x = xs[-1] + step * cos(angle)
        radius = radii[-1] + step * sin(angle)
        slopes.append((radius - radii[-1]) / (x - xs[-1]))
        xs.append(x)
        radii.append(radius)
        areas.append(area)
        index = len(xs)
        if x >= maximum_x:
            maximum_x, maximum_x_index = x, index
        if mouth_area == 0:
            tangent = atan(slopes[-1]) / pi * 180
            if x < xs[-2]:
                tangent += 180
            if tangent >= mouth_tangent_angle:
                target_radius = radii[-2]
                break
        elif radius < maximum_radius:
            break
        maximum_radius, maximum_radius_index = radius, index
    else:
        raise ValueError("Le Cleac'h construction exceeded the bounded native fixture domain")
    mouth_index = maximum_radius_index
    scan_index = maximum_radius_index + 1
    for index in range(1, maximum_radius_index + 1):
        if radii[index - 1] > target_radius:
            mouth_index = scan_index = index
            break
    tangent = atan(slopes[mouth_index - 1]) / pi * 180
    if xs[scan_index - 1] < xs[scan_index - 2]:
        tangent += 180
    tangent = min(tangent, 180.0)
    return {"coordinates": tuple(zip(xs, radii)), "slopes": tuple(slopes),
            "mouth_index": mouth_index, "maximum_x_index": maximum_x_index,
            "maximum_radius_index": maximum_radius_index,
            "mouth_tangent_angle": tangent}


def segment_volume(profile, throat_area, mouth_area, length, *, parameter=None,
                   integration_step=1):
    """Unrounded litres from the Con/Exp/Par/Hyp core of 0x721250.

    Hyp T>100 uses native radius-midpoint quadrature with floor(L/step)
    intervals (at least one), capped at the conical volume. Other Hyp T
    values use the native analytic expression, also capped at the cone.
    The application subsequently rounds the result to three decimal places.
    """
    r1, r2 = sqrt(throat_area / pi), sqrt(mouth_area / pi)
    cone = (length * pi) * (r1 ** 2 + r2 * r1 + r2 ** 2) / 3
    if profile == "Con" or (profile == "Hyp" and parameter == 99999.99):
        volume = cone
    elif profile == "Par":
        volume = (throat_area + mouth_area) / 2 * length
    elif profile == "Exp":
        rate = log(mouth_area / throat_area) / length
        volume = throat_area * length if rate == 0 else throat_area / rate * (exp(length * rate) - 1)
    elif profile == "Hyp":
        if parameter is None:
            raise ValueError("Hyp requires T")
        a, b, c = 1 + parameter, -2 * r2 / r1, 1 - parameter
        rate = log((-b + sqrt(b ** 2 - 4 * a * c)) / (2 * a)) / length
        if rate == 0:
            volume = pi * r1 ** 2 * length
        elif parameter > 100:
            if integration_step <= 0:
                raise ValueError("integration step must be positive")
            count = max(1, floor(length / integration_step))
            step = length / count
            volume = 0.0
            previous = r1
            for index in range(count + 1):
                x = step * index
                radius = r1 / 2 * ((parameter + 1) * exp(x * rate)
                                  + (1 - parameter) * exp(-x * rate))
                if index > 0:
                    volume += step * (pi * ((radius + previous) / 2) ** 2)
                previous = radius
            volume = min(volume, cone)
        else:
            initial = (1 + parameter) ** 2 / (2 * rate) - (1 - parameter) ** 2 / (2 * rate)
            terminal = ((1 + parameter) ** 2 * exp(length * (2 * rate)) / (2 * rate)
                        - (1 - parameter) ** 2 * exp(length * (-2 * rate)) / (2 * rate))
            terminal += length * (2 * (1 + parameter) * (1 - parameter))
            volume = min((pi * r1 ** 2) / 4 * (terminal - initial), cone)
    else:
        raise NotImplementedError(f"native volume for {profile!r} is not reconstructed")
    return volume / 1000


def le_cleach_export(throat_area, mouth_area, cutoff_hz, parameter, *,
                    sound_speed=34400.0, length):
    """Native 0xFF51B0 interpolation, including the returning Le Cleac'h lip.

    length is the actual UI axial length consumed by the original exporter.
    Output may have more than 41 points because the axial grid can overshoot
    its last point and because the lip can return toward the throat.
    """
    shape = le_cleach_profile(throat_area, mouth_area, cutoff_hz, parameter,
                             sound_speed=sound_speed)
    points = shape["coordinates"]
    mouth = shape["mouth_index"]
    maximum = shape["maximum_x_index"]
    if not isfinite(length) or length <= 0:
        raise ValueError("positive finite export length is required")
    step, remainder, cursor, radius = length / 40, 0.0, 2, 0.0
    exported = []

    def interpolate(index, x):
        x0, r0 = points[index - 2]
        x1, r1 = points[index - 1]
        return r0 + (r1 - r0) * (x - x0) / (x1 - x0)

    for index in range(42):
        x = index * step
        if x > length:
            remainder = length - (x - step)
            x = length
        for point in range(cursor, mouth + 1):
            if points[point - 1][0] > x:
                cursor = point - 1
                radius = interpolate(point, x)
                break
        if x == length:
            radius = sqrt(mouth_area / pi) if mouth <= maximum else points[maximum - 1][1]
        exported.append((x, radius))
        if x == length:
            break
    if mouth > maximum:
        cursor = maximum
        x -= remainder
        for _ in range(8192):
            if x < points[mouth - 1][0]:
                cursor -= 1
                x = points[mouth - 1][0]
            for point in range(cursor - 1, mouth + 1):
                if points[point - 1][0] < x:
                    cursor = point - 1
                    radius = interpolate(point, x)
                    break
            if x == points[mouth - 1][0]:
                radius = sqrt(mouth_area / pi)
            exported.append((x, radius))
            if x == points[mouth - 1][0]:
                break
            x -= step
        else:
            raise ValueError("Le Cleac'h returning lip exceeded the bounded export domain")
    return tuple(exported)


def profile_volume(profile, throat_area, mouth_area, length, *, parameter=None,
                   cutoff_hz=None, sound_speed=34400.0, integration_step=1):
    """Return (unrounded litres, possibly updated length) from 0x10EECE0.

    Tra recomputes length and rounds it to hundredths before integration.
    Final three-decimal display formatting is deliberately not applied.
    integration_step supplies native global 0x1187784 for Hyp quadrature.
    """
    from hornresp_math import complex_phase

    if throat_area * mouth_area == 0:
        return 0.0, length
    if profile in {"Con", "Exp", "Par", "Hyp"}:
        return segment_volume(profile, throat_area, mouth_area, length, parameter=parameter,
                              integration_step=integration_step), length
    r1, r2 = sqrt(throat_area / pi), sqrt(mouth_area / pi)
    if profile == "Bes":
        if parameter is None:
            raise ValueError("Bes requires m")
        if parameter == 0:
            return mouth_area * length / 1000, length
        if parameter in (1, 2, 99999):
            return profile_volume({1: "Par", 2: "Con", 99999: "Exp"}[parameter],
                                  throat_area, mouth_area, length)
        exponent = -0.999999999 if parameter == -1 else parameter
        origin = length / ((mouth_area / throat_area) ** (1 / exponent) - 1)
        initial = (throat_area * origin) * (1 ** exponent) / (exponent + 1)
        terminal = ((origin + length) * throat_area) * (1 + length / origin) ** exponent / (exponent + 1)
        volume = terminal - initial
    elif profile == "Lec":
        shape = le_cleach_profile(throat_area, mouth_area, cutoff_hz, parameter, sound_speed=sound_speed)
        points = shape["coordinates"]
        end = min(shape["mouth_index"], shape["maximum_x_index"])
        volume = 0.0
        for (x0, radius0), (x1, radius1) in zip(points[:end - 1], points[1:end]):
            volume += (x1 - x0) * (pi * ((radius0 + radius1) / 2) ** 2)
    elif profile == "Obl":
        angle = parameter / 180 * pi
        coverage = atan(sqrt((mouth_area - throat_area - 2 * sqrt(throat_area * pi) * length * tan(angle))
                             / (pi * length ** 2)))
        volume = pi * (r1 ** 2 * length + r1 * length ** 2 * tan(angle)
                       + (1 / 3) * length ** 3 * tan(coverage) ** 2)
    elif profile == "Rad":
        half_chord = sqrt((r2 - r1) ** 2 + length ** 2) / 2
        offset = sqrt(parameter ** 2 - half_chord ** 2)
        center_x = length / 2 - offset * (r2 - r1) / (2 * half_chord)
        center_y = (r1 + r2) / 2 + offset * length / (2 * half_chord)
        y0, x0 = center_y - r1, -center_x
        initial = -center_y * (y0 * x0 + parameter ** 2 * complex_phase(complex(y0, x0)))
        polynomial = ((center_y ** 2 * length + parameter ** 2 * length) - length ** 3 / 3
                      + center_x * length ** 2 - center_x ** 2 * length)
        y1, x1 = center_y - r2, length - center_x
        terminal = polynomial - center_y * (y1 * x1 + parameter ** 2 * complex_phase(complex(y1, x1)))
        volume = (terminal - initial) * pi
    elif profile == "Sph":
        rate = 4 * pi * cutoff_hz / sound_speed
        sphere_radius = 4 / rate * parameter
        sag = sphere_radius - sqrt(sphere_radius ** 2 - r1 ** 2)
        upper = log(1 / (rate * sag)) / rate
        step, previous, volume = length / 1000, r1, 0.0
        for index in range(1001):
            x = step * index
            low, high = x, upper
            for _ in range(256):
                axial = (high + low) / 2
                residual = axial + sag - sag * exp(axial * rate) - x
                if residual < 0:
                    low = axial
                else:
                    high = axial
                if abs(high - low) < 1e-6:
                    break
            else:
                raise ValueError("spherical volume failed to converge")
            radius = sqrt(2 * sphere_radius * sag * exp(axial * rate)
                          - sag ** 2 * exp(axial * 2 * rate))
            if index > 0:
                volume += step * (pi * ((radius + previous) / 2) ** 2)
            previous = radius
    elif profile == "Tra":
        maximum_radius = sound_speed / (2 * pi * cutoff_hz)
        rounded_radius = sqrt((floor(pi * maximum_radius ** 2 * 100) / 100) / pi)

        def remaining_axial(radius, maximum):
            root = sqrt(maximum ** 2 - radius ** 2)
            return maximum * log((maximum + root) / radius) - root

        # shortcut: Python decimal rounding, verify VB Format ties before bit-exact UI claims.
        length = round(remaining_axial(r1, rounded_radius) - remaining_axial(r2, rounded_radius), 2)
        offset = remaining_axial(r1, maximum_radius)
        step, previous, volume = length / 1000, r1, 0.0
        for index in range(1001):
            x = min(step * index, length)
            low, high = r1, maximum_radius
            for _ in range(256):
                radius = (high + low) / 2
                distance = offset - remaining_axial(radius, maximum_radius)
                if distance < x:
                    low = radius
                else:
                    high = radius
                if abs(high - low) < 1e-6:
                    break
            else:
                raise ValueError("tractrix volume failed to converge")
            if index > 0:
                volume += step * (pi * ((radius + previous) / 2) ** 2)
            previous = radius
    else:
        raise ValueError(f"unknown Hornresp profile: {profile!r}")
    return volume / 1000, length
