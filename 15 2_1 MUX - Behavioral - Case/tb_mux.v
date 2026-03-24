module tb_mux;
 reg A,B,SEL;
 wire OUT;
 
 mux_case dut(.a(A), .b(B), .sel(SEL), .out(OUT));
 initial begin
 #10
 A=0;B=0;SEL=0;
  #10
 A=0;B=0;SEL=1; 
  #10
 A=0;B=1;SEL=0;
  #10
 A=0;B=1;SEL=1;
  #10
 A=1;B=0;SEL=0;
  #10
 A=1;B=0;SEL=1;
  #10
 A=1;B=1;SEL=0;
  #10
 A=1;B=1;SEL=1;
 end
endmodule
   