# DAT geometry captions

The application saves the calculated values displayed beside the geometry
controls. DAT recall and the labelled text writer use those same numeric
positions. A DAT transfer can preserve the saved cutoff, circumference
ratio and tangent angles without recalculating the horn.

| First flare | Row 3 | Row 7 | Row 11 | Row 15 |
| --- | --- | --- | --- | --- |
| Bes | Fta | F12 | m | AT |
| Hyp | Cir | F12 | T | AT |
| Lec | Fta | F12 | T | AT |
| Obl | Cir | F12 | AT | F34 |
| Rad | Fta | F12 | R | AT |
| Sph | Fta | F12 | T | AT |
| Tra | Fta | F12 | AT | F34 |

Fta is the mouth tangent angle and AT is the throat tangent angle. A
standard horn uses Fta for a terminal conical or parabolic section and Cir
for an exponential section. A single Exp or Par first section places AT
in row 11. The CH, CH1 and SH systems keep their fourth physical section
for the side branch, so their main horn caption follows an earlier section.
The closed-mouth flag replaces row 3 with Clo at zero. Packed leakage
values and enclosure fields are decoded with the system controls.

The DAT recall routine at `0x8b2f40` uses the first three characters of
Ang and restores the unit suffix. The formatter and caption setters at
`0x909df0`, `0x9242f0`, `0x929b60`, `0x92ff90`, `0x936ec0`,
`0x93d770`, `0x944b00`, and `0x972b10` supply the profile-specific
rows. File Export uses `0xfd6080`.

Current DAT field 109 is the stored ME amplifier polarity code. The native
save routines `0x9040b0`, `0x987360` and `0x988260` write that byte.
Recall `0x8b2f40` copies it to the corresponding ME1 or ME2 driver state.
The labelled exchange uses row 113. Ordinary export establishes the
default polarity of one. The tested activated-driver Input Parameters
export presented the Nd view and emitted that default. ME1/ME2 transfer
follows the saved selector and polarity byte from the dedicated handlers.

`native-profile-exports.tsv` pairs the profile rows written by Add with
the matching File Export rows from 17 original 60.60 runs in isolated
Wine. The focused test also exercises the paired original Input Wizard
examples and the physical ME polarity mapping.

`python -m unittest discover -s tests -p test_record_profile_controls.py`
