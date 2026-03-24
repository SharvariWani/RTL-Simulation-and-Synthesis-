module mealy_00_11_overlap(clk,rst,in,z);
 input clk,rst,in;
 output reg z;
 
 reg [1:0] ps,ns;
 
 parameter A=2'b00, B=2'b01, C=2'b10, D=2'b11;
 
 always@(in or ps)
 begin
    z = 0;
    case(ps)
        A: if(in) ns = A; else ns = B;
        B: if(in) ns = A; else ns = C;
        C: if(in) ns = D; else ns = C;
        D: begin
               if(in) begin ns = A; z = 1; end
               else ns = B;
           end
        default: begin ns = A; z = 0; end
    endcase
 end

 always@(posedge clk or negedge rst)
 begin
    if(!rst)
        ps <= A;
    else
        ps <= ns;
 end

endmodule
