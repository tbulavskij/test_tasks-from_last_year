class driver extends uvm_driver #(item);
  `uvm_component_utils(driver)

  function new(string name = "driver", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  virtual scr_if vif;
  bit data_pending;
  bit reset_pending;

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual scr_if)::get(this, "", "scr_vif", vif)) begin
      `uvm_fatal("DRV", "Could not get vif")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      item m_item;
      seq_item_port.get_next_item(m_item);
      drive_item(m_item);
      //`uvm_info("DRV",$sformatf("Generated xact\n%s", m_item.convert2string()), UVM_LOW);
      seq_item_port.item_done();
    end
  endtask

  task drive_reset(item m_item);
    for (int i = 0; i < m_item.delay; i++) begin
      @(posedge vif.clk);
    end

    vif.kill <= 1;
   
    for (int i = 0; i < m_item.kill_duration; i++) begin
      @(posedge vif.clk);
    end

    vif.kill <= 0;
  endtask

  virtual task drive_item(item m_item);

    @(posedge vif.clk);
    while (reset_pending || data_pending) begin
      @(posedge vif.clk);
    end
    fork
      if (m_item.kill) begin
        reset_pending = 1;
        drive_reset(m_item);
        reset_pending = 0;
      end

      if (m_item.init_val_en) begin
        vif.init_val_en <= 1;
        vif.init_val <= m_item.init_val;
        @(posedge vif.clk)
        vif.init_val_en <= 0;
      end

      begin
        data_pending = 1;
        for (int i = 0; i < m_item.delay; i++) begin
          @(posedge vif.clk);
        end
        vif.data_in <= m_item.data_in;
        vif.data_in_en <= 1;
        @(posedge vif.clk);
        vif.data_in_en <= 0;
        data_pending = 0;
      end

      vif.scr_en <= m_item.scr_en;
    join
  endtask
endclass
