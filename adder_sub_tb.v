module adder_sub_tb();
reg [3:0] a,b;
reg cin;
wire[3:0] sout;
wire cout;
adder_sub faah(a,b,cin,sout,cout);
initial begin
$dumpfile("adder_sub.vcd");
$dumpvars(0,adder_sub_tb);
cin = 0; a= 4'b1000; b= 4'b0010;#50;
cin = 0; a= 4'b1110; b= 4'b0001;#50;
cin = 0; a= 4'b0100; b= 4'b0100;#50;
cin = 0; a= 4'b1000; b= 4'b1010;#50;
cin = 0; a= 4'b1110; b= 4'b0111;#50;
cin = 0; a= 4'b1001; b= 4'b0110;#50;
cin = 1; a= 4'b1111; b= 4'b0011;#50;
cin = 1; a= 4'b1101; b= 4'b0101;#50;
cin = 1; a= 4'b1010; b= 4'b0110;#50;
cin = 1; a= 4'b1000; b= 4'b0010;#50;
end

endmodule
