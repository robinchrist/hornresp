# KB924053 OLEAUT32 candidate runtime evidence

Source: `/home/robin/Downloads/VB6-KB924053-x86-DEU.exe`,976648 bytes.
SHA-256: `a370f98c5c508a4c0f95ad1b881c41f6bbf6022b46ba1abbc20769052babaab7`.
The original installer was read only and its hash was rechecked after extraction.
Only `7z` extraction and static PE/resource/export/disassembly inspection were used.
No installer, DLL, Wine or original rounding code was executed; no fixture or
runtime was replaced. Publisher digital signature/authenticity was not verified.

`members/VB6OLE~1.INF` explicitly maps these aliases to `oleaut32.dll` in
OS-specific VB6 redistribution directories:

| Member | Destination OS | File version | VarRound RVA | VarR8Round RVA |
| --- | --- | --- | --- | --- |
| oa2k.dll | Windows2000 | 2.40.4531.0 | 0x812f7 | 0x81553 |
| oant4.dll | NT4 | 2.40.4519.0 | 0x80757 | 0x809b3 |
| oant4ts.dll | NT4 Terminal Server | 2.40.4519.0 | 0x80757 | 0x809b3 |
| oas03rtm.dll | Server2003 RTM | 5.2.3790.569 | 0x67990 | 0x6793e |
| oas03sp1.dll | Server2003 SP1 | 5.2.3790.2759 | 0x79d34 | 0x79cd1 |
| oaxpsp2.dll | XP SP2 | 5.1.2600.2958 | 0x79ca5 | 0x79c42 |

All six payloads are PE32 Intel i386 and identify the export DLL name as
OLEAUT32.dll. They contain nonforwarded VarRound ordinal175, VarR8Round317,
VarCyRound310 and VarDecRound203. Static direct-call decoding confirms each
VarRound calls its contained VarR8Round implementation. These are candidate
original implementations for the previously missing OLEAUT32 dependency;
this does not establish which OS-specific version Hornresp used at runtime.

`manifest.json` binds the original package hash, exact selected member metadata,
member SHA-256 and every preserved inspection artifact. `inspection-manifest.json`
and `archive-listing.txt` retain initial raw inspection metadata, including all11
CAB members and original temporary extraction paths. Only the six OLEAUT32
payloads and INF are preserved here; installer support DLLs/EULA remain described
by their hashes in the raw inspection manifest. `SUMMARY.md` is the initial
inspection summary and includes those support-file details.

`disassembly/*-round.asm` records static Capstone linear spans from each named
rounding export to the next export, with original image addresses. Trailing jump
tables can decode as instructions; these files are not decompilations, execution
receipts or proof of decimal rounding semantics. Further applicability/dependency
review must precede any proposed native rounding fixture integration.
