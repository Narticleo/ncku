`include "FA.v"
module RCA(
	input  [3:0]   x,
	input  [3:0]   y,
	input 		c_in,
	output [3:0]   s,
	output     c_out
);

	wire c_out1, c_out2, c_out3;
	
	FA fa0(x[0], y[0], c_in, s[0], c_out1);
	FA fa1(x[1], y[1], c_out1, s[1], c_out2);
	FA fa2(x[2], y[2], c_out2, s[2], c_out3);
	FA fa3(x[3], y[3], c_out3, s[3], c_out);

endmodule
