module universal_shift_reg (
    input clk, reset,
    input [1:0] mode,        
    input [3:0] par_in,      
    input serial_in_left,    
    input serial_in_right,   
    output reg [3:0] q      
);

always @(posedge clk or posedge reset)
begin
    if (reset)
        q <= 4'b0000;
    else begin
        case (mode)
            2'b00: q <= q; 
            2'b01: q <= {serial_in_left, q[3:1]};  
            2'b10: q <= {q[2:0], serial_in_right}; 
            2'b11: q <= par_in; 
            default: q <= q;
        endcase
    end
end

endmodule
