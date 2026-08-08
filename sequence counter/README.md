# Sequence Counter Using Verilog HDL

## About

This project implements a **4-bit Sequence Counter** using Verilog HDL.

Unlike a normal binary counter, this counter follows a predefined sequence of states.

## Sequence

```text
0000 → 0011 → 0110 → 1001 → 0000
```

The sequence repeats continuously with every positive edge of the clock.

## Inputs

* `clk` – Clock signal
* `reset` – Active-high reset

## Output

* `q[3:0]` – 4-bit sequence output

## Working

The counter uses a `case` statement to select the next state.

```text
Current State → Next State

0000 → 0011
0011 → 0110
0110 → 1001
1001 → 0000
```

If an undefined state occurs, the counter automatically returns to `0000`.

## Project Structure

```text
Sequence-Counter/
│
├── sequence_counter.v
├── sequence_counter_tb.v
└── README.md
```

## Simulation Output

```text
Time=0  | Reset=1 | Q=0000
Time=10 | Reset=0 | Q=0011
Time=20 | Reset=0 | Q=0110
Time=30 | Reset=0 | Q=1001
Time=40 | Reset=0 | Q=0000
Time=50 | Reset=0 | Q=0011
Time=60 | Reset=1 | Q=0000
```

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* ModelSim
* Vivado

## Applications

Sequence counters can be used in:

* Digital control systems
* Sequence generators
* Timing circuits
* FSM-based designs
* FPGA projects

## Learning Outcome

This project demonstrates:

* Sequential logic design
* State transitions
* `case` statement usage
* Clock and reset handling
* Verilog RTL coding
* Testbench verification

