module ha(a,b,sum,carry);
 input a,b;
 output sum, carry;
 
 assign sum =a^b;
 assign carry =a&b;
 
endmodule


module FullAdder(a_in, b_in, c_in ,final_sum, final_carry);
	input a_in, b_in, c_in;
	output final_sum, final_carry;
	wire sum1, c1,c2;
	
	ha h1(.a(a_in),.b(b_in),.sum(sum1),.carry(c1));
	ha h2(.a(sum1),.b(c_in),.sum(final_sum),.carry(c2));
	or(final_carry, c1,c2);
	
endmodule