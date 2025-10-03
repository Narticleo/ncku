`include "HA.v"
module FA(
	input 	   x,
	input 	   y,
	input 	c_in,
	output     s, 
	output  c_out
);
	wire ha1_cout, ha1_s;
	wire ha2_cout, ha2_s;
	HA  ha1(x, y, ha1_s, ha1_cout);
	HA  ha2(c_in, ha1_s, ha2_s, ha2_cout);
	assign s = ha2_s;
	assign c_out = ha1_cout | ha2_cout;
/*
	Write Your Design Here ~
*/

endmodule

