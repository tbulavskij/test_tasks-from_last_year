class coverage_collector extends uvm_subscriber #(item);

   `uvm_component_utils(coverage_collector)

   uvm_analysis_imp #(item, coverage_collector) m_analysis_imp;

   covergroup cg with function sample(item m_item);
    cp_A_i: coverpoint m_item.A_i{
      bins lo = {0};
      bins hi = {1};
    }
    cp_B_i: coverpoint m_item.B_i{
      bins lo = {0};
      bins hi = {1};
    }
    cp_Cin_i: coverpoint m_item.Cin_i{
      bins lo = {0};
      bins hi = {1};
    }
    cp_S_o: coverpoint m_item.S_o{
      bins lo = {0};
      bins hi = {1};
    }
    cp_Cout_o: coverpoint m_item.Cout_o{
      bins lo = {0};
      bins hi = {1};
    }
    cp_areset_i: coverpoint m_item.areset_i{
      bins lo = {0};
      bins hi = {1};
    }
    input_cross: cross cp_A_i, cp_B_i, cp_Cin_i;
    output_cross: cross cp_S_o, cp_Cout_o;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg = new();
    m_analysis_imp = new("m_analysis_imp", this);
  endfunction

  virtual function void write(item t);
    cg.sample(t);
    //`uvm_info("CoverageCollector", $sformatf("Sampled item: %s", t.convert2string()), UVM_LOW)
  endfunction

  virtual function void report_phase(uvm_phase phase);
    `uvm_info("CoverageReport", $sformatf({"\n", 
    "Functional Coverage             = %.2f\n",
    "   1. Operand 1 coverage        = %.2f\n",
    "   2. Operand 2 coverage        = %.2f\n",
    "   3. In carrybit coverage      = %.2f\n",
    "   4. Out coverage              = %.2f\n",
    "   5. Out carrybit coverage     = %.2f\n",
    "   6. Reset carrybit coverage   = %.2f\n",
    "   7. Input cross coverage      = %.2f\n", 
    "   8. Output cross coverage     = %.2f\n"},
    cg.get_coverage(),
    cg.cp_A_i.get_coverage(),
    cg.cp_B_i.get_coverage(),
    cg.cp_Cin_i.get_coverage(),
    cg.cp_S_o.get_coverage(),
    cg.cp_Cout_o.get_coverage(),
    cg.cp_areset_i.get_coverage(),
    cg.input_cross.get_coverage(),
    cg.output_cross.get_coverage()
    ), UVM_LOW)
  endfunction
endclass

