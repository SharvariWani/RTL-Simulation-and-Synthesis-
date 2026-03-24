module fsm_1001(w,clk,reset,z);
 input w,clk,reset;
 output z;
 reg [3:1] y, Y;
 parameter [3:1]A= 3'b000,B= 3'b001, C=3'b011, D=3'b010, E=3'b110;
 
 always@(w,y)
  begin
  case(y)
    A:if(w) begin Y<=B; end  
	   else  begin Y<=A; end
    B:if(w) begin Y<=B; end  
	   else  begin Y<=C; end
	 C:if(w) begin Y<=B; end  
		else  begin Y<=D; end
	 D:if(w) begin Y<=E; end  
		else  begin Y<=A; end
	 E:if(w) begin Y<=B; end  
		else  begin Y<=A; end
	 default: Y<= 3'bxxx;
  endcase
  end
  
 always@(posedge clk,negedge reset)
 begin
   if(!reset)  begin y<=A; end
	else begin y<=Y; end
 end
 
 assign z=(y==E);
 
endmodule
 
 
 
 
 