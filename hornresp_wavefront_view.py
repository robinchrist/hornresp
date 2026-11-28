"""Current-record raster geometry and Matplotlib controls for frmWavefront."""

from math import exp, isfinite, pi, sqrt

from hornresp_topologies import NativeHornSegment
from hornresp_wavefront import (
    WAVEFRONT_RESOLUTIONS, WavefrontDesign, WavefrontSimulation, WavefrontSource, _line,
)
from hornresp_wavefront_preset_data import WAVEFRONT_RASTERS

WAVEFRONT_FREQUENCIES = tuple(range(100,1100,100))+tuple(range(2000,21000,1000))
WAVEFRONT_PRESET_NAMES = tuple(WAVEFRONT_RASTERS)


def wavefront_from_horn(segments, *, resolution=135, driver_area_cm2=None, closed_mouth=False):
    """Raster the native Current Record axial view for continuous Con/Exp/Par/Cyl."""
    segments = tuple(segments)
    if (not 1 <= len(segments) <= 4 or any(not isinstance(s, NativeHornSegment)
            or s.profile not in ('Con','Exp','Par','Cyl') for s in segments)):
        raise ValueError('Current Record needs one to four Con/Exp/Par/Cyl segments')
    if any(left.mouth_area_cm2 != right.throat_area_cm2 for left,right in zip(segments,segments[1:])):
        raise ValueError('Current Record cannot open stepped segments')
    if resolution not in (81, 135):
        raise ValueError('Current Record uses 81 or 135 elements')
    if driver_area_cm2 is not None and (not isfinite(driver_area_cm2) or driver_area_cm2 <= 0):
        raise ValueError('Driver area must be positive and finite')
    radii = [sqrt(s.throat_area_cm2/pi) for s in segments]
    radii.append(sqrt(segments[-1].mouth_area_cm2/pi))
    length = sum(s.length_cm for s in segments)
    radius = max(radii)
    longitudinal_limit, radial_limit = (51,25) if resolution == 81 else (85,42)
    cell = length/longitudinal_limit if length > radius*2 else radius/radial_limit
    design = WavefrontDesign(resolution, cell)
    center = resolution//2
    start, axial_length = 0, 0.
    previous = max(1, round(radii[0]/cell))
    for index, segment in enumerate(segments):
        r1, r2 = (max(1, round(r/cell)) for r in radii[index:index+2])
        axial_length += max(1., segment.length_cm/cell)
        stop = round(axial_length)
        count = max(1, stop-start)
        for offset in range(1,count+1):
            t = offset/count
            if segment.profile == 'Exp':
                current = round(r1*(r2/r1)**t)
            elif segment.profile == 'Par':
                current = round(sqrt(r1*r1+(r2*r2-r1*r1)*t))
            else:
                current = round(r1+(r2-r1)*t)
            x = start+offset-1
            for y in range(min(previous,current),max(previous,current)+1):
                design.walls.update(((x,center-y),(x,center+y)))
            previous = current
        start = stop
    if closed_mouth:
        design.wall_line((start-1,center-previous), (start-1,center+previous))
    drive_radius = radii[0] if driver_area_cm2 is None else max(radii[0],sqrt(driver_area_cm2/pi))
    drive_radius = max(1, round(drive_radius/cell))
    for y in range(max(0,center-drive_radius), min(resolution,center+drive_radius+1)):
        design.sources[0,y] = WavefrontSource()
    return design


def wavefront_piston_in_baffle(resolution=81):
    """The original 100 cm Piston in Baffle preset."""
    return wavefront_preset('Piston in Baffle',resolution=resolution)


