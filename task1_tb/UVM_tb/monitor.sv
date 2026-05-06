class monitor extends uvm_monitor;
  `uvm_component_utils(monitor)
  function new(string name="monitor", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  uvm_analysis_port  #(item) mon_analysis_port;
  virtual scr_if vif;
  item item_queue[$];

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual scr_if)::get(this, "", "scr_vif", vif))
      `uvm_fatal("MON", "Could not get vif")
    mon_analysis_port = new("mon_analysis_port", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      @(posedge vif.clk);
      if (vif.kill) begin
        item m_item      = item::type_id::create("m_item");
          m_item.init_val  = '0;
          m_item.init_val_en = 1;
          m_item.kill = vif.kill;
          mon_analysis_port.write(m_item);
        item_queue.delete();
      end else begin
        if (vif.init_val_en) begin
          item m_item      = item::type_id::create("m_item");
          m_item.init_val  = vif.init_val;
          m_item.init_val_en = 1;
          mon_analysis_port.write(m_item);  
        end

        if (vif.data_in_en) begin
          item m_item      = item::type_id::create("m_item");
          m_item.data_in   = vif.data_in;
          m_item.scr_en    = vif.scr_en;
          item_queue.push_back(m_item);
        end
        
        if (vif.data_out_en) begin
          item m_item = item_queue.pop_front();
          m_item.kill = vif.kill;
          m_item.data_out   = vif.data_out;
          mon_analysis_port.write(m_item);
          //`uvm_info("MON",$sformatf("Detected input xact\n%s", m_item.convert2string()), UVM_LOW);
        end
      end
    end
  endtask
endclass
