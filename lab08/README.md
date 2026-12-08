# Lab 8 - Design and Verification

Writing RTL from a specification, and checking it against that specification with testbenches and random stimuli.

**Handout:** [`materials/labs/lab08-design-and-verification.pdf`](../materials/labs/lab08-design-and-verification.pdf)  
**Didactic computer:** [`materials/labs/lab09-didactic-computer-architecture.pdf`](../materials/labs/lab09-didactic-computer-architecture.pdf) (registers CP, AM, RI and IND in section 1.2)

## Exercises

| # | Exercise | Description | Files |
|---|----------|-------------|-------|
| 1 | [CD register](ex1-cd-register/) | Parameterized register of the didactic computer, with a synchronous reset, write enable, and an output enable for the bus | `register.v`, `register_test.v` |
| 2 | [CD register bank](ex2-cd-regs-bank/) | Bank of the 8 general registers of the didactic computer (RA ... BB), with a read port gated by `oe` and an asynchronous display port | `registers.v`, `registers_test.v` |
| 3 | [CD fetch](ex3-cd-fetch/) | Fetch stage of the control unit: an FSM that moves CP into AM, reads the memory and loads the word into RI | `uc.v` |
| 4 | [CD fetch and decode](ex4-cd-fetch-decode/) | Fetch, then decode the `opc`, `d`, `mod`, `rg`, `rm` fields from an instruction register with shuffled bits | `control_unit.v` |

## Key concepts

- **RTL vs. testbench:** the RTL is the synthesizable description of the circuit (registers and the logic between them); the testbench only drives it and is never synthesized.
- **Synthesizable code:** `initial` blocks are not synthesizable; `wire` is a connection and `reg` is a variable that holds a value, not necessarily a hardware register.
- **Latches:** an `always @(*)` block that doesn't assign a signal on every path infers a latch, which is hard to verify and best avoided.
- **Sequential logic:** `always @(posedge clk ...)` blocks describe flip-flops, the main storage elements of a circuit.
- **Verification:** tests apply random stimuli (`$urandom`), coverage measures which input values were exercised, and assertions check properties on every clock edge.
