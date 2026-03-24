module tb_D_ff;
    reg Din,clock,rst;
	 wire qout;
	 
	 D_ff d1(.d(Din),.clk(clock),.rst(rst),.q(qout));
	 
	 initial begin
	 clock=0;
		forever begin 
		#5
		clock =~clock;
		end
	 end
	  
	 initial begin
		rst = 1;
		#5
		rst = 0;
	 end
		
	initial begin
			#10 Din=1;
			#10 Din=0;
			#10 Din=1;
			#10 Din=0;
	end
endmodule