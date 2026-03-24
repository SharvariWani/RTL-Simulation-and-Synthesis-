module gray_to_bin_tb;
 reg [3:0]gray;
 wire [3:0]bin;
 
 gray_to_bin uut(bin,gray);
 
 initial 
  begin
  $monitor("time=%t gray=%b gray%b",$time ,gray,bin);
   gray = 4'b0;
  #10 gray = 4'b0001;//0001
  #10 gray = 4'b0101;//0110
  #10 gray = 4'b0011;//0010
  #10 gray = 4'b1001;//1110
  #10 gray = 4'b1101;//1001
  #10 gray = 4'b0111;//0101
  #10 gray = 4'b1111;//1010
  #10 gray = 4'b0100;#10;//0111
 end
endmodule 
  
  
 