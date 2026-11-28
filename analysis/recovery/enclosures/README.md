# Distributed enclosure acoustic recovery — 2026-11-13

`hornresp_enclosures.py` exposes the eleven actual frmBandPass frequency-solver
paths and their external radiator flows. The original dispatcher is 0x584440.
The menu at 0xa290d0 and presets at 0x74e050 are inventory evidence; they do not
alone establish a new solver. The class method table is frmBandPass, object4,
in `analysis/initial/evidence/vb6-objects.json`. Its method slot is
1784 + 4*method_index, independently consistent with all dispatcher signatures.

| Mode | Object mode | Slot | Native solver | Acoustic composition |
| --- | ---: | ---: | --- | --- |
| BP4 | 40 | 2632 | 0x585ec0 | Split vented chamber1, split closed chamber2 |
| BP6S | 61 | 2636 | 0x588ae0 | Coupled split chambers, port2 between driver entries |
| BP6P | 62 | 2640 | 0x58bc80 | Independent split vented chambers |
| BP8S | 81 | 2648 | 0x594ab0 | Coupled chambers1/2, outer radiating chamber3 |
| BP8P | 82 | 2652 | 0x597ea0 | Two source paths share radiating chamber3 |
| BPA | 91 | 2644 | 0x58fe70 | Coupled chambers via port3, two radiating ports |
| BPB | 92 | 2692 | 0x5b6530 | Chamber1→port1→chamber3→port3, closed chamber2 |
| BPC | 93 | 2696 | 0x5b9380 | BPB with chamber2 vented through port2 |
| DBR | 100 | 2700 | 0x5bd590 | Chamber1→port1→chamber2→port2 and direct driver |
| ABC | 110 | 2656 | 0x59c1c0 | Direct driver, port1 and port2 via coupled chambers |
| APR | 120 | 2660 | 0x5a1730 | Direct driver, chamber1, augmented PR, lumped chamber2 |

BP6S/BP6P with zero second-port area dispatch to BP4 in original0x584440;
`effective_mode` preserves that behavior. BP4/BP6 driver_position splits the
entered chamber depth into the original near1456 and far1484 arrays. The
remaining paths consume full chamber depths. Cylinder geometry is distributed;
APR's second chamber is explicitly lumped by the original solver.

The top-level original application dispatcher0x116e580 instead selects OD3,
special offset source0x1135b80, TH, PH or the normal acoustic path. Named
bandpass record presets also bind volume/depth/port labels to ordinary segment
slots. This work qualifies frmBandPass's numerical system-model paths. It does
not claim whole-application record loading, label conversion or UI parity.

## Numerical and calculator contracts

`EnclosureChamber(volume_litres,depth_cm,driver_position=.5,leakage_resistance=0)`
and `EnclosurePort(area_cm2,length_cm,added_length_cm=0)` hold parsed geometry.
The default position is a public API choice, not a recovered UI default.
Added length is already prepared; no piston correction is added twice.

`enclosure_load(f,mode,chambers,ports,driver_area_cm2=...,...)` returns original
first/second face impedances in cgs. Their sum reflects into driver mechanics
once. DBR stores the chamber path first and direct piston second. ABC/APR store
the direct piston first. Negative individual face resistance in coupled modes
is retained; it is not an individual emitted power or a reason to clamp.

`passive_radiator` reuses the public `PassiveRadiator` object. A one-based
`passive_port_index` replaces a supported port by the original diaphragm load
and bypasses its tube. BPB/BPC/DBR also accept their internal port1, carrying
series mechanical impedance without a separate air-radiation load. The native
output path removes leakage using upstream pressure before the internal PR's
mechanical pressure drop; that ordering is preserved. Only one diaphragm substitution is selectable at once.
APR additionally takes the aggregate `augmented_area_cm2`; its mechanical load
is divided by the square of the difference between effective piston areas.
Equal areas use the original complex1e99 closed termination and zero PR flow.

`radiators` contains actual external sources. Each carries area, a complex
mouth-flow/driver-flow ratio, air-radiation impedance and a total local pressure
ratio. With SI RMS driver flow Q, mouth flow is Q*ratio, local pressure in Pa is
Q*pressure_per_driver_volume_velocity*1e5, and emitted watts are
Re(radiation_impedance)*abs(Q*ratio)**2*1e5. Ordinary PR local pressure includes
mechanical loading; its air resistance alone sets emitted power. APR's pressure
plane is explicitly the augmented chamber face; it is not a claimed free-air
pressure across the whole augmented mechanism.

The radiator's side records native output phase orientation, independently of
face-load storage. Front sources use +Q and rear sources use -Q in the existing
combined radiation helper. BP4/BP6S radiate port1 only; BP8S/BP8P/BPB radiate
port3 only. BP6P/BPA radiate frontport1/rearport2. BPC radiates frontport2/rearport3
in original phase-selection order. DBR radiates frontdriver/rearport2; APR
frontdriver/rearPR. ABC tuple order is driver(front),port1(rear),port2(rear).
The BP8P original mouth-flow sign is preserved even though its power ignores it.

Original two-source SPL code uses piston radiation resistance and mouth-flow
phase with sinc(k*spacing) correlation. Space factor normalization is the same
rho*c/(pi*space) power normalization as the recovered ordinary radiation helper.
Spacing is a caller-supplied parsed value; its UI defaults are not inferred.
ABC selectors are driver(object508=3), port1(1), port2(2), or all combined(4).
It has no separate coherent rear-pair-only selector. For nonzero ABC spacing,
object544 groups1/2/3 select driver/port1/port2 as the isolated source; the other
two sources supply a coherent **power-derived pressure magnitude**, but the
pair's phase comes from the **signed raw flow sum**, rather than the weighted
pressure sum. Native phases have a common +pi/2 shift. When the raw pair sum is
exactly zero, the native atan helper returns zero; in ordinary signed-flow phase
coordinates that is a -pi/2 pair phase. This edge matters when unequal radiation
resistances leave a nonzero weighted pair pressure. Zero spacing uses the full
weighted coherent three-source pressure sum.

