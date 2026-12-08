# Minimal Embedded System

A minimal embedded system implemented in Verilog HDL, integrating a custom 8-bit CPU, a program ROM, and a data RAM.

The CPU uses a finite state machine (FSM) to fetch, decode, and execute instructions, coordinating arithmetic and logical operations with memory accesses.

## Architecture

The system is composed of three main modules:

| Module | Description |
|---|---|
| `cpu.v` | CPU controller, instruction decoding, datapath, and FSM |
| `rom.v` | Combinational program memory |
| `ram.v` | Data memory with read and write operations |
| `sistema.v` | Top-level integration of the CPU, ROM, and RAM |

The CPU uses two internal 8-bit registers (`A` and `B`), a 12-bit program counter, and a five-state one-hot FSM.

### Instruction set

The implemented instruction set contains seven operations:

| Instruction | Operation |
|---|---|
| `LOAD` | Load a value from RAM into register A or B |
| `STORE` | Store register A or B into RAM |
| `ADD` | Add A and B, storing the result in B |
| `SUB` | Subtract B from A, storing the result in B |
| `AND` | Bitwise AND of A and B |
| `OR` | Bitwise OR of A and B |
| `EQUAL` | Compare A and B and update the equality flag |

### Control unit

The CPU controller is implemented as a five-state FSM using one-hot encoding:

- `LEER_ROM`: fetch and decode the current instruction.
- `EJECUTAR`: execute the instruction or initiate a memory operation.
- `LEER_RAM`: capture data returned by RAM.
- `ESCRIBIR_RAM`: provide the required write cycle.
- `FIN`: terminal state reached after executing `EQUAL`.

The sequential logic updates the state and datapath registers, while combinational logic determines the next state.

### Memory subsystem

- **ROM:** 4096 words, each 13 bits wide, containing the opcode, register selection, and operand address.
- **RAM:** 26 words, each 8 bits wide.
- Both memories use combinational access in the current implementation.

## Verification

The design includes a Verilog testbench and a stimulus module.

The verification plan contains 11 tests covering:

- The example program from the assignment specification.
- All seven supported instructions.
- Arithmetic and logical operations.
- Memory load and store operations.
- Reset behavior across the FSM states.

The report documents all 11 tests as passing in RTL simulation. Waveforms are generated in VCD format and inspected with GTKWave.

## Synthesis

The design includes a Yosys synthesis script (`cpu.ys`) targeting the provided CMOS standard-cell library (`cmos_cells.lib`).

The synthesis report identifies two important limitations in the current implementation:

- The ROM is optimized away because its contents are initialized by the testbench rather than by synthesizable design logic.
- The RAM implementation infers 216 latches due to its combinational write process.

The CPU itself maps to 51 D flip-flops and no inferred latches. These results highlight the difference between functional RTL simulation and a fully synthesizable memory implementation.

## Running the project

### Requirements

- Icarus Verilog
- Yosys
- GTKWave
- GNU Make

Run the complete flow from the repository root:

```bash
make tarea
```

This target performs:

1. Yosys synthesis using `cpu.ys`.
2. Verilog compilation with Icarus Verilog.
3. RTL simulation.
4. VCD waveform generation.
5. Waveform inspection with GTKWave.

The simulation output is written to `resultados.vcd`.

## Repository structure

```text
.
├── cpu.v
├── rom.v
├── ram.v
├── sistema.v
├── probador.v
├── testbench.v
├── cpu.ys
├── cmos_cells.lib
├── cmos_cells.v
├── makefile
├── docs/
│   └── embedded-system-report.pdf
└── README.md
```

## Tools

- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- CMOS standard-cell library

## Documentation

The design report includes the architectural diagrams, FSM design, verification plan, simulation waveforms, synthesis results, and implementation limitations.

See [`docs/embedded-system-report.pdf`](docs/embedded-system-report.pdf).

---

Academic project developed as part of **IE-0523 – Digital Circuits**, University of Costa Rica, 2026.