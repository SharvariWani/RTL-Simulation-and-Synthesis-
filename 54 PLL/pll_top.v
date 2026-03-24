module pll_top (clkin,clkout);
	input clkin;
	output  clkout ; 
	wire clk1;

	new_pll p1(.inclk0(clkin),.c0(clk1));

	assign clkout = clk1;

endmodule