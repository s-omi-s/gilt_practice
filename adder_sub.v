module adder_sub(a,b,ctrl,sout,cout);
input [3:0] a,b;
input ctrl;
output[3:0] sout;
output cout;
 wire [3:0]w;

xor(w[0],b[0],ctrl);
xor(w[1],b[1],ctrl);
xor(w[2],b[2],ctrl);
xor(w[3],b[3],ctrl);

 four_bit_full_adder faa(a,w,ctrl,sout,cout);
endmodule
