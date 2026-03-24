module gcd_tb;
	reg[15:0] data_in;
	reg clk, start;
	wire done;
	wire [15:0] a=g.datap.aout;
	wire [15:0] b=g.datap.bout;
	wire [15:0] subout=g.datap.subout;
	wire lda=g.datap.lda;
	wire ldb=g.datap.ldb;
	wire gt=g.datap.gt;
	wire eq=g.datap.eq;
	wire lt=g.datap.lt;
	
   gcd_top_module g(.clk(clk),.start(start),.data_in(data_in),.done(done));

	initial begin
		clk = 1'b0;
		#3 start = 1'b1;
		#1000 $finish;
	end
	
	always #5 clk =~clk;
	
	initial begin
		#12 data_in =16'd25;
		#10 data_in = 16'd30;
	end
	
	initial begin
	        $monitor("Time=%0t , Input=%0d ,Done=%b", $time, data_in, done);
	end
	
endmodule
		


	