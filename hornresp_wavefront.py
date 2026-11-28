"""Hornresp 60.60 frmWavefront grid, signed diaphragm sources, and .wfs designs."""

from dataclasses import dataclass
from math import cos, isfinite, pi, sin, sqrt
from pathlib import Path


WAVEFRONT_RESOLUTIONS = (27, 45, 81, 135)
_PADDING = 20
_PHASE_STEP = .25
_DELAY_UNITS = ('elements', 'ms', 'cm', 'degrees')


@dataclass(frozen=True)
class WavefrontSource:
    """Drive on a grid cell. Side zero stores settings at a diaphragm marker."""

    power_db: float = 0
    delay: float = 0
    delay_unit: str = 'elements'
    reverse: bool = False
    side: int = 1

    def __post_init__(self):
        if not isfinite(self.power_db):
            raise ValueError('Source power must be finite')
        if not isfinite(self.delay) or self.delay < 0 or self.delay_unit not in _DELAY_UNITS:
            raise ValueError('Source delay requires nonnegative elements, ms, cm or degrees')
        if self.side not in (-1, 0, 1):
            raise ValueError('Source side must be -1, 0 or 1')

    def seconds(self, element_size_cm, frequency_hz, sound_speed_cm_s):
        scale = (element_size_cm/sound_speed_cm_s, .001, 1/sound_speed_cm_s, 1/(360*frequency_hz))
        return self.delay * scale[_DELAY_UNITS.index(self.delay_unit)]


def _line(start, end):
    x1, y1 = start
    x2, y2 = end
    if x1 == x2 and y1 == y2:
        return (start,)
    if abs(x2-x1) >= abs(y2-y1):
        if x1 > x2:
            x1, x2, y1, y2 = x2, x1, y2, y1
        return tuple((x, round(y1+(y2-y1)*(x-x1)/(x2-x1))) for x in range(x1, x2+1))
    if y1 > y2:
        x1, x2, y1, y2 = x2, x1, y2, y1
    return tuple((round(x1+(x2-x1)*(y-y1)/(y2-y1)), y) for y in range(y1, y2+1))


class WavefrontDesign:
    """Editable visible square. Coordinates are zero-based (x, y), y down."""

    def __init__(self, resolution=27, element_size_cm=.1):
        if type(resolution) is not int or resolution not in WAVEFRONT_RESOLUTIONS:
            raise ValueError('Wavefront resolution must be 27, 45, 81 or 135')
        if not isfinite(element_size_cm) or element_size_cm <= 0:
            raise ValueError('Element size must be positive and finite')
        self.resolution = resolution
        self.element_size_cm = element_size_cm
        self.walls: set[tuple[int, int]] = set()
        self.markers: set[tuple[int, int]] = set()
        self.sources: dict[tuple[int, int], WavefrontSource] = {}

    @property
    def window_size_cm(self):
        return self.element_size_cm*self.resolution

    def _point(self, point):
        x, y = point
        if type(x) is not int or type(y) is not int or not (0 <= x < self.resolution and 0 <= y < self.resolution):
            raise ValueError('Grid coordinate outside wavefront design')
        return x, y

    def set_wall(self, point, enabled=True):
        point = self._point(point)
        if enabled:
            self.erase(point)
            self.walls.add(point)
        else:
            self.walls.discard(point)

    def wall_line(self, start, end, enabled=True):
        for point in _line(self._point(start), self._point(end)):
            self.set_wall(point, enabled)

    def wall_box(self, first, second, enabled=True):
        x1, y1 = self._point(first)
        x2, y2 = self._point(second)
        for start, end in (((x1,y1),(x1,y2)), ((x1,y2),(x2,y2)), ((x2,y2),(x2,y1)), ((x2,y1),(x1,y1))):
            self.wall_line(start, end, enabled)

    def erase(self, point):
        point = self._point(point)
        self.walls.discard(point)
        self.markers.discard(point)
        self.sources.pop(point, None)

    def point_source(self, point, *, power_db=0, delay=0, delay_unit='elements', reverse=False):
        point = self._point(point)
        source = WavefrontSource(power_db, delay, delay_unit, reverse)
        self.erase(point)
        self.markers.add(point)
        self.sources[point] = source

    def driver_source(self, start, end, *, power_db=0, delay=0, delay_unit='elements', reverse=False):
        x1, y1 = self._point(start)
        x2, y2 = self._point(end)
        if start == end:
            self.point_source(start, power_db=power_db, delay=delay, delay_unit=delay_unit, reverse=reverse)
            return
        center = _line((x1,y1), (x2,y2))
        dx, dy = (0, -1) if abs(x2-x1) >= abs(y2-y1) else (1, 0)
        positive = WavefrontSource(power_db, delay, delay_unit, reverse)
        negative = WavefrontSource(power_db, delay, delay_unit, reverse, -1)
        middle = WavefrontSource(power_db, delay, delay_unit, reverse, 0)
        cells = [(point, middle) for point in center]
        cells += [((x+dx,y+dy), positive) for x,y in center]
        cells += [((x-dx,y-dy), negative) for x,y in center]
        for point, source in cells:
            self._point(point)
        for point, source in cells:
            self.erase(point)
            self.sources[point] = source
            if source.side == 0:
                self.markers.add(point)

    def to_wfs(self):
        """Text written by ExportWave. The first line gives visible window cm."""
        records = [str(self.window_size_cm)]
        for y in range(self.resolution):
            for x in range(self.resolution):
                point = x, y
                source = self.sources.get(point)
                if point in self.walls:
                    records.append('W')
                elif source is None and point not in self.markers:
                    records.append('X')
                else:
                    source = source or WavefrontSource(side=0)
                    marker = 'A' if point in self.markers else 'B'
                    side = {1:'A', -1:'B', 0:'C'}[source.side]
                    polarity = 'B' if source.reverse else 'A'
                    unit = 'ABCD'[_DELAY_UNITS.index(source.delay_unit)]
                    power_code = round(source.power_db+77)
                    if not 32 <= power_code <= 126 or chr(power_code).isdecimal():
                        raise ValueError('Source power is outside the unambiguous .wfs character encoding')
                    power = chr(power_code)
                    records.append(f'{marker}{side}{polarity}{unit}{power}{source.delay:g}')
        return '\r\n'.join(records)+'\r\n'

    @classmethod
    def from_wfs(cls, content):
        records = content.splitlines()
        size = next((n for n in WAVEFRONT_RESOLUTIONS if n*n == len(records)-1), None)
        if size is None:
            raise ValueError('Invalid .wfs element count')
        design = cls(size, float(records[0].replace(',', '.'))/size)
        for i, text in enumerate(records[1:]):
            point = i % size, i // size
            if text == 'W':
                design.walls.add(point)
            elif text != 'X':
                if len(text) < 4 or text[0] not in 'AB' or text[1] not in 'ABC' or text[2] not in 'AB' or text[3] not in 'ABCD':
                    raise ValueError(f'Invalid .wfs cell {i}')
                if text[0] == 'A':
                    design.markers.add(point)
                # Legacy records have no encoded power byte and a numeric delay.
                encoded_power = len(text) > 4 and not text[4].isdecimal()
                power = ord(text[4])-77 if encoded_power else 0
                delay = float(text[5 if encoded_power else 4:].replace(',', '.') or 0)
                side = {'A':1, 'B':-1, 'C':0}[text[1]]
                design.sources[point] = WavefrontSource(power, delay, _DELAY_UNITS['ABCD'.index(text[3])],
                                                        text[2] == 'B', side)
        return design

    def save(self, path):
        Path(path).write_bytes(self.to_wfs().encode('cp1252'))

    @classmethod
    def open(cls, path):
        return cls.from_wfs(Path(path).read_bytes().decode('cp1252'))


@dataclass(frozen=True)
class WavefrontFrame:
    pressure: tuple[tuple[float, ...], ...]
    time_seconds: float
    aliasing: bool


def _wave_sweeps(size, walls):
    """Prepare both native serpentine orders and their reflected neighbor indices."""
    result = []
    for forward in (False, True):
        rows = range(1, size-1) if forward else range(size-2, 0, -1)
        sweep = []
        for row_index, y in enumerate(rows):
            reverse_x = forward == (row_index % 2 == 0)
            columns = range(size-2, 0, -1) if reverse_x else range(1, size-1)
            for x in columns:
                i = y*size+x
                if walls[i]:
                    continue
                west, east, north, south = i-1, i+1, i-size, i+size
                # A wall replaces the sample in its direction with the open
                # opposite sample. With two walls both use the center.
                horizontal = (east if walls[west] else west, west if walls[east] else east)
                vertical = (north if walls[south] else south, south if walls[north] else north)
                if walls[west] and walls[east]:
                    horizontal = i, i
                if walls[north] and walls[south]:
                    vertical = i, i
                sweep.append((i, *horizontal, *vertical))
        result.append(tuple(sweep))
    return tuple(result)


def _advance_wave(pressure, quadrature, sweep, gains, phase_step):
    sine = sin(phase_step)
    half = sin(phase_step/2)
    decay = 1-sqrt(4*half*half-sine*sine)
    for i, west, east, south, north in sweep:
        average = (((pressure[east]+pressure[west])+pressure[south])+pressure[north])*.25
        difference = pressure[i]-average
        old_q = quadrature[i]
        if gains[i] != 1:
            difference *= gains[i]
            old_q *= gains[i]
        pressure[i] = decay*difference+average-sine*old_q
        quadrature[i] = sine*difference+decay*old_q


class WavefrontSimulation:
    """Stateful original updates on a 20-element halo, cropped for display."""

    def __init__(self, design, frequency_hz=100, *, sound_speed_cm_s=34400):
        if not isinstance(design, WavefrontDesign):
            raise ValueError('Require a WavefrontDesign')
        if not all(isfinite(v) and v > 0 for v in (frequency_hz, sound_speed_cm_s)):
            raise ValueError('Wavefront frequency and sound speed must be positive and finite')
        self.design = design
        self.frequency_hz = frequency_hz
        self.sound_speed_cm_s = sound_speed_cm_s
        self.reset()

    @property
    def aliasing(self):
        return self.sound_speed_cm_s/(self.frequency_hz*self.design.element_size_cm) < 7

    def reset(self):
        size = self.design.resolution+2*_PADDING
        last = size-_PADDING-1
        self._size = size
        self._pressure = [0.0]*(size*size)
        self._quadrature = [0.0]*(size*size)
        walls = [False]*(size*size)
        for y in range(size):
            visible_y = min(last,max(_PADDING,y))-_PADDING
            for x in range(size):
                visible_x = min(last,max(_PADDING,x))-_PADDING
                walls[y*size+x] = (visible_x,visible_y) in self.design.walls
        self._sweeps = _wave_sweeps(size,walls)
        self._gains = [1.0]*(size*size)
        for layer in range(_PADDING):
            opposite = size-layer-1
            gain = .999-(_PADDING-layer)*.002
            for position in range(size):
                self._gains[position*size+layer] = self._gains[position*size+opposite] = gain
                self._gains[layer*size+position] = self._gains[opposite*size+position] = gain
        self._sources = []
        for (x,y), source in self.design.sources.items():
            if source.side:
                i = (y+_PADDING)*size+x+_PADDING
                amplitude = source.side*(-1 if source.reverse else 1)*10**(source.power_db/20)
                delay = source.seconds(self.design.element_size_cm,self.frequency_hz,self.sound_speed_cm_s)
                self._sources.append((i,amplitude,2*pi*self.frequency_hz*delay))
        self.iterations = 0
        self._phase = 0.
        self._forward = True
        self._time_per_phase = self.design.element_size_cm/(self.sound_speed_cm_s*2)
        return self.frame()

    def advance(self, iterations=1):
        if type(iterations) is not int or iterations < 0:
            raise ValueError('Wavefront iterations must be a nonnegative integer')
        for _ in range(iterations):
            _advance_wave(self._pressure,self._quadrature,self._sweeps[self._forward],self._gains,_PHASE_STEP)
            self._forward = not self._forward
            self._phase += _PHASE_STEP
            driven_phase = 2*pi*self.frequency_hz*self._phase*self._time_per_phase
            for i, amplitude, delay in self._sources:
                self._pressure[i] = amplitude*cos(driven_phase-delay)
                self._quadrature[i] = 0.
        self.iterations += iterations
        return self.frame()

    def frame(self):
        grid = self._pressure
        start, end = _PADDING, self._size-_PADDING
        rows = tuple(tuple(grid[y*self._size+start:y*self._size+end]) for y in range(start,end))
        return WavefrontFrame(rows,self._phase*self._time_per_phase,self.aliasing)
