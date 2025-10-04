//`include "generator.sv"
class driver;
	int item_cntr;
	virtual interface pts_intf vif;
	my_generator gen;
	function new(input virtual interface pts_intf vif,input my_generator gen);
		this.vif=vif;
		this.gen=gen;
		this.item_cntr=0;
		vif.cb_driver.load<='0;
		vif.cb_driver.parallel_in<=0;
	endfunction

	task run;
		repeat(gen.NUM_ITEMS) begin
			@(vif.clk);
			vif.cb_driver.load<='1;
			vif.cb_driver.parallel_in<=gen.parallel_in_gen[item_cntr++];
			@(posedge vif.clk);
			#1 vif.cb_driver.load<='0;
			repeat(8) @(posedge vif.clk);
		end
	endtask
endclass
