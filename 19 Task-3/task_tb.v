module task_tb;
	reg a_in, b_in, c_in, d_in;
	wire y_out;
	
	task3 dut(.a(a_in),.b(b_in),.c(c_in),.d(d_in),.y(y_out));
	
	initial begin
	#1 a_in=0; b_in=0; c_in=0; d_in=0;
	#1 a_in=0; b_in=0; c_in=0; d_in=1;
	#1 a_in=0; b_in=0; c_in=1; d_in=0;
	#1 a_in=0; b_in=0; c_in=1; d_in=1;
	#1 a_in=0; b_in=1; c_in=0; d_in=0;
	#1 a_in=0; b_in=1; c_in=0; d_in=1;
	#1 a_in=0; b_in=1; c_in=1; d_in=0;
	#1 a_in=0; b_in=1; c_in=1; d_in=1;
	#1 a_in=1; b_in=0; c_in=0; d_in=0;
	#1 a_in=1; b_in=0; c_in=0; d_in=1;
	#1 a_in=1; b_in=0; c_in=1; d_in=0;
	#1 a_in=1; b_in=0; c_in=1; d_in=1;
	#1 a_in=1; b_in=1; c_in=0; d_in=0;
	#1 a_in=1; b_in=1; c_in=0; d_in=1;
	#1 a_in=1; b_in=1; c_in=1; d_in=0;
	#1 a_in=1; b_in=1; c_in=1; d_in=1;
	#1;
	
	end
endmodule

