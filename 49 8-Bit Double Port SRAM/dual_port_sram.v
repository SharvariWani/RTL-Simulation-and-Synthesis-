module dual_port_sram(
    input clk,

    // Port A
    input we_a,
    input [4:0] addr_a,
    input [7:0] din_a,
    output reg [7:0] dout_a,

    // Port B
    input we_b,
    input [4:0] addr_b,
    input [7:0] din_b,
    output reg [7:0] dout_b
);

    reg [7:0] memory [31:0];

    // PORT A
    always @(posedge clk) begin
        if (we_a)
            memory[addr_a] <= din_a;
        dout_a <= memory[addr_a];
    end

    // PORT B
    always @(posedge clk) begin
        if (we_b)
            memory[addr_b] <= din_b;
        dout_b <= memory[addr_b];
    end

endmodule
