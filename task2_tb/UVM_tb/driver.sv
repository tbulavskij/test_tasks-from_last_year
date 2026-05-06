class driver extends uvm_driver #(item);
  `uvm_component_utils(driver)

  function new(string name = "driver", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  virtual fulladder_if vif;
  reset_params_t reset_q[$];

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual fulladder_if)::get(this, "", "fulladder_vif", vif)) begin
      `uvm_fatal("DRV", "Could not get vif")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    vif.areset_i <= 1;
    fork
      drive_reset();
    join_none
    forever begin
      item m_item;
      seq_item_port.get_next_item(m_item);
      areset_item(m_item);
      drive_item(m_item);
      `uvm_info("DRV",$sformatf("Generated xact\n%s", m_item.convert2string()), UVM_LOW);
      seq_item_port.item_done();
    end
  endtask

  task drive_reset();
    forever begin
      #1;
      if (reset_q.size() > 0) begin
        reset_params_t params = reset_q.pop_front();
        for (int i = 0; i < params.delay; i++) begin
          #1;
        end
        vif.areset_i <= 0;
        for (int i = 0; i < params.duration; i++) begin
          #1;
        end
        vif.areset_i <= 1;
      end
    end
  endtask

  virtual task drive_item(item m_item);
    @(posedge vif.clk_i);
    vif.A_i <= m_item.A_i;
    vif.B_i <= m_item.B_i;
    vif.Cin_i <= m_item.Cin_i;
  endtask


  virtual task areset_item(item m_item);
    if (!m_item.areset_i) begin
      //drive_reset(m_item);
      reset_q.push_back('{delay:m_item.areset_i_delay, duration:m_item.areset_i_duration});
    end
  endtask

endclass
