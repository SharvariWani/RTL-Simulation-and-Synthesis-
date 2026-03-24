module  fsm_1001_tb();
	reg in,clock, rst;
	wire out;

   mealy_fsm_1001_nonov dut(.w(in),.clk(clock),.reset(rst),.z(out));
	initial begin
	 clock=0;
	 forever begin 
	   clock =~clock;
		#1;
	 end
	end
	
	initial begin
	  #2
	  rst=0;
	  #2
	  rst=1;
	end
	
	initial begin
	  #2 in= 1;
	  #2 in= 0;
	  #2 in= 0;
	  #2 in= 1;
	  #2 in= 0;
	  #2 in= 1;
	  #2 in= 0;
	  #2 in= 0;
	  #2 in= 1;
	  #2 in= 0;
	  #2 in= 0;
	  #2 in= 1;
	  #100
	  $stop;
	end
	
endmodule