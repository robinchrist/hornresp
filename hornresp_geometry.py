"""Native geometry primitives; caller coordinate conventions remain to be traced."""

import math
from collections.abc import Sequence


def degrees_to_radians(degrees: float) -> float:
    """0x10b0bb0: atan(1) / 45 * degrees, returned through x87 ST(0)."""
    return (math.atan(1.0) / 45.0) * degrees


def rotation_matrix(first_degrees: float, second_degrees: float) -> tuple:
    """0x10b0a30: the row-major homogeneous matrix Ry(-second) Rx(-first)."""
    first = degrees_to_radians(first_degrees)
    second = degrees_to_radians(second_degrees)
    sa, ca = math.sin(first), math.cos(first)
    sb, cb = math.sin(second), math.cos(second)
    return (
        (cb, sa * sb, -ca * sb, 0.0),
        (0.0, ca, sa, 0.0),
        (sb, -sa * cb, ca * cb, 0.0),
        (0.0, 0.0, 0.0, 1.0),
    )


def apply_matrix(vector: Sequence[float], matrix: Sequence[Sequence[float]]) -> tuple:
    """0x10b0970: multiply a four-component column vector by a 4x4 matrix."""
    if len(vector) != 4 or len(matrix) != 4 or any(len(row) != 4 for row in matrix):
        raise ValueError('Expected a four-component vector and a 4x4 matrix')
    return tuple(((row[0] * vector[0] + row[1] * vector[1])
                  + row[2] * vector[2]) + row[3] * vector[3] for row in matrix)
