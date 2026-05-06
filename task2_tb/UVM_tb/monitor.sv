class monitor extends uvm_monitor;
  `uvm_component_utils(monitor)
  function new(string name="monitor", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  uvm_analysis_port  #(item) mon_analysis_port;
  virtual fulladder_if vif;
  item item_queue[$];

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual fulladder_if)::get(this, "", "fulladder_vif", vif))
      `uvm_fatal("MON", "Could not get vif")
    mon_analysis_port = new("mon_analysis_port", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    fork
      begin
        forever begin
          item m_item  = item::type_id::create("m_item");
          @(negedge vif.areset_i);
          m_item.areset_i = 0;
          mon_analysis_port.write(m_item);  
        end
      end
      begin
        forever begin
          item m_item  = item::type_id::create("m_item");
          @(posedge vif.clk_i);
          if (item_queue.size() > 0) begin
            item m_item = item_queue.pop_front();
            m_item.areset_i = vif.areset_i;
            m_item.Cout_o = vif.Cout_o;
            m_item.S_o = vif.S_o;
            mon_analysis_port.write(m_item);  
            `uvm_info("MON",$sformatf("Detected input xact\n%s", m_item.convert2string()), UVM_LOW);
          end
        
          m_item.A_i = vif.A_i;
          m_item.B_i = vif.B_i;
          m_item.Cin_i = vif.Cin_i;
          item_queue.push_back(m_item);
        end
      end
    join
  endtask
endclass
