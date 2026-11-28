"""Execute the original frmWavefront iteration with prepared numeric arrays."""
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'topologies'
source = BASE/'native_oracle.c'
code = source.read_text().replace('void run(void) {', (HERE/'fixture.c').read_text()+'\nvoid run(void) {', 1)
code = code.replace('    Variant inputs[12]', '    if (request.operation == 360) wave_fixture(&request);\n    Variant inputs[12]', 1)
builder = BASE/'build_native.py'
program = builder.read_text().replace('for start, end in [', 'for start, end in [(0x1010eb0, 0x1011a67),', 1)
program = program.replace("out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(HERE/"native")!r})')
with TemporaryDirectory(prefix='hornresp-wavefront-') as directory:
    generated = Path(directory)/'native_oracle.c'
    generated.write_text(code)
    program = program.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(generated)))
    exec(compile(program, str(builder), 'exec'), {'__file__': str(builder)})
