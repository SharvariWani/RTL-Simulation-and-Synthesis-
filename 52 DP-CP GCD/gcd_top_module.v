module gcd_top_module(
    input         clk,
    input          start,
    input   [15:0] data_in,
    output         done
);
 
    wire ldA, ldB, sel1, sel2, sel_in;
    wire gt, lt, eq;

    //module datapath(gt,lt,eq,lda,ldb,sel1,sel2,sel_in,data_in,clk);

    datapath datap (.gt(gt),.lt(lt),.eq(eq),.lda(ldA),.ldb(ldB),.sel1(sel1),.sel2(sel2),.sel_in(sel_in),.data_in(data_in),.clk(clk));

    //module controlpath(lda,ldb,sel1,sel2,sel_in,done,clk,lt,gt,eq,start);

    controlpath controlp(.lda(ldA),.ldb(ldB),.sel1(sel1),.sel2(sel2),.sel_in(sel_in),.done(done),.clk(clk),.lt(lt),.gt(gt),.eq(eq),.start(start));

endmodule
