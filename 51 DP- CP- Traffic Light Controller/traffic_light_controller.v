module traffic_light_controller(highway,country,x,clk,rst);
	parameter [2:0] s0=3'b000,s1=3'b001,s2=3'b011,s3=3'b010,s4=3'b110;
	parameter [1:0] red=2'b00,yellow=2'b01,green=2'b10;
	input clk,x,rst;
	output reg [1:0] highway, country;
	reg [2:0] ps,ns;
	reg [3:0] count_reg, count_next;
   reg [3:0] count_reg1, count_next1;

			
	always @(posedge clk or negedge rst)
	begin
		if(!rst)
			begin
				ps<= s0;
				count_reg1 <=0;
				count_reg1 <=0;
			end
		else begin
			ps<=ns;
			count_reg <=count_next;
			count_reg1 <= count_next1;
		end
	end
	
	always@(ps or rst or x or count_reg or count_reg1)
	begin
		case(ps)
		s0: begin if(x) begin
					count_next = 4'b0011;
					count_next1 =4'b0010;
					ns = s1;
				end
			else
				ns =s0;
			end
		s1: begin 
					count_next =count_reg-1'b1;
					if(count_reg == 4'b0000) begin
						ns =s2;
						count_next = 4'b0011;
						end
					else
					ns =s1;
			end
			
		s2: begin
                if(count_reg1) begin
                    count_next1 = count_reg1 - 1;
                    ns = s2;
                end
                else begin
                    ns = s3;
                end
            end
				
		 s3: begin
                if(x) begin
                    count_next = 4'b0011; 
                    ns = s4;
                end
                else begin
                    ns = s3;
                end
            end
		 s4: begin
                if(count_reg) begin
                    count_next = count_reg - 1;
                    ns = s4;
                end
                else begin
                    ns = s0;  
                end
            end
			endcase
    end
				
		always @(*)
       begin
        case(ps)
            s0: begin highway = green;  country = red;    end
            s1: begin highway = yellow; country = red;    end
            s2: begin highway = red;    country = red;    end
            s3: begin highway = red;    country = green;  end
            s4: begin highway = red;    country = yellow; end
            default: begin highway = red; country = red; end
        endcase
    end
				
endmodule	

		