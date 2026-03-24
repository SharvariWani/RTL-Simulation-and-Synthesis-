module mealy_fsm_1001_nonov(w, clk, reset, z);
 input w, clk, reset;
 output z;

 reg [2:0] y, Y;
 reg z;

 parameter [2:0] 
    A = 3'b000,
    B = 3'b001,
    C = 3'b011,
    D = 3'b010;

 always @(w, y)
 begin
    z = 0;
    case(y)

       A: if(w) Y = B;
          else  Y = A;

       B: if(w) Y = B;
          else  Y = C;

       C: if(w) Y = B;
          else  Y = D;

       D: if(w) begin
                 z = 1;
                 Y = A;
               end
          else Y = A;

       default: Y = A;

    endcase
 end

 always @(posedge clk or negedge reset)
 begin
    if(!reset) y <= A;
    else       y <= Y;
 end

endmodule
