`timescale 1ns/1ps

//------------------------------
// D Flip-Flop with async reset
//------------------------------
module DFF (
    output reg q,
    input      d,
    input      clk,
    input      reset
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

//------------------------------
// T Flip-Flop
//------------------------------
module TFF (
    output q,
    input  clk,
    input  reset
);
    wire d;
    assign d = ~q;
    DFF dff0 (.q(q), .d(d), .clk(clk), .reset(reset));
endmodule

//------------------------------
// 4-bit Ripple Counter
//------------------------------
module ripple_carry_counter (
    output [3:0] q,
    input        clk,
    input        reset
);
    TFF tff0 (.q(q[0]), .clk(clk),   .reset(reset));
    TFF tff1 (.q(q[1]), .clk(q[0]),  .reset(reset));
    TFF tff2 (.q(q[2]), .clk(q[1]),  .reset(reset));
    TFF tff3 (.q(q[3]), .clk(q[2]),  .reset(reset));
endmodule

//------------------------------
// TESTBENCH (REQUIRED for JDoodle)
//------------------------------
module tb;
    reg clk;
    reg reset;
    wire [3:0] q;

    ripple_carry_counter uut (
        .q(q),
        .clk(clk),
        .reset(reset)
    );

    // clock: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $display("Time   Reset   Q");
        $monitor("%4t     %b     %b", $time, reset, q);

        reset = 1;
        #15;
        reset = 0;

        #200;
        $finish;
    end
endmodule
