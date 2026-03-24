module pipoa(y,z,lda,clra,clk,ans);
	input [15:0] z;
	input lda,clk,clra;
	output reg [15:0] y;
	output  [15:0] ans;
	
	always@(posedge clk)
	begin
		if (clra)
		begin
			y<=16'b0;
		end
		else if(lda)
		begin
			y<=z;
		end
	end
	
	assign ans=y;
endmodule