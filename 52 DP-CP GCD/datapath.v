module datapath(gt,lt,eq,lda,ldb,sel1,sel2,sel_in,data_in,clk);
	input lda,ldb,sel1,sel2,sel_in,clk;
	input [15:0] data_in;
	output gt,lt,eq;
	wire [15:0] aout, bout,x,y,bus,subout;
	
	pipo a(aout ,bus, lda, clk);
	
	pipo b(bout ,bus, ldb, clk);
	
	mux mux1(x,aout,bout,sel1);
	
	mux mux2(y,aout,bout,sel2);
	
	mux mux_data(bus,subout,data_in, sel_in);
	
	sub sb(subout, x, y);
	
	compare comp(lt, gt,eq,aout,bout);
	
endmodule