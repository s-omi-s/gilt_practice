module xs3_to_bcd(xs3,bcd);
 
input [3:0] xs3;
output [3:0]bcd;
wire w1,w2;
not(bcd[0],xs3[0]);
xor(bcd[1],xs3[1],xs3[0]);
and(w1,xs3[1],xs3[0]);
xnor(bcd[2],xs3[2],w1);
or(w2,xs3[2],w1);
and(bcd[3],xs3[3],w2);

endmodule

