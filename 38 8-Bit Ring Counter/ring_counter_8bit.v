module ring_counter_8bit (
    input  wire clk,
    input  wire rst,       
    output reg [7:0] q
);

    always @(posedge clk) begin
        if (rst)
            q <= 8'b0000_0001;       
        else
            q <= {q[6:0], q[7]};      
    end

endmodule
