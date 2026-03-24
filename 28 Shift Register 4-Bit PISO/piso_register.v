module piso_register (
  input clk,          
  input reset,        
  input load,         
  input [3:0] parallel_in,  
  output reg serial_out    
);
  reg [3:0] shift_reg;

  always @(posedge clk or posedge reset) begin
    if (reset)
      shift_reg <= 4'b0000;                
    else if (load)
      shift_reg <= parallel_in;            
    else
      shift_reg <= {1'b0, shift_reg[3:1]}; 
  end

  always @(*) begin
    serial_out = shift_reg[0];            
  end
endmodule
