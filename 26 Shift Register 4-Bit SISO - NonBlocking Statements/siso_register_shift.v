module siso_register_shift (
  input clk,       
  input reset,       
  input serial_in,   
  output serial_out  
);
  reg [3:0] shift_reg;   

  always @(posedge clk or posedge reset) begin
		shift_reg[3] <= shift_reg[2];
		shift_reg[2] <= shift_reg[1];
		shift_reg[1] <= shift_reg[0];
		shift_reg[0] <= serial_in;

  end
  assign serial_out = shift_reg[3]; 

endmodule
