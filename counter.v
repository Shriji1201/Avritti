`timescale 1ps/1ps
// clocked by the oscillator, not by the system clock
module counter16 (
input wire
clk, // oscillator signal
input wire
clear, // async clear
input wire
en,
// count enable
output reg [15:0] count
);
always @(posedge clk or posedge clear) begin
if (clear)
count <= 16'd0;
else if (en)
count <= count + 1; // when en = 0, count is held
end
endmodule
