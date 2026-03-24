module tff_tb;
	reg t,clk;
	wire q;
	
	T_ff dut(.t(t),.q(q),.clk(clk));

	initial begin
		clk=0;
		forever begin
			#5
			clk=~clk;
			#5;
		end
	end
	
	initial begin
		t=0;
		#5 t=1;
		#20 t=0;
		#20 t=0;
		#20 t=1;
		#20 t=0;
		#20 t=1;
		#20 t=0;
		#20 t=1;
		#20 t=0;
		#20 t=1;
		#20 t=0;
	end
endmodule
		