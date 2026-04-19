module xs3_to_bcd_tb();
reg [3:0]xs3;
wire [3:0]bcd;
xs3_to_bcd xstobcd(.bcd(bcd),.xs3(xs3));
initial begin
   $dumpfile("xs3_to_bcd.vcd");
$dumpvars(0,xs3_to_bcd_tb);
xs3=4'b0011;#50;
xs3=4'b0100;#50;
xs3=4'b0101;#50;
xs3=4'b0110;#50;
xs3=4'b0111;#50;
xs3=4'b1000;#50;
xs3=4'b1001;#50;
xs3=4'b1010;#50;
xs3=4'b1011;#50;
xs3=4'b1100;#50;
end
endmodule
