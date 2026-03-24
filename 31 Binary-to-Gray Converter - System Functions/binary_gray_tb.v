module  binary_gray_tb;
    parameter WIDTH = 8;
    reg  [WIDTH-1:0] bin;
    wire [WIDTH-1:0] gray;

    binary_gray #(WIDTH) uut (.bin(bin),.gray(gray));
    integer i;
    initial begin
        $display("Binary \t Gray");
        for (i = 0; i < (1<<WIDTH); i = i + 1) begin
            bin = i;
            #1; 
            $display("%b\t%b", bin, gray);
        end
        #1 $finish;
    end

endmodule
