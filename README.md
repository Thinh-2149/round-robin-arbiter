# 4-Client Round-Robin Arbiter in SystemVerilog

[Open the interactive lab](https://thinh-2149.github.io/systemverilog-round-robin-arbiter/)

request and grant use one bit per client. Each edge registers one grant, and the next search starts just after that client. An idle edge leaves the search pointer unchanged.

## Block diagram

```mermaid
flowchart LR
  A["Request mask"] --> B["Rotating priority scan"]
  B --> C["Grant register"]
  C --> D["One-hot grant"]
  C --> E["Next-start register"]
  E --> B
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `clk` | In | 1 | Registers one grant on each rising edge. |
| `reset` | In | 1 | Synchronous active-high reset. Clears the grant and starts the scan at client 0. |
| `request` | In | 4 | Bit i is the request from client i. |
| `grant` | Out | 4 | One-hot registered grant. All bits are zero on an idle edge. |
| `next_start` | Out | 2 | Client index where the next scan starts. Holds on an idle edge. |

## Try the lab

1. Reset, request all clients, then press **Clock grant** four times. Grants rotate from client 0 through client 3.
2. Choose **Only clients 0 and 2** and clock several times. Grants alternate between the two requesters.
3. Use **Reset switchboard**. The displayed grant clears before the next clock edge.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 84 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/systemverilog-round-robin-arbiter/actions/runs/46259000166).
