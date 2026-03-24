module siso_shift_reg (
    input clk,
    input rst,
    input serial_in,
    output serial_out
);

    reg [3:0] shift_reg;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            shift_reg = 4'b0000;     
        end else begin
            shift_reg[3] = serial_in;     
            shift_reg[2] = shift_reg[3];
            shift_reg[1] = shift_reg[2];
            shift_reg[0] = shift_reg[1];  
        end
    end

    assign serial_out = shift_reg[0];

endmodule