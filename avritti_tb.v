`timescale 1ps/1ps
module avritti_tb;
// ---------- clock and reset ----------
reg clk = 1'b0;
reg rst = 1'b1;
always #5000 clk = ~clk;
// 10 ns period
// ---------- wires ----------
wire [15:0] ro_out;
wire [3:0] sel_A, sel_B;
wire
mux_A_out, mux_B_out;
wire [15:0] counter_A, counter_B;
wire
count_en, counter_clear, write_en, done;
wire
compare_result;wire [5:0] bit_index;
wire [63:0] fingerprint;
// ---------- 16 ring oscillators with process variation ----------
// delay per inverter = 100 ps + ((i*SEED)%16)*2 ps, different for each RO.
// change SEED (use ODD numbers: 1,3,5,7,9...) to emulate a different chip.
parameter SEED = 7;
genvar i;
generate
for (i = 0; i < 16; i = i + 1) begin : ro_gen
ro5 #(.DELAY(100 + ((i * SEED) % 16) * 2)) u_ro (
.enable(count_en),
.out(ro_out[i])
);
end
endgenerate
// ---------- datapath ----------
mux_16to1 mux_A (.in(ro_out), .sel(sel_A), .y(mux_A_out));
mux_16to1 mux_B (.in(ro_out), .sel(sel_B), .y(mux_B_out));
counter16 cnt_A (.clk(mux_A_out), .clear(counter_clear), .en(count_en), .count(counter_A));
counter16 cnt_B (.clk(mux_B_out), .clear(counter_clear), .en(count_en), .count(counter_B));
comparator_16bit cmp (.a(counter_A), .b(counter_B), .gt(compare_result));
// ---------- controller ----------
fsm #(.WINDOW(50)) ctrl (
.clk(clk), .rst(rst),
.compare_result(compare_result),
.sel_A(sel_A), .sel_B(sel_B),
.count_en(count_en), .counter_clear(counter_clear),
.write_en(write_en),
.bit_index(bit_index), .fingerprint(fingerprint),
.done(done)
);
// ---------- run ----------
initial begin
#20000 rst = 1'b0;
wait (done);
// release reset#20000;
$display("FINGERPRINT = %h", fingerprint);
$finish;
end
// print every measured pair
always @(posedge clk)
if (write_en)
$display("bit %2d pair (%2d,%2d) A=%0d B=%0d -> %b",
bit_index, sel_A, sel_B, counter_A, counter_B, compare_result);
// ---------- waveform ----------
initial begin
$dumpfile("avritti.vcd");
$dumpvars(0, avritti_tb);
end
endmodule
