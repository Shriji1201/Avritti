`timescale 1ps/1ps
// inverter with delay; starts at a known value so the ring never holds X
module not_gate #(parameter DELAY = 100, parameter INIT = 1'b0)(
input wire a,
output reg y
);
initial y = INIT;
always @(a) y <= #(DELAY) ~a;
endmodule
