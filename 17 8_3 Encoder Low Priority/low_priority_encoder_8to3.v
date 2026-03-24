module low_priority_encoder_8to3 (d,y,valid);
  input  [7:0] d;       
  output reg [2:0] y; 
  output reg valid;  

  always @(*) begin
    valid = 1'b1;       
    casex (d)
      8'bxxxxxxx1: y = 3'b000;  
      8'bxxxxxx10: y = 3'b001;
      8'bxxxxx100: y = 3'b010;
      8'bxxxx1000: y = 3'b011;
      8'bxxx10000: y = 3'b100;
      8'bxx100000: y = 3'b101;
      8'bx1000000: y = 3'b110;
      8'b10000000: y = 3'b111;
      default: begin
        y = 3'b000;
        valid = 1'b0;
      end
    endcase
  end
endmodule
