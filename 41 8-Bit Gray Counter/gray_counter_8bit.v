module gray_counter_8bit (
    input  wire clk,
    input  wire rst,        
    output reg [7:0] gray
);
    reg [7:0] binary;      

    always @(posedge clk) begin
        if (rst) begin
            binary <= 8'd0;
            gray   <= 8'd0;
        end
        else begin
            binary <= binary + 1;         
            gray   <= (binary >> 1) ^ binary; 
        end
    end

endmodule
