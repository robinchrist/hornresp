# KB924053 package inspection

Original package read only: /home/robin/Downloads/VB6-KB924053-x86-DEU.exe
SHA-256: a370f98c5c508a4c0f95ad1b881c41f6bbf6022b46ba1abbc20769052babaab7

Extracted using 7z only. No installer, DLL, Wine, or original code was executed.
INF member VB6OLE~1.INF explicitly maps the six oa*.dll members to destination oleaut32.dll in OS-specific VB6 redistributable directories.

| Member | OS directory | Version | Architecture | VarRound RVA | SHA-256 |
| --- | --- | --- | --- | --- | --- |
| ADVPACK.DLL | installer support | 5.50.4134.600 | Intel i386 | none | d819bd78998b6b81c379fb1514c3525da1deb0041879e3e5d974a87337a3b875 |
| W95INF16.DLL | installer support | not established | 16-bit x86 | none | 337d2fb5252fc532b7bf67476b5979d158ca2ac589e49c6810e2e1afebe296af |
| W95INF32.DLL | installer support | 4.71.16.0 | Intel i386 | none | c6407f5792a945bf0948de191e6c54c4fbd2abcc0af3994140fb4319f685dbbd |
| oa2k.dll | Win2000 | 2.40.4531.0 | Intel i386 | 0x812f7 | bcfca1877e73f270cd6e55522fc9fe7f146a2bc327e6d3a1909fd099ffe9f71f |
| oant4.dll | NT4 | 2.40.4519.0 | Intel i386 | 0x80757 | 6d6f7904e8b5e6177827069296b3ade6202c091f733b0597aa4e4362f40def79 |
| oant4ts.dll | NT4TS | 2.40.4519.0 | Intel i386 | 0x80757 | ea26c4a02d196f14a3c367882961ea588d7b28559bcd9fdc2eed1e1635ab3f15 |
| oas03rtm.dll | WinServer2003 | 5.2.3790.569 | Intel i386 | 0x67990 | 2fa8e09f00429047777dc80660190c763aee4f50db148b3e1e2feff82b6abf9b |
| oas03sp1.dll | WinServer2003SP1 | 5.2.3790.2759 | Intel i386 | 0x79d34 | 75c0d2a77fa8e3ed5cdd45dbea15a576153e570b750bc50f06a5017e6f2e4cfc |
| oaxpsp2.dll | WinXPSP2 | 5.1.2600.2958 | Intel i386 | 0x79ca5 | f9a28bb9fe335b1d4a0ff81c5fcb0dfa9a508b5337a138b7e96316f5b4b488e7 |

All six OLEAUT payloads identify their export DLL name as OLEAUT32.dll and contain actual, nonforwarded VarRound (ordinal175), VarR8Round (317), VarCyRound (310) and VarDecRound (203) implementations. Static direct-call decoding confirms each VarRound calls its contained VarR8Round implementation. This provides candidate original Microsoft implementations for the earlier missing-runtime boundary, but does not establish which OS-specific version was used by Hornresp at runtime.

Exact member sizes, PE timestamps, CAB member modification timestamps, DLL versions, export RVAs, source/member SHA-256 and linear byte/disassembly fingerprints are in inspection-manifest.json. archive-listing.txt is the unmodified 7z metadata listing. <alias>-round.asm is linear disassembly to the next export and may decode trailing tables as instructions; it is not a decompilation or execution result.

No fixture/runtime replacement, installation or version selection was performed. Original package SHA-256 was checked again after extraction and matches.
