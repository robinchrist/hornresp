# Direct-radiator distributed Lined selection — 2026-11-13

The existing `hornresp_chambers` equations already implement this branch. No
new public mathematical helper is needed. Root added `slow_transition=False`
to `RearChamber.impedance` and automatically passes `slow_transition=is_direct`
from the calculator, removing the explicit direct+lined rejection.

Native zero-S1/S2 direct-radiator setup sets word118728a at0x909df0. The original
main solver0x10d8070 Lined distributed branch consumes that flag:

`f0 = c/(20*lining_thickness_cm)`

`blend = clamp((frequency-f0)/(f0*(3 if118728a else1)),0,1)`

Direct/infinite radiators therefore reach the pure high-frequency piston at
**4*f0**, whereas normal finite horns reach it at2*f0. The rear blend always
calls piston(Sd,space2), independently of the entered front radiation space.
Geometry/resistance preparation and distributed cylinder reactance otherwise
use the already recovered `lined_chamber_parameters` and
`distributed_lined_chamber_load`. Front radiation remains the selected-space
piston(Sd). Open baffles still reject all rear chambers; this binding applies
to the ordinary infinite-baffle direct-radiator selection with a sealed lined
rear chamber. Port, PR, leakage and rear/combined emission remain excluded by
the existing mutually exclusive sealed-Lined selector. Native rear input power
includes lining absorption; it is not emitted rear radiation.

## Evidence and exact integration test contract

`tests/test_direct_radiator_lining.py::native_prefix(frequency_hz,
volume_litres,depth_cm,thickness_cm,Sd_cm2,front_space,
prepared_Rlining,prepared_normalization)` returns10d, beginning
`frontRe,frontIm,rearRe,rearIm` in native g/(cm⁴*s).

Prepare the two supplied values using existing **original** driver fixture:

```
setup = native_driver(132, (volume,depth,thickness,Sd,Fr)+(0,)*7)
loads = native_prefix(frequency,volume,depth,thickness,Sd,space,*setup[:2])
```

The new private operation311 executes original0x10c0d20 then0x10d8070 through
0x10de729, with numeric controls prepared as direct L12, word118728a=-1 and
Lined rear caption. The original front selection, rear caption dispatch,
transition flag test, acoustic arithmetic and both loads execute. Only earlier
lined-geometry setup is composed from its separate actual original-x86 routine;
no load or blend is substituted. Existing numeric Variant/COM/array stubs and
SEH suppression retain the same bounded fixture limitations.

Focused gate: **2 tests /23 original-x86 calls**, zero failures/errors/skips:
3original geometry setup calls,18original direct/main prefixes and2original
main-driver output calls. Geometry cases are40L/47cm/t2/Sd500/Fr10000 and
30L/35cm/t5/Sd120/Fr0. The native blend is checked below/at f0, inside transition,
at4*f0 and above, including entered frontspace4. At2*f0 tests explicitly show
that the slow result differs from the ordinary finite-horn fast blend. Driver
composition checks1290 and2580Hz with the actual prefix's two injected loads.
No tolerance widening; bounds3e-11relative/2e-14absolute.

Reproduce:

```
python analysis/recovery/direct-radiator-lining/build_native.py
python analysis/recovery/direct-radiator-lining/validate.py
```

`validation.json` retains raw packets, source/artifact hashes and all23calls.
`source-evidence.json` preserves caller excerpts and saved-source hashes.
Existing direct-radiator module, test and frozen receipt remain untouched.
No original EXE/DB writes, sealed DB access, Windows startup, arbitrary UI input,
record exports, independent angular work, deletion or commit occurred.
