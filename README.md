# 4-Client Round-Robin Arbiter in SystemVerilog

[Open the interactive lab](https://thinh-2149.github.io/systemverilog-round-robin-arbiter/)

request and grant use one bit per client. Each edge registers one grant, and the next search starts just after that client. An idle edge leaves the search pointer unchanged.

## Reproduce

Run from this project directory. Fixtures contain 84 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
```

The testbench produces trace.vcd and trace.tsv. Run the simulator first, then run `node build.cjs` and open `dist/index.html` to view the lab with its recorded RTL samples. Opening `lab.html` directly enables the browser model for local use.
