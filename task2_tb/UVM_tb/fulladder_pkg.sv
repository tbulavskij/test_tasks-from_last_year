package fulladder_pkg;
  `include "uvm_macros.svh"
  import uvm_pkg::*;
  typedef struct {
    int delay;
    int duration;
  } reset_params_t;
  `include "item.sv"
  `include "coverage_collector.sv"
  `include "driver.sv"
  `include "monitor.sv"
  `include "scoreboard.sv"
  `include "agent.sv"
  `include "env.sv"
  `include "sequence.sv"
  `include "test.sv"
endpackage : fulladder_pkg
