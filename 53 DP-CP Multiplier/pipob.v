module pipob(x,in_1,ldb,clk);
	input [15:0] in_1;
	input ldb, clk;
	output reg[15:0] x;
	
	always @(posedge clk)
	begin
		if(ldb)
			x<=in_1;
	end
endmodule