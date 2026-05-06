package scr_pkg;
  parameter DATA_WIDTH    = 1;
  parameter SCR_WIDTH     = 7;
  `include "uvm_macros.svh"
  import uvm_pkg::*;
  `include "item.sv"
  `include "coverage_collector.sv"
  `include "driver.sv"
  `include "monitor.sv"
  `include "scoreboard.sv"
  `include "agent.sv"
  `include "env.sv"
  `include "sequence.sv"
  `include "test.sv"
endpackage : scr_pkg
