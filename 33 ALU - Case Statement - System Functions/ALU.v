module ALU(
    input  [7:0] A, B,
    input  [2:0] op,
    output reg [7:0] Y
);

always @(*) begin
    case(op)
        3'b000: Y = A + B;      // Addition
        3'b001: Y = A - B;      // Subtraction
        3'b010: Y = A & B;      // AND
        3'b011: Y = A | B;      // OR
        3'b100: Y = A ^ B;      // XOR
        3'b101: Y = ~(A | B);   // NOR
        3'b110: Y = A << 1;     // Shift left
        3'b111: Y = A >> 1;     // Shift right
        default: Y = 8'b0;
    endcase
end

endmodule
