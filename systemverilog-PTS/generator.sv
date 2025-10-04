
class my_generator#(parameter int NUM_ITEMS=10);
       rand logic [NUM_ITEMS-1:0] [7:0] parallel_in_gen;
	 constraint c_parallel_gen {
    		foreach (parallel_in_gen[i]) parallel_in_gen[i] inside {[0:2**8]}; 
  	}


		
endclass
