module my_DFF(
	input d,clk,
	output reg q,q_b
);


always@(posedge clk) begin

	 q <=d;
	 q_b <=~d;
	
end

endmodule