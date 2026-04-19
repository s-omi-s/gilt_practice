module bcd_to_xs3 (bcd, xs3);   // no need to include in modelsim

    input [3:0] bcd;
    output [3:0] xs3;
    wire w1, w2;

    or (w1, bcd[0], bcd[1]);
    and (w2, bcd[2], w1);
    or (xs3[3], bcd[3], w2);
    xor (xs3[2], bcd[2], w1);
    xnor (xs3[1], bcd[0], bcd[1]);
    not (xs3[0], bcd[0]);

endmodule