def wavefront_preset(name, *, resolution=81):
    """Load the original no-delay preset raster at a supported grid resolution."""
    if name not in WAVEFRONT_RASTERS:
        raise ValueError(f'Unknown wavefront preset {name!r}')
    layouts = WAVEFRONT_RASTERS[name]
    try:
        cell, rows = layouts[resolution]
    except KeyError:
        allowed = ', '.join(map(str,layouts))
        raise ValueError(f'{name} uses these resolutions in elements: {allowed}') from None
    design = WavefrontDesign(resolution,cell)
    for y,runs in rows:
        for row in {y,resolution-y-1}:
            for first,last,flags in runs:
                drive = (flags>>2)-1
                for x in range(first,last+1):
                    point = x,row
                    if flags&1:
                        design.walls.add(point)
                    if flags&2:
                        design.markers.add(point)
                    if drive or flags&2:
                        design.sources[point] = WavefrontSource(side=drive)
    return design


# 0x10f2fc0 sets 256 RGB entries. These are the boundaries of its linear runs.
_PALETTE_STOPS = ((0,(0,0,131)), (31,(0,0,255)), (63,(0,128,255)),
                  (64,(0,131,255)), (95,(0,255,255)), (126,(124,255,131)),
                  (127,(128,255,128)), (128,(131,255,124)), (159,(255,255,0)),
                  (190,(255,131,0)), (191,(255,128,0)), (223,(255,0,0)),
                  (254,(131,0,0)), (255,(128,0,0)))
WAVEFRONT_PALETTE = tuple(
    tuple(a+(b-a)*(i-start)//(end-start) for a,b in zip(first,last))
    for (start,first),(end,last) in zip(_PALETTE_STOPS,_PALETTE_STOPS[1:])
    for i in range(start,end)
) + (_PALETTE_STOPS[-1][1],)


def wavefront_pixels(design, frame, *, level=50, show_sources=True):
    """Native signed pressure brightness, clamped to the original palette."""
    amplitude = exp(.05*level-2.5)
    rows = []
    for y, row in enumerate(frame.pressure):
        colors = []
        for x, value in enumerate(row):
            point = x,y
            if point in design.markers:
                color = (255,0,255) if show_sources else (255,255,255)
            elif point in design.walls:
                color = (128,128,128)
            else:
                index = round((min(1,max(-1,amplitude*value))+1)*127.5)
                color = WAVEFRONT_PALETTE[index]
            colors.append(color)
        rows.append(tuple(colors))
    return tuple(rows)


class WavefrontEditor:
    """Start/stop and edit a waveform on an existing Matplotlib axes."""

    def __init__(self, ax, simulation, iterations_per_frame, interval_ms):
        self.ax = ax
        self.simulation = simulation
        self.iterations_per_frame = iterations_per_frame
        self.level = 50
        self.source = WavefrontSource()
        self.preset_name = None
        self.edit_mode = True
        self.running = False
        self.show_sources = True
        self._pending = None
        self._selected = None
        self._paint = None
        self._reserve = None
        self._message = ''
        self._canvas = ax.figure.canvas
        self._timer = self._canvas.new_timer(interval=interval_ms)
        self._timer.add_callback(self.step)
        self._image = ax.imshow(wavefront_pixels(simulation.design,simulation.frame()),
                                interpolation='nearest', origin='upper')
        ax.set(xlabel='Horizontal grid element', ylabel='Vertical grid element')
        ax.format_coord = self._readout
        self._canvas.mpl_connect('button_press_event',self._press)
        self._canvas.mpl_connect('button_release_event',self._release)
        self._canvas.mpl_connect('motion_notify_event',self._drag)
        self._canvas.mpl_connect('key_press_event',self._key)
        self._redraw()

    def set_source(self, *, power_db=0, delay=0, delay_unit='elements', reverse=False):
        self.source = WavefrontSource(power_db,delay,delay_unit,reverse)

    def set_frequency(self, frequency_hz):
        self._select(self.simulation.design, frequency_hz)

    def set_window_size(self, size_cm):
        design = self.simulation.design
        new = WavefrontDesign(design.resolution,size_cm/design.resolution)
        new.walls.update(design.walls)
        new.markers.update(design.markers)
        new.sources.update(design.sources)
        self.preset_name = None
        self._select(new)

    def open(self, path):
        design = WavefrontDesign.open(path)
        self._reserve = None
        self.preset_name = None
        self._select(design)

    def save(self, path):
        self.simulation.design.save(path)

    def select_preset(self, name):
        layouts = WAVEFRONT_RASTERS.get(name)
        if layouts is None:
            raise ValueError(f'Unknown wavefront preset {name!r}')
        current = self.simulation.design.resolution
        resolution = current if current in layouts else min(layouts)
        self.preset_name = name
        self._reserve = None
        self._select(wavefront_preset(name,resolution=resolution))

    def set_resolution(self, resolution):
        if self.preset_name is not None:
            self._select(wavefront_preset(self.preset_name,resolution=resolution))
            return
        old = self.simulation.design
        new = WavefrontDesign(resolution, old.element_size_cm)
        if self._reserve is None:
            self._reserve = WavefrontDesign(max(WAVEFRONT_RESOLUTIONS), old.element_size_cm)
        reserve = self._reserve
        offset = (reserve.resolution-old.resolution)//2
        for y in range(old.resolution):
            for x in range(old.resolution):
                point = x+offset,y+offset
                reserve.erase(point)
                if (x,y) in old.walls:
                    reserve.walls.add(point)
                if (x,y) in old.markers:
                    reserve.markers.add(point)
                if (x,y) in old.sources:
                    reserve.sources[point] = old.sources[x,y]
        offset = (reserve.resolution-resolution)//2
        for y in range(resolution):
            for x in range(resolution):
                point = x+offset,y+offset
                if point in reserve.walls:
                    new.walls.add((x,y))
                if point in reserve.markers:
                    new.markers.add((x,y))
                if point in reserve.sources:
                    new.sources[x,y] = reserve.sources[point]
        self._select(new)

    def _select(self, design, frequency_hz=None):
        current = self.simulation
        frequency_hz = current.frequency_hz if frequency_hz is None else frequency_hz
        replacement = WavefrontSimulation(design,frequency_hz,sound_speed_cm_s=current.sound_speed_cm_s)
        self.stop()
        self.simulation = replacement
        self._pending = self._selected = None
        self._message = ''
        size = design.resolution-.5
        self._image.set_extent((-.5,size,size,-.5))
        self._redraw()

    def start(self):
        if self.simulation.aliasing:
            return
        self.running = True
        self._timer.start()
        self._redraw()

    def stop(self):
        self.running = False
        self._timer.stop()

    def step(self):
        if self.simulation.aliasing:
            return
        self.simulation.advance(self.iterations_per_frame)
        self._redraw()

    def clear_waves(self):
        self.simulation.reset()
        self._redraw()

    def clear_walls(self):
        self.preset_name = None
        self.simulation.design.walls.clear()
        self.clear_waves()

    def _erase(self, point):
        design = self.simulation.design
        source = design.sources.get(point)
        if point in design.markers and source is not None and source.side == 0:
            x,y = point
            for dx,dy in ((1,0),(0,-1)):
                a,b = (x+dx,y+dy),(x-dx,y-dy)
                positive,negative = design.sources.get(a),design.sources.get(b)
                if positive is not None and negative is not None and positive.side == 1 and negative.side == -1:
                    design.erase(a)
                    design.erase(b)
        design.erase(point)

    def _redraw(self):
        frame = self.simulation.frame()
        design = self.simulation.design
        self._image.set_data(wavefront_pixels(design, frame,level=self.level,show_sources=self.show_sources))
        title = f'{self.simulation.frequency_hz:g} Hz · {frame.time_seconds*1000:.2f} ms'
        if self.preset_name is not None:
            title = f'{self.preset_name} · {title}'
        if frame.aliasing:
            title += ' · Higher definition required'
        if self._message:
            title += f' · {self._message}'
        self.ax.set_title(title)
        self._canvas.draw_idle()

    def _point(self, x, y):
        if x is None or y is None:
            return None
        point = round(x),round(y)
        if all(0 <= n < self.simulation.design.resolution for n in point):
            return point
        return None

    def _readout(self, x, y):
        point = self._point(x,y)
        if point is None:
            return ''
        source = self.simulation.design.sources.get(point)
        text = f'Element {point[0]}, {point[1]}'
        if source is not None:
            text += ' · Source'
            if source.reverse:
                text += ' · Reverse polarity'
            if source.power_db:
                text += f' · {source.power_db:+g} dB'
            if source.delay:
                text += f' · Delay {source.delay:g} {source.delay_unit}'
        return text

    def _press(self, event):
        if event.inaxes is not self.ax or event.button != 1 or not self.edit_mode or self.running:
            return
        point = self._point(event.xdata,event.ydata)
        if point is None:
            return
        self._selected = point
        design = self.simulation.design
        modifier = next((key for key in ('shift','control','alt') if key in event.modifiers), event.key)
        if modifier in ('shift','control','ctrl','alt'):
            mode = 'control' if modifier == 'ctrl' else modifier
            if self._pending is None or self._pending[0] != mode:
                self._pending = mode,point
                return
            _, start = self._pending
            self._pending = None
            if mode == 'shift':
                design.wall_line(start,point,start not in design.walls)
            elif mode == 'control':
                design.wall_box(start,point,start not in design.walls)
            else:
                source = self.source
                try:
                    design.driver_source(start,point,power_db=source.power_db,delay=source.delay,
                                         delay_unit=source.delay_unit,reverse=source.reverse)
                except ValueError:
                    self._message = 'Driver needs one cell on each side'
                    self._redraw()
                    return
        else:
            self._paint = False if point in design.walls or point in design.sources else True
            if not self._paint:
                self._erase(point)
            else:
                design.set_wall(point)
        self.preset_name = None
        self._message = ''
        self.clear_waves()

    def _release(self, event):
        self._paint = None

    def _drag(self, event):
        if (self._paint is None or event.inaxes is not self.ax or event.button != 1 or self.running):
            return
        point = self._point(event.xdata,event.ydata)
        if point is None or point == self._selected:
            return
        design = self.simulation.design
        if self._paint:
            design.wall_line(self._selected,point)
        else:
            for cell in _line(self._selected,point):
                self._erase(cell)
        self._selected = point
        self.clear_waves()

    def _key(self, event):
        if event.inaxes is not None and event.inaxes is not self.ax:
            return
        if event.key == ' ':
            self.stop() if self.running else self.start()
        elif event.key == 'escape':
            self.stop()
            self._pending = None
        elif event.key == 'enter' and not self.running:
            self.step()
        elif (event.key in ('left','right','up','down') and self._selected is not None
              and self.edit_mode and not self.running):
            dx,dy = {'left':(-1,0),'right':(1,0),'up':(0,-1),'down':(0,1)}[event.key]
            design = self.simulation.design
            x,y = self._selected
            point = self._point(x+dx,y+dy)
            if point is not None:
                if (x,y) in design.walls:
                    design.set_wall(point)
                else:
                    self._erase(point)
                self._selected = point
                self.clear_waves()


def _wavefront_controls(editor):
    from matplotlib.widgets import Button, CheckButtons, RadioButtons, Slider, TextBox

    figure = editor.ax.figure
    figure.subplots_adjust(right=.64)
    controls = []

    def field(widget, bounds, *args, **kwargs):
        control = widget(figure.add_axes(bounds), *args, **kwargs)
        controls.append(control)
        return control

    run = field(Button,(.70,.91,.13,.05),'Start / Stop')
    step = field(Button,(.84,.91,.06,.05),'Step')
    clear = field(Button,(.91,.91,.08,.05),'Clear waves')
    run.on_clicked(lambda _: editor.stop() if editor.running else editor.start())
    step.on_clicked(lambda _: editor.step())
    clear.on_clicked(lambda _: editor.clear_waves())
    display = field(Slider,(.77,.85,.17,.04),'Level',0,100,valinit=50,valstep=1)
    settings = field(CheckButtons,(.70,.74,.27,.10),('Edit system','Show sources','Reverse polarity'),
                     (True,True,False))
    resolution = field(RadioButtons,(.70,.50,.10,.22),tuple(map(str,WAVEFRONT_RESOLUTIONS)),
                       active=WAVEFRONT_RESOLUTIONS.index(editor.simulation.design.resolution))
    units = field(RadioButtons,(.82,.50,.16,.22),('elements','ms','cm','degrees'))
    frequency = field(TextBox,(.80,.44,.16,.04),'Frequency (Hz)', f'{editor.simulation.frequency_hz:g}')
    window = field(TextBox,(.80,.38,.16,.04),'Window (cm)', f'{editor.simulation.design.window_size_cm:g}')
    power = field(TextBox,(.80,.32,.16,.04),'Power (dB)', '0')
    delay = field(TextBox,(.80,.26,.16,.04),'Delay', '0')
    path = field(TextBox,(.76,.18,.22,.04),'WFS file', '')
    open_file = field(Button,(.70,.10,.13,.05),'Open')
    save_file = field(Button,(.84,.10,.13,.05),'Save')
    clear_walls = field(Button,(.70,.04,.13,.04),'Clear walls')
    ordinary_controls = tuple(controls)
    presets = field(Button,(.84,.04,.13,.04),'Presets')
    preset_picker = field(RadioButtons,(.69,.13,.30,.80),WAVEFRONT_PRESET_NAMES)
    preset_picker.ax.set_visible(False)

    def apply(action, *values):
        try:
            action(*values)
            editor._message = ''
        except (OSError, ValueError) as error:
            editor._message = str(error)
        editor._redraw()

    def configure_source(_):
        apply(lambda: editor.set_source(power_db=float(power.text),delay=float(delay.text),
                                        delay_unit=units.value_selected,reverse=settings.get_status()[2]))

    def toggle(_):
        editor.edit_mode,editor.show_sources,_ = settings.get_status()
        configure_source(None)

    def change_resolution(label):
        apply(editor.set_resolution,int(label))
        sync_design_controls()

    def sync_design_controls():
        resolution.eventson = False
        resolution.set_active(WAVEFRONT_RESOLUTIONS.index(editor.simulation.design.resolution))
        resolution.eventson = True
        window.eventson = False
        window.set_val(f'{editor.simulation.design.window_size_cm:g}')
        window.eventson = True

    def open_design():
        editor.open(path.text)
        sync_design_controls()

    def toggle_presets(_):
        visible = not preset_picker.ax.get_visible()
        preset_picker.ax.set_visible(visible)
        for control in ordinary_controls:
            control.ax.set_visible(not visible)
        editor._canvas.draw_idle()

    def apply_preset(name):
        apply(editor.select_preset,name)
        sync_design_controls()
        toggle_presets(None)

    def change_level(value):
        editor.level = value
        editor._redraw()

    display.on_changed(change_level)
    settings.on_clicked(toggle)
    resolution.on_clicked(change_resolution)
    units.on_clicked(configure_source)
    power.on_submit(configure_source)
    delay.on_submit(configure_source)
    frequency.on_submit(lambda text: apply(lambda: editor.set_frequency(float(text))))
    window.on_submit(lambda text: apply(lambda: editor.set_window_size(float(text))))
    open_file.on_clicked(lambda _: apply(open_design))
    save_file.on_clicked(lambda _: apply(editor.save,path.text))
    clear_walls.on_clicked(lambda _: editor.clear_walls())
    presets.on_clicked(toggle_presets)
    preset_picker.on_clicked(apply_preset)
    return tuple(controls)


def plot_wavefront(simulation, *, iterations_per_frame=1, interval_ms=75, ax=None):
    """Plot the current field and attach a live editor as ax.wavefront_editor."""
    if not isinstance(simulation,WavefrontSimulation):
        raise ValueError('Require a WavefrontSimulation')
    if any(type(value) is not int or value < 1 for value in (iterations_per_frame,interval_ms)):
        raise ValueError('Iterations per frame and update interval must be positive integers')
    standalone = ax is None
    if ax is None:
        from matplotlib import pyplot
        _,ax = pyplot.subplots(figsize=(10,7))
    ax.wavefront_editor = WavefrontEditor(ax,simulation,iterations_per_frame,interval_ms)
    if standalone:
        ax.wavefront_editor.controls = _wavefront_controls(ax.wavefront_editor)
    return ax
