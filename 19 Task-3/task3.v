module task3(a,b,c,d,y);
    input a,b,c,d;
    output reg y;
	 wire d0,d1,d2,d3;
	 
	 assign d0=~c |d;
	 assign d1= c&~d;
	 assign d2=~d;
	 assign d3=~c |~d;
	 

    always @(*) begin
       case ({a,b})

            2'b00: y = d0;
            2'b01: y = d1;
            2'b10: y = d2;
            2'b11: y = d3;
            default: y = 1'bx;
        endcase
    end
endmodule
