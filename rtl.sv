module circuit(input logic clk, reset, input logic [3:0] request,
 output logic [3:0] grant, output logic [1:0] next_start);
 function automatic [3:0] select_request(input [3:0] mask,input [1:0] start);
  integer i;
  reg [1:0] index;
  begin
   select_request=0;
   for(i=3;i>=0;i=i-1) begin
    index=start+i;
    if(mask[index]) select_request=4'b1 << index;
   end
  end
 endfunction
 wire [3:0] choice=select_request(request,next_start);
 always @(posedge clk) begin
  if(reset) begin grant<=0;next_start<=0;end
  else begin
   grant<=choice;
   case(choice)
    4'b0001: next_start<=1;
    4'b0010: next_start<=2;
    4'b0100: next_start<=3;
    4'b1000: next_start<=0;
    default: next_start<=next_start;
   endcase
  end
 end
endmodule
