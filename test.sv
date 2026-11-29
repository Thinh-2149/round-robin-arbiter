`timescale 1ns/1ps
module test;
 logic clk=0,reset; logic [3:0] request; wire [3:0] grant; wire [1:0] next_start;
 circuit dut(.*);
 logic [10:0] cases [0:83];
 logic [5:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<84;i=i+1) begin
   {reset,request,expected}=cases[i];
   #5; clk=1; #5;
   if ({grant,next_start} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{grant,next_start});
   $fdisplay(trace,"%0d\t%h\t%h",i,{reset,request},{grant,next_start});
   clk=0;
  end
  $fclose(trace); $display("PASS: 84 vectors"); $finish;
 end
endmodule
