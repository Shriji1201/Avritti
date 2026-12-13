`timescale 1ps/1ps
module comparator_16bit (
input wire [15:0] a,
input wire [15:0] b,
output wire
gt
// 1 when a > b (a tie gives 0)
);
assign gt = (a > b);
endmodule