## Preserved native leakage quirks

Positive leakage is enabled; nonpositive leakage is ignored. Native leakage
placement follows each actual solver rather than a universal chamber option.
BP4/BP6P shunt the vented half before parallel combination with its closed half.
BP6S uses chamber1 leakage only. BP8S/BP8P/BPB use outer chamber3 leakage only.
DBR uses chamber2 leakage. BPC and ABC propagate the source's in-place flow
mutation exactly; ABC direct-driver radiation uses its mutated early flow too.

BPA computes its acoustic Thevenin source with an unshunted second face, then
shunts that face and mutates the earlier shared flow before mouth propagation.
`radiation_face_impedances` gives the two pre-shunt loads for this early source
calculation. Its main mechanical loads remain the separately returned final
faces. Do not normalize its early mouth flows using the final shunted sum.

## Driver source and chart power

Form preparation 0x517250 stores `Mmd_kg` at +1124 and `Cms` at +1172.
All eleven frmBandPass solvers pass these in the opposite order to 0x1134990.
Their later impedance blocks repeat the same field order. The ordinary
mechanical reactance is therefore `ω*Cms − 1/(ω*Mmd_kg)` before the acoustic
load is reflected onto the diaphragm. `bandpass_driver_network` preserves
this order for both the real mechanically damped source and complex Cms.
This use of the fields is specific to frmBandPass.

Advanced semi-inductance (118862c) and complex compliance (118862e) are
independently selectable. The empirical simple Lossy Le flag (1187532)
uses `Le_H/Re` in the 0x517250 multiplier, where the main form 0xa1dac0
uses `Le_mH/Re`. The late simple Lossy Le chart substitutes unattenuated
Bl, simple Cms and simple coil in its electrical impedance display.
The outlet and electrical input power still use the earlier source model.

Native `1187d18` is the driver's displayed input power. The solver divides
`abs(Eg/(Ze+Rg))²*Re(Ze)` by effective Nd, then multiplies by the prepared
filter magnitude once. Form chart paths 0x4d87e0 and 0x5c1160 save it.
`PowerReport` exposes that value per driver and the aggregate across Nd.
Selected acoustic watts are computed from each outlet's air resistance and
actual outlet flow. Combined watts sum individual sources before interference
and spacing used by the combined SPL selector.

Supported counts are already absorbed into effective Sd, Mmd, Cms, Re, Bl,
Rms and Le. Form 0x517250 prepares those fields and their Nd divisor (11887b4).
The separate main-solver Ns/Np globals 1187970/1187714 are both reset to 1
in frmBandPass 0x526510. The 0x584440 dispatcher and its eleven solvers call
the voltage path 0x1134990 directly. They never consult main forced motion
11872a8, maximum-output 1188450, thermal 1187a34/1187a6c or the loaded
passive-network transform. The form's 0x52fe80 crossover prepares gain and
phase from its filter orders, frequencies and coefficients before the
voltage solve. Its filter response is distinct from a loaded passive circuit.
The public `EnclosureSelection` still rejects those main-only extra options.
The form does not write the main normalized throat impedance pair
118787c/1187bd0. The typed acoustic input load remains available separately.

## Native fixture and evidence boundary

Run `python analysis/recovery/enclosures/build_native.py`, then
`python analysis/recovery/enclosures/validate.py`. This owns an isolated copied
image; original EXE and sealed pass6 database are untouched. Only original
Windows exception bookkeeping is neutralized in selected method bodies.
The existing numeric VB helper fixture is reused by inclusion. A deliberately
explicit Thevenin force1 and mechanical load(.002+.003j) are injected at
0x1134990. Original0x584440 and all selected acoustic equations, branch choices,
leak shunts and flow projections execute unchanged. Capture occurs before the
load's SI conversion; APR skips its earlier four mechanical conversion powers.
The extended packet sets mode bit 0x1000 and appends the prepared driver,
Eg/Rg, filter magnitude/phase, advanced parts, simple Lossy Le factor and
flag, and effective Nd. It restores the original 0x1134990 prologue in the
private image and executes the original source. BP4 runs through emitted
watts, SPL, electrical impedance and the native per-driver input power.
Other modes capture original mouth flows and air resistances before SI load
conversion. The cases include a coupled BPA with leakage and an ABC port2
selection using both advanced flags, along with BP4 at effective Nd=2.
The fixture starts from prepared numerical fields and does not execute
Windows form editing, the 0x517250 form preparation or record import.

`validation.json` records exact packet/output bytes and source/artifact
hashes. The earlier 99-call checkpoint remains in `validation-prefix-99.json`
and `.txt`. The existing injected source and radiation-tail cases retain
their tolerance.

`native_radiation.c` enters original ABC at0x59e9ba or BP6P at0x58e2ab after
preparing their documented stack locals, actual external flows, air-resistance
caches and normalization. It executes original selector, power, phase, sinc,
logarithm and floor arithmetic and stops after the final SPL's first phase
assignment. BP6P covers selectors1/2/4 and spacing0/31/200cm. ABC covers
selectors1/2/3/4, all three spacing groups, asymmetric flows/resistances, an
exactly zero raw pair-flow sum with nonzero weighted pressure, and all-zero
sources. These tests directly call the root-owned `_enclosure_response` to
qualify its arithmetic against the original tails. They do not claim an
end-to-end native driver-source sweep or pressure-plane capture.
