class coverage_collector extends uvm_subscriber #(item);

   `uvm_component_utils(coverage_collector)

   uvm_analysis_imp #(item, coverage_collector) m_analysis_imp;

   covergroup cg with function sample(item m_item);
    cp_data_in: coverpoint m_item.data_in{
      bins lo = {'0};
      bins hi = {'1};
    }
    cp_data_out: coverpoint m_item.data_out{
      bins lo = {'0};
      bins hi = {'1};
    }
    cp_scr_en: coverpoint m_item.scr_en{
      bins lo = {'0};
      bins hi = {'1};
    }
    cp_init_val: coverpoint m_item.init_val{
      bins lo = {'0};
      bins mid ={[1 : '1 - 1]};
      bins hi = {'1};
    }
    cp_kill: coverpoint m_item.kill{
      bins lo = {0};
      bins hi = {1};
    }
    input_cross: cross cp_data_in, cp_scr_en;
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
    "   1. Data_in coverage          = %.2f\n",
    "   2. Data_out coverage         = %.2f\n",
    "   3. Init_val coverage         = %.2f\n",
    "   4. Scr_en coverage           = %.2f\n",
    "   5. Kill coverage             = %.2f\n",
    "   6. Input cross coverage      = %.2f\n"}, 
    cg.get_coverage(),
    cg.cp_data_in.get_coverage(),
    cg.cp_data_out.get_coverage(),
    cg.cp_init_val.get_coverage(),
    cg.cp_scr_en.get_coverage(),
    cg.cp_kill.get_coverage(),
    cg.input_cross.get_coverage()
    ), UVM_LOW)
  endfunction
endclass

