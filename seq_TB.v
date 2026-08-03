`timescale 1ns/1ps

module seq_tb;

reg clk;
reg i;
wire out;
seq dut (
    .i(i),
    .clk(clk),
    .out(out)
);
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    i = 0;
    #10 i = 1;   // S0 -> S1
    #10 i = 1;   // Stay in S1
    #10 i = 0;   // S1 -> S2
    #10 i = 1;   // S2 -> S0, out = 1
    #10 i = 0;   // Stay in S0
    #10 i = 1;   // S0 -> S1
    #10 i = 0;   // S1 -> S2
    #10 i = 0;   // S2 -> S0, out = 0

    #20 $finish;
end

// Monitor signals
initial begin
    $monitor("Time=%0t clk=%b i=%b state=%b out=%b",
              $time, clk, i, dut.state, out);
end

endmodule
