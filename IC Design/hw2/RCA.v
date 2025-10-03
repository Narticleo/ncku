`include "FA.v"
module RCA #(parameter width = 4)(
	input  [width-1:0]   x,
	input  [width-1:0]   y,
	input 		c_in,
	output [width-1:0]   s,
	output     c_out
);

	wire [width : 0] c_o;
	assign c_o[0] = c_in;
	assign c_out = c_o[width];
	
	genvar i;
	generate
		for(i = 0; i < width; i = i + 1)begin
			FA fa(x[i], y[i], c_o[i], s[i], c_o[i+1]);
		end		
	endgenerate

endmodule
