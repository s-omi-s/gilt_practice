module four_bit_full_adder_tb();
reg [3:0] a,b;
reg cin;
wire[3:0] sum;
wire cout;

four_bit_full_adder fa(a,b,cin,sum,cout);
 initial begin
$dumpfile("four_bit_full_adder.vcd");
$dumpvars(0,four_bit_full_adder_tb);
cin=0;a=4'b1001;b=1000;#50;
cin=0;a=4'b1101;b=1000;#50;
cin=0;a=4'b1011;b=1010;#50;
cin=0;a=4'b0001;b=1010;#50;
cin=0;a=4'b1001;b=1000;#50;
cin=0;a=4'b1001;b=1000;#50;
cin=1;a=4'b1001;b=1000;#50;
end
endmodule
