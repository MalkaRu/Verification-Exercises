module serial_to_parallel#(parameter WIDTH=8,BIG_ENDIAN=1)(
	input clk,rst,serial_in,load,
	output  reg data_valid,
	output reg [WIDTH-1:0] parallel_out);

	integer cnt=0;
	reg [WIDTH-1:0] parallel_temp='b0;
	always @(posedge clk or posedge rst) 
	begin
		if(rst)
		begin
		  	parallel_out = 'b0;
    			parallel_temp = 'b0;
    			data_valid = 1'b0;
    			cnt = 0;
		end
		else 
		begin
			if(load)
			begin
				if(BIG_ENDIAN)
					parallel_temp={parallel_temp[WIDTH-2:0],serial_in};
				else
					parallel_temp={serial_in,parallel_temp[WIDTH-1:1]};
				if(cnt==WIDTH) 
				begin
					data_valid='b1;
					cnt=1;
					parallel_out=parallel_temp;
				end
				else
				begin
					cnt=cnt+1;
					data_valid=0;
				end
			end 
			else
				cnt=0;
		end
	end
endmodule


