/*module mod10_counter(clk,q,c);
input clk,c;
output [3:0]q;
wire [3:0]qbar;
reg j=1,k=1;
wire clr,na,nc,x;
not(na,q[3]);
not(nc,q[1]);
or(x,na,nc);
and(clr,c,x);

master_slave_jk ff1(j,k,clk,clr,q[0],qbar[0]);
master_slave_jk ff2(j,k,q[0],clr,q[1],qbar[1]);
master_slave_jk ff3(j,k,q[1],clr,q[2],qbar[2]);
master_slave_jk ff4(j,k,q[2],clr,q[3],qbar[3]);

endmodule*//* During wave simulation in ModelSim,
Set the variable Clk as clock.
Force the value of Clr to 0 only for the first run. 
After the first run, force the value to 1. 
*/
module master_slave_jkff2 (
  j, k, clk, clr, q, qbar
);

  input j, k, clk, clr;
  output q, qbar;

  wire w1, w2, w3, w4, w5, w6, clkbar;

  nand (w1, j, clk, qbar, clr);
  nand (w2, k, clk, q);
  nand (w3, w1, w4);
  nand (w4, w2, w3, clr);

  not (clkbar, clk);

  nand (w5, w3, clkbar);
  nand (w6, w4, clkbar);
  nand (q, w5, qbar);
  nand (qbar, w6, q);

endmodule


/*
module mmmm (
  q
);

    reg clk;
    output [3:0] q;
    wire [3:0] qbar;
    reg clr;
    reg j = 1, k = 1;
always #5 clk=~clk;
    initial begin
 // clr=0;
  //#50 clr =1;
clk=0;


  
    //nand (clr, q[3], q[1]);
    assign clr=~(q[3]&q[1]);
    master_slave_jkff2 msjkff0 (j, k, clk, clr, q[0], qbar[0]);
    master_slave_jkff2 msjkff1 (j, k, q[0], clr, q[1], qbar[1]);
    master_slave_jkff2 msjkff2 (j, k, q[1], clr, q[2], qbar[2]);
    master_slave_jkff2 msjkff3 (j, k, q[2], clr, q[3], qbar[3]);
end 
endmodule
*/
module mmmm (output [3:0] q);

reg clk;
wire [3:0] qbar;
wire clr;
reg j = 1, k = 1;

// clock generation
initial begin
  clk = 0;
end

always #5 clk = ~clk;

// reset logic
//assign clr = ~(q[3] & q[1]);
//#1 clr=0;
nand(clr,q[3],q[2],q[1]); 
// flip-flops (MUST be outside initial)
master_slave_jkff2 msjkff0 (j, k, clk, clr, q[0], qbar[0]);
master_slave_jkff2 msjkff1 (j, k, q[0], clr, q[1], qbar[1]);
master_slave_jkff2 msjkff2 (j, k, q[1], clr, q[2], qbar[2]);
master_slave_jkff2 msjkff3 (j, k, q[2], clr, q[3], qbar[3]);

endmodule