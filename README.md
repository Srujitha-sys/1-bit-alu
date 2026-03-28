# 1-bit ALU — Verilog Implementation

## Files
| File | Description |
|------|-------------|
| `alu_1bit.v` | Main ALU module |
| `alu_1bit_tb.v` | Testbench |
| `README.md` | This file |

## Module: `alu_1bit`

### Ports
| Port | Direction | Width | Description |
|------|-----------|-------|-------------|
| `a` | input | 1-bit | Operand A |
| `b` | input | 1-bit | Operand B |
| `cin` | input | 1-bit | Carry-in |
| `op` | input | 3-bit | Operation select |
| `result` | output | 1-bit | Computation result |
| `cout` | output | 1-bit | Carry-out |
| `zero` | output | 1-bit | Zero flag |

### Operation Table
| `op[2:0]` | Operation | Expression |
|-----------|-----------|------------|
| `000` | AND | `a & b` |
| `001` | OR | `a \| b` |
| `010` | ADD | `a + b + cin` |
| `011` | SUBTRACT | `a - b` (2's complement) |
| `100` | NOT A | `~a` |
| `101` | XOR | `a ^ b` |
| `110` | NAND | `~(a & b)` |
| `111` | NOR | `~(a \| b)` |

## Simulation (using Icarus Verilog)

```bash
# Compile
iverilog -o alu_sim alu_1bit.v alu_1bit_tb.v

# Run simulation
vvp alu_sim

# View waveform (requires GTKWave)
gtkwave alu_1bit_tb.vcd
```

## Simulation (using ModelSim)
```bash
vlib work
vlog alu_1bit.v alu_1bit_tb.v
vsim alu_1bit_tb
run -all
```
