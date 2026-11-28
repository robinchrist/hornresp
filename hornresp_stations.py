"""Hornresp local pressure, flow, motion and impedance chart quantities (SI)."""
from dataclasses import dataclass
from math import degrees, inf, pi, sqrt

from hornresp_derived import DerivedChart
from hornresp_math import complex_phase


@dataclass(frozen=True)
class ThroatImpedance:
    acoustic_ohms: complex  # MKS acoustic ohms (Pa s/m³)
    normalized: complex      # Z S / (rho c)


@dataclass(frozen=True)
class AcousticStation:
    name: str
    area_cm2: float
    flow_rms_m3_s: complex
    pressure_rms_pa: complex
    display_label: str | None = None

    @property
    def peak_pressure_pa(self):
        return sqrt(2)*abs(self.pressure_rms_pa)

    @property
    def peak_velocity_m_s(self):
        return sqrt(2)*abs(self.flow_rms_m3_s)/(self.area_cm2*1e-4)

    def strouhal(self, frequency_hz):
        if self.name != 'port_outlet':
            raise ValueError('Strouhal number requires the outlet of a port')
        u = self.peak_velocity_m_s
        return sqrt(self.area_cm2/pi)*.01*2*pi*frequency_hz/u if u else inf


@dataclass(frozen=True)
class DiaphragmReport:
    frequency_hz: float
    area_cm2: float
    velocity_rms: complex
    front_pressure_rms_pa: complex
    rear_pressure_rms_pa: complex   # same physical pressure orientation as the front
    electrical_impedance: complex

    def peak_pressure_pa(self, side='total'):
        pressures = {'front': self.front_pressure_rms_pa, 'rear': self.rear_pressure_rms_pa,
                     'total': self.front_pressure_rms_pa-self.rear_pressure_rms_pa}
        if side not in pressures:
            raise ValueError('Choose front, rear or total diaphragm pressure')
        return sqrt(2)*abs(pressures[side])

    def peak_force_n(self, side='total'):
        return self.peak_pressure_pa(side)*self.area_cm2*1e-4

    @property
    def peak_velocity_m_s(self):
        return sqrt(2)*abs(self.velocity_rms)

    @property
    def peak_acceleration_m_s2(self):
        return 2*pi*self.frequency_hz*self.peak_velocity_m_s

    @property
    def impedance_phase_degrees(self):
        return degrees(complex_phase(self.electrical_impedance))


_THROAT_EXITS = {'throat_chamber_exit':'Throat Chamber Exit', 'throat_port_exit':'Throat Port Exit',
                 'throat_adaptor_entry':'Throat Adaptor Entry'}


def _chart_station(point, location, native):
    if native and point.display_stations is not None:
        for station in point.display_stations:
            if location is None or location == station.name:
                return station
        raise ValueError(f'Chart station {location!r} unavailable for this output')
    if native and location in (None,'throat'):
        for station in point.acoustic_stations:
            if station.name in _THROAT_EXITS:
                return station
    return point.station(location)


def mechanical_chart(sweep, quantity, *, location=None, side='total', native=True):
    """Select the original chart plane, or use the physical station with native=False."""
    stations = {'sound_pressure': ('peak_pressure_pa','Peak sound pressure (Pa)'),
                'particle_velocity': ('peak_velocity_m_s','Peak particle velocity (m/s)'),
                'strouhal': (None,'Port outlet Strouhal number'),
                'passive_displacement': (None,'Passive radiator peak displacement (mm)')}
    motion = {'diaphragm_pressure': ('peak_pressure_pa','Diaphragm peak pressure (Pa)'),
              'diaphragm_force': ('peak_force_n','Diaphragm peak force (N)'),
              'velocity': ('peak_velocity_m_s','Diaphragm peak velocity (m/s)'),
              'acceleration': ('peak_acceleration_m_s2','Diaphragm peak acceleration (m/s²)'),
              'impedance_phase': ('impedance_phase_degrees','Electrical impedance phase (degrees)'),
              'displacement': ('peak_displacement_mm','Diaphragm peak displacement (mm)')}
    points = sweep.responses[11:-2]
    if quantity in stations:
        field, label = stations[quantity]
        if location is None and quantity in ('strouhal','passive_displacement'):
            location = 'port_outlet' if quantity == 'strouhal' else 'passive_radiator'
        selected = tuple(_chart_station(point,location,native) for point in points)
        if quantity in ('sound_pressure','particle_velocity') and native:
            name = selected[0].display_label or _THROAT_EXITS.get(selected[0].name)
            if name:
                label = f'{name} {label[0].lower()}{label[1:]}'
        def value_at(point, station):
            if quantity == 'strouhal':
                return station.strouhal(point.frequency_hz)
            if quantity == 'passive_displacement':
                if station.name != 'passive_radiator':
                    raise ValueError('Choose the passive radiator')
                return station.peak_velocity_m_s*1000/(2*pi*point.frequency_hz)
            return getattr(station,field)
        return DerivedChart(tuple(p.frequency_hz for p in points),
                            tuple(value_at(point,station) for point,station in zip(points,selected)),label)
    elif quantity in motion:
        field, label = motion[quantity]
        def value(point):
            if quantity == 'displacement':
                return point.main_driver.peak_displacement_mm
            v = getattr(point.diaphragm, field)
            return v(side) if quantity in ('diaphragm_pressure','diaphragm_force') else v
    else:
        raise ValueError(f'Unknown mechanical chart {quantity!r}')
    return DerivedChart(tuple(p.frequency_hz for p in points), tuple(value(p) for p in points),label)


def plot_port_velocity_chart(sweep, *, strouhal=False, native=True, ax=None):
    """Port outlet velocity / Strouhal tool, including the three native limit lines."""
    from hornresp_derived import plot_derived_chart
    points = sweep.responses[11:-2]
    outlets = tuple(_chart_station(p,'port_outlet',native) for p in points)
    curves = (mechanical_chart(sweep,'particle_velocity',location='port_outlet',native=native),
              mechanical_chart(sweep,'strouhal',native=native))
    ax = plot_derived_chart(curves[int(strouhal)],ax=ax)
    good, = ax.plot([],[],color='green')
    bad, = ax.plot([],[],color='red')
    limit = 1.
    visible = False

    def draw_limit():
        x = curves[0].frequencies_hz
        threshold = tuple(limit if strouhal else
                          2*pi*f*.01*sqrt(outlet.area_cm2/pi)/limit for f,outlet in zip(x,outlets))
        for line, passes in ((good,True),(bad,False)):
            y = [val if (st > limit) == passes else float('nan') for val,st in zip(threshold,curves[1].values)]
            line.set_data(x,y)
            line.set_visible(visible)
        ax.relim(visible_only=True)
        ax.autoscale_view()
        ax.figure.canvas.draw_idle()

    def key(event):
        nonlocal visible, limit
        if event.key in ('l','L'):
            visible = not visible
        elif event.key in ('+','=','-'):
            limit = max(1.,min(2.,limit+(-.5 if event.key=='-' else .5)))
        else:
            return
        draw_limit()

    def switch(event):
        nonlocal strouhal
        if event.inaxes is ax and event.dblclick and event.button == 1 and event.key in ('control','ctrl'):
            strouhal = not strouhal
            ax.update_derived_chart(curves[int(strouhal)])
            draw_limit()

    ax.figure.canvas.mpl_connect('key_press_event',key)
    ax.figure.canvas.mpl_connect('button_press_event',switch)
    draw_limit()
    return ax
