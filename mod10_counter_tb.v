module mod10_counter_tb;
reg clk,clr;
wire[3:0] q;
mod10_counter m10(clk,q,bar);

always #5 clk=~clk;
initial begin 
clk=0;
clr=0;
#10 clr=1;
#150;
$stop;
end
endmodule
