"""Execute the original frmTransfer labelled reader in a private PE mapping."""
from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / "runtime-formatting"

with TemporaryDirectory(prefix="hornresp-record-exchange-") as directory:
    work = Path(directory)
    source = (BASE / "native_oracle.c").read_text()
    source = source.replace("void run(void) {",
                            (HERE / "import_fixture.inc").read_text() + "\nvoid run(void) {")
    start = source.index("    if ((request->operation!=2")
    end = source.index("    u16 control", start)
    source = source[:start] + '    if (locale_id!=0x409 && locale_id!=0x407) finish(94);\n' + source[end:]
    source = source.replace("    if(request->operation>=10) full_conversion(request);", "    import_exchange(request);")
    (work / "native_oracle.c").write_text(source)
    host = (BASE / "native_host.c").read_text()
    host = host.replace("    enter_compat();",
                        "    if(fread((void *)0x30010400,1,8192,stdin)!=8192) return 96;\n    enter_compat();")
    host = host.replace("if(fwrite((void *)0x30010080,1,80,stdout)!=80) return 98;",
                        "size_t length=*(unsigned *)0x30014400;\n"
                        "    if(length>8192 || fwrite((void *)0x30014404,1,length,stdout)!=length) return 98;")
    (work / "native_host.c").write_text(host)
    builder = BASE / "build.py"
    script = builder.read_text().replace("HERE = Path(__file__).resolve().parent", f"HERE = Path({directory!r})")
    exec(compile(script, str(builder), "exec"), {"__file__": str(builder)})
    native = HERE / "native"
    native.mkdir(exist_ok=True)
    for name in ("oracle", "helpers.bin", "horn-image.bin", "vb-image.bin", "oa2k.image.bin"):
        copy2(work / "native" / name, native / name)
print(native / "oracle")
