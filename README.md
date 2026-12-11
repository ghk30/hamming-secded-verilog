# hamming-secded-verilog

Hamming(7,4) SECDED error-correction codec in Verilog: corrects single-bit errors and
detects double-bit errors, verified exhaustively against a Python reference model and
synthesised with Yosys.

Work in progress. The full write-up (how it works, bit convention, test results, gate
count) will be added in milestone M6.

## Run a testbench

```bash
./run.sh tb_hamming74_enc
```

Needs Icarus Verilog (`brew install icarus-verilog`). Waveforms go to `build/`.

## Layout

| Folder   | Contents                                   |
|----------|--------------------------------------------|
| `rtl/`   | Design modules                             |
| `tb/`    | Self-checking testbenches                  |
| `model/` | Python reference model and test vectors    |
| `syn/`   | Yosys synthesis script and report          |
| `docs/`  | Block diagram, waveforms, tables           |
