module div_by_3_50 (input clk,rst, output clk_out);
    reg [1:0] cnt;
    reg neg_shift;
    wire clk_33;

    always @ (posedge clk)
	    if(rst)
		    cnt<=2'b0;
	    else
       		cnt <= cnt [1] ? 'b0 : (cnt + 1'b1);
    assign clk_33 = cnt [1]; 
      
    always @ (negedge clk)
	    if(rst)
	    begin
		    neg_shift<=0;
	    end
	    else
           	neg_shift<= clk_33;  

    assign clk_out = clk_33 | neg_shift;
endmodule


