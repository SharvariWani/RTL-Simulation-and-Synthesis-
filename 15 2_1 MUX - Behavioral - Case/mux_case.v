module mux_case(a, b, sel, out);
 input a,b, sel;
 output reg out;
 
 always@(a,b,sel)
 
 case(sel)
 2'b0: out<=a;
 2'b1: out<=b;
 default: out<=0;
 endcase

 
endmodule