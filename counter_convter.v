module counter_convter(
	input q1,q2,q3,
	output a,b,c,d,e,f,g,h
);

wire [2:0] q = {q1,q2,q3};
reg [7:0] y;

assign {h,g,f,e,d,c,b,a}=y;

always @(*)begin
/*
	if(q==3'b000)begin
		y <= 8'b11000000;
	end else if (q==3'b001)begin
		y <= 8'b11111001;
	end else begin
		y <= 8'b11000000;
	end
*/

	case(q)
		3'b000: y = 8'b11000000;
		3'b001: y = 8'b11111001;
		3'b010: y = 8'b10100100;
		3'b011: y = 8'b10110000;
		3'b100: y = 8'b10011001;
		3'b101: y = 8'b10010010;
		3'b110: y = 8'b10000010;
		3'b111: y = 8'b11011000;
	endcase

end

endmodule