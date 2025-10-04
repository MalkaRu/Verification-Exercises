module div_by_8(input clk,rst,output  clk_out);

	wire clk_2,clk_4;
	
			
	div_by_2 div_2_inst1(
		.clk(clk),
		.rst(rst),
		.clk_out(clk_2)
	);
	div_by_2 div_2_inst2(
		.clk(clk_2),
		.rst(rst),
		.clk_out(clk_4)
	);
		div_by_2 div_2_inst3(
		.clk(clk_4),
		.rst(rst),
		.clk_out(clk_out)
	);

		
endmodule



