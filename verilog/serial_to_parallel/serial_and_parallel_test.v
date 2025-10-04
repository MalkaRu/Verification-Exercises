module serial_and_parallel_test;
parameter WIDTH=8;

reg clk,rst,load_serial,load_parallel;
reg [WIDTH-1:0] parallel_in; 
wire data_valid,serial_in;
wire [WIDTH-1:0] parallel_out;

parallel_to_serial
parallel_inst(
	.clk(clk),
	.load(load_parallel),
	.parallel_in(parallel_in),
	.serial_out(serial_in)
);

serial_to_parallel#(.WIDTH(WIDTH),.BIG_ENDIAN(0))
serial_inst(
	.clk(clk),
	.rst(rst),
	.serial_in(serial_in),
	.load(load_serial),
	.data_valid(data_valid),
	.parallel_out(parallel_out)
);


 task expect;
	input exp_serial_out;
    	input [WIDTH-1:0] exp_parallel_out;
    	input exp_data_valid;
	begin
	 #1;
	 if( exp_serial_out!=serial_in||parallel_out!=exp_parallel_out||data_valid!=exp_data_valid)
	 begin
		 $display("TEST FAILED");
      		$display("At time %0d ,parallel_out=%b, serial_out=%b",
              	 	$time,parallel_out,serial_in);
      		$display("parallel_out should be %b, serial_out should be %b, data_valid should be %b ", exp_parallel_out,exp_serial_out,exp_data_valid);
      		$finish;
	end
	else begin
		 $display("parallel_out = %b, serial_out =%b, data_valid = %b ",
               		$time,parallel_out,serial_in,data_valid);
       end
       end
 endtask

initial repeat (20) begin #5 clk=1; #5 clk=0; end

initial  begin
	rst=1;load_parallel=0;load_serial=0;
	@(posedge clk);
	rst=0;parallel_in=8'b11100010;load_parallel=1;load_serial=1;@(negedge clk) expect(0,'b0,0);
	rst=0;parallel_in=8'b11100010;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b0,0);
	rst=0;parallel_in=8'b11100010;load_parallel=0;load_serial=1;@(negedge clk) expect(0,'b0,0);
	rst=0;parallel_in=8'b11100010;load_parallel=0;load_serial=1;@(negedge clk) expect(0,'b0,0);
	rst=0;parallel_in=8'b11100010;load_parallel=0;load_serial=1;@(negedge clk) expect(0,'b0,0);
	rst=0;parallel_in=8'b11100010;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b0,0);
	rst=0;parallel_in=8'b11100010;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b0,0);
	rst=0;parallel_in=8'b11100010;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b0,0);
	rst=0;parallel_in=8'b11100100;load_parallel=1;load_serial=1;@(negedge clk) expect(0,'b11100010,1);
	rst=0;parallel_in=8'b11100100;load_parallel=0;load_serial=1;@(negedge clk) expect(0,'b11100010,0);
	rst=0;parallel_in=8'b11100100;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b11100010,0);
	rst=0;parallel_in=8'b11100100;load_parallel=0;load_serial=1;@(negedge clk) expect(0,'b11100010,0);
	rst=0;parallel_in=8'b11100100;load_parallel=0;load_serial=1;@(negedge clk) expect(0,'b11100010,0);
	rst=0;parallel_in=8'b11100100;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b11100010,0);
	rst=0;parallel_in=8'b11100100;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b11100010,0);
	rst=0;parallel_in=8'b11100100;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b11100010,0);
	rst=0;parallel_in=8'b11100011;load_parallel=0;load_serial=1;@(negedge clk) expect(1,'b11100100,1);
	
	
	$display("TEST PASSED");
     	$finish;
 end
endmodule


