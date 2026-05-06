`include "uvm_macros.svh"
`include "fulladder_sync.sv"
module top;
  import fulladder_pkg::*;
  import uvm_pkg::*;
  bit clk_i = 0;

  always #10 clk_i= !clk_i;

  fulladder_if _if(clk_i);

	fulladder_sync  u0 	( .A_i(_if.A_i),
                        .B_i(_if.B_i),
                        .Cin_i(_if.Cin_i),
                        .S_o(_if.S_o),
                        .Cout_o(_if.Cout_o),
                        .clk_i(_if.clk_i),
                        .areset_i(_if.areset_i)
                      ); 

  initial begin
    uvm_config_db #(virtual fulladder_if)::set(null, "uvm_test_top", "fulladder_vif", _if);
    run_test();
  end
endmodule