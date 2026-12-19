# 16-bit ALU in VHDL

A 16-bit ALU (Arithmetic Logic Unit) written in VHDL using a structural design. It is made by chaining sixteen 1-bit ALU slices, which are built only from simple components (logic gates, a full adder and multiplexers). The projects are made for Intel Quartus Prime.

The repo has two Quartus projects:
- `ALU_1bit` - the 1-bit ALU slice
- `ALU_16bit` - the 16-bit ALU, made from 16 of the slices above

## 16-bit ALU

**Ports**

| Port | Direction | Description |
| --- | --- | --- |
| `a`, `b` (16 bits) | in | The two operands |
| `opcode` (3 bits) | in | Selects the operation |
| `finalresult` (16 bits) | out | The result |
| `overflow` | out | Overflow flag |

**Operations**

| `opcode` | Operation |
| --- | --- |
| `000` | AND |
| `001` | OR |
| `010` | ADD |
| `011` | SUB |
| `100` | NOR |
| `101` | NAND |
| `110` | XOR |
| `111` | Not used (the output is zero) |

**How it works**

- The control circuit (`control_circuit.vhd`) takes the `opcode` and sets the control signals of the slices: the operation (2 bits), `ainvert`, `binvert` and the first carry in.
- The 16 slices are created with a `for generate` loop. The carry out of each slice goes to the carry in of the next one. The first slice takes its carry in from the control circuit.
- The overflow is `carry15 xor carry14`.
- Subtraction is done as `a + (not b) + 1`: `binvert` and the carry in are set to 1. NOR and NAND are made by inverting both inputs and doing AND and OR.

![RTL of the 16-bit ALU](screenshots/16-bit/rtl.png)

## 1-bit ALU

`ALU_1bit/ALU_1bit.vhd` is the slice that is used 16 times in the 16-bit ALU.

| Port | Direction | Description |
| --- | --- | --- |
| `a`, `b` | in | The two input bits |
| `ainvert`, `binvert` | in | If `1`, the input is inverted before the operation |
| `alu_cin` | in | Carry in |
| `alu_op` (2 bits) | in | Selects the operation: `00` AND, `01` OR, `10` ADD, `11` XOR |
| `finalresult` | out | The result bit |
| `alu_cout` | out | Carry out |

The slice calculates AND, OR, the sum (full adder) and XOR of the two (possibly inverted) inputs, and a 4 to 1 multiplexer picks the result with `alu_op`.

![RTL of the 1-bit ALU](screenshots/1-bit/rtl.png)

## Project structure

```
ALU_1bit/          1-bit ALU Quartus project
ALU_16bit/         16-bit ALU Quartus project
screenshots/       RTL diagrams and simulation waveforms
```

Both projects have the same components:

| File | Description |
| --- | --- |
| `alu1bit_pkg.vhd` | Package with the 1-bit ALU and all the components |
| `ALU_1bit.vhd` | The 1-bit ALU |
| `and_gate.vhd`, `or_gate.vhd`, `xor_gate.vhd`, `inverter.vhd` | Basic gates |
| `fulladder.vhd` | Full adder |
| `mul2in1.vhd`, `mul4in1.vhd` | Multiplexers |
| `ALU_16bit.vhd`, `control_circuit.vhd` | The 16-bit ALU and its control circuit (only in `ALU_16bit`) |
| `*.qpf`, `*.qsf` | Quartus project and settings files |
| `*.vwf` | Simulation waveforms |

## Simulation results

The screenshots folder has the waveforms of every operation. Some examples:

| 16-bit ADD | 16-bit SUB |
| --- | --- |
| ![ADD](screenshots/16-bit/add.png) | ![SUB](screenshots/16-bit/sub.png) |

## How to run

1. Open `ALU_16bit/ALU_16bit.qpf` (or `ALU_1bit/ALU_1bit.qpf`) with Quartus Prime.
2. Compile the project.
3. Open one of the `.vwf` files and run the simulation.

Note: the `.vwf` waveform files are only supported by older versions of Quartus (they were removed from the newer ones).
