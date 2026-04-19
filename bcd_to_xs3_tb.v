module bcd_to_xs3_tb ();

    reg [3:0] bcd;
    wire [3:0] xs3;

    bcd_to_xs3 bcdtoxs3 (.bcd(bcd), .xs3(xs3));

    initial begin
        $dumpfile("bcd_to_xs3.vcd");
        $dumpvars(0, bcd_to_xs3_tb);

        bcd[3] = 0; bcd[2] = 0; bcd[1] = 0; bcd[0] = 0; #2;
        bcd[3] = 0; bcd[2] = 0; bcd[1] = 0; bcd[0] = 1; #2;
        bcd[3] = 0; bcd[2] = 0; bcd[1] = 1; bcd[0] = 0; #2;
        bcd[3] = 0; bcd[2] = 0; bcd[1] = 1; bcd[0] = 1; #2;
        bcd[3] = 0; bcd[2] = 1; bcd[1] = 0; bcd[0] = 0; #2;
        bcd[3] = 0; bcd[2] = 1; bcd[1] = 0; bcd[0] = 1; #2;
        bcd[3] = 0; bcd[2] = 1; bcd[1] = 1; bcd[0] = 0; #2;
        bcd[3] = 0; bcd[2] = 1; bcd[1] = 1; bcd[0] = 1; #2;
        bcd[3] = 1; bcd[2] = 0; bcd[1] = 0; bcd[0] = 0; #2;
        bcd[3] = 1; bcd[2] = 0; bcd[1] = 0; bcd[0] = 1; #2;
        $finish;
    end

endmodule
