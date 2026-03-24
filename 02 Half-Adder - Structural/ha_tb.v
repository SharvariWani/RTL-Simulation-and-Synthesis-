module ha_tb;
 reg A,B;
 wire SUM,CARRY;
 
 ha_structural dut(.a(A), .b(B), .sum(SUM), .carry(CARRY));
  initial begin
  #10
  A=0;B=0;
  #10
  A=0;B=1;
  #10
  A=1;B=0;
  #10
  A=1;B=1;
  #10;
  end
endmodule