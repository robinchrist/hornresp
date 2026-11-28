# Output stations

`point.station()` and `point.station(name)` report the selected physical
pressure and flow planes. The station's area is the physical area at the
reported plane. `sweep.mechanical_chart(...)` selects the original local
chart plane and title by default. Pass `native=False` for a physical trace.

## Selectors and units

- OD, OD1 and OD2 enter at S2, S3 and S4. With an active front chamber,
  the local chart moves to `throat_chamber_exit`. Its volume velocity
  is the total leaving the chamber, before the upstream/downstream
  division, and the velocity denominator is Atc. The physical
  `throat` station remains in the forward horn branch.
- TH and TH1 use the same selection without a chamber. An active chamber
  uses Atc and total exit flow. An active duct adds `throat_port_exit`
  at Ap1. An added expansion uses its mouth area Ap2. Volume or area zero
  disables the chamber and duct. Duct length or area zero selects the
  chamber exit. The exit and horn throat share pressure at the junction.
- The OD3 front station pair starts at S4. The rear pair starts at S2.
  Its physical states use the original early driver flow and the signed
  mouth continuation. Compound CH2 uses S4 as the middle rear chart
  location for unstepped rear geometry. The physical minimum-area station
  remains available.
- The special CH1 front chart uses the side-port inlet/outlet arrays with
  the Port Inlet and Port Outlet captions. Its rear chart uses those arrays
  with Horn 2 Throat and Horn 2 Mouth captions. Physical front throat/mouth
  and rear port inlet/outlet remain accessible. The original divides both
  side velocities by the outlet area even for a taper. The physical inlet
  velocity uses the inlet area.
- A selected passive radiator uses its total piston area to calculate peak
  velocity. Dividing that velocity by angular frequency and multiplying by
  1000 gives the peak displacement in mm. Combined radiation has no native
  local station chart. The diaphragm pressure and motion charts remain
  available independently of the chosen acoustic outlet.

The menu selectors and captions are at `0x8d2bf0`, including Throat Chamber
Exit and Throat Port Exit. The chart-column selection is at `0xc68600`
with the mode at `0x1187cf4` and the special-offset flag at `0x11871b4`.
The TH exit arithmetic uses `0x10e4180`, the ordinary and compound
propagations use `0x10b3460`, the OD3 station and diaphragm calculations
use `0x1167630`, and the special-offset arrays are populated by
`0x1135b80`. In the native pressure stores, cgs pressure is scaled by
sqrt(2)/10 for peak pascals.

## Verification

Run `python analysis/recovery/output-stations/build_native.py`, then
`python -m unittest discover -s tests -p test_output_stations.py`.
The builder uses the existing topology and special-offset source
preparation and private executable mappings. It exercises 23 original
numeric continuations. The Windows menu labels are from static evidence.

| Operation | Original capture |
| --- | --- |
| 401 | TH/TH1 throat and mouth peak pressure/velocity, diaphragm front/rear/net peak pressure, velocity and acceleration after the original mechanical solve |
| 402 | OD3 four local stations at return PC `0x116cb55` |
| 403 | TH/TH1 expansion enabled by the original six-field guard, then the same station capture as 401 |
| 404 | CH2 rear throat, S4 and mouth plus the three diaphragm peak pressures at return PC `0x10e1367` |
| 405 | OD/OD1/OD2 chamber exit or throat, mouth and solved diaphragm flow at return PC `0x10e1367`; original None rear-load caption corresponds to exposed `RearAirLoad()` |
| 347–348 under native/special | Coupled CH1 side-port velocity and pressure plus diaphragm chart values at return PC `0x113ea07` |
| 340 under native/special | Special-offset passive displacement and its source peak velocity at return PC `0x113e6a4` |
