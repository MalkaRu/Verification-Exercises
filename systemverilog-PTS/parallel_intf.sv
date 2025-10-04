`timescale 1ns/100ps
interface pts_intf(input logic clk,rst);
	logic load;
	logic[7:0] parallel_in;
	logic serial_out;


	default clocking cb_driver @(posedge clk);
   		default input #1step output #1;
		output load,parallel_in;
		input serial_out;
  	endclocking

	clocking cb_monitor @(posedge clk);
   		default input #0 output #0;
		input load,parallel_in,serial_out;
  	endclocking

endinterface:pts_intf
