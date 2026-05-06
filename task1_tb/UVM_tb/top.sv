`include "uvm_macros.svh"
`include "scr_1dim_core.sv"
module top;
  import scr_pkg::*;
  import uvm_pkg::*;
  bit clk = 0;

  always #10 clk = !clk;

  scr_if _if(clk);

	scr_1dim_core u0 	( .clk(_if.clk),
                      .kill(_if.kill),
                      .scr_en(_if.scr_en),
                      .data_in(_if.data_in),
                      .data_in_en(_if.data_in_en),
                      .init_val(_if.init_val),
                      .init_val_en(_if.init_val_en),
                      .data_out(_if.data_out),
                      .data_out_en(_if.data_out_en)     
                    );

  initial begin
    uvm_config_db #(virtual scr_if)::set(null, "uvm_test_top", "scr_vif", _if);
    run_test();
  end
endmodule