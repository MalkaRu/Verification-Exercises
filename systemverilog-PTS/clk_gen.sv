module clk_gen(
       	output  logic clk);
	
	initial begin
      		clk = '0;
      		forever clk = #10ns ~clk;      
   	end
endmodule


