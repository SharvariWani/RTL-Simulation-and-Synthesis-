module final(clk,data_in,rst,start,done,ans);
	input [15:0] data_in;
	input rst,start,clk;
	output done;
	output [15:0] ans;
	
	wire eq_z,lda,ldb,ldc,clra,dcrc;
	
	//module control_path(done,lda,ldb,ldc,clra, dcrc,eq_z,start,rst,clk);
	control_path cp(done,lda,ldb,ldc,clra, dcrc,eq_z,start,rst,clk);
	
//module data_path(eq_z,lda,ldb,ldc,clra,dcrc,data_in,clk,);
	data_path dp(eq_z,lda,ldb,ldc,clra,dcrc,data_in,clk,ans);
	

	
endmodule