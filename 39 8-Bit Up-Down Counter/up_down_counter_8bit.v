module up_down_counter_8bit (
    input  wire clk,
    input  wire rst,       
    input  wire up_down,  
    output reg [7:0] count
);

    always @(posedge clk) begin
        if (rst)
            count <= 8'd0;                 
        else if (up_down)
            count <= count + 1;          
        else
            count <= count - 1;            
    end

endmodule
