class scoreboard extends uvm_scoreboard;
  `uvm_component_utils(scoreboard)
  function new(string name="scoreboard", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  uvm_analysis_imp #(item, scoreboard) m_analysis_imp;

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    m_analysis_imp = new("m_analysis_imp", this);
  endfunction

  bit [SCR_WIDTH-1:0] test_val = '0;

  virtual function void write(item m_item);
    if (m_item.init_val_en) begin
      test_val = m_item.init_val;
    end else begin
      bit xor_reg = test_val[5] ^ test_val[6];
      if (m_item.scr_en) begin
        if (m_item.data_out != (m_item.data_in ^ test_val[0])) begin
          `uvm_fatal("SB", $sformatf("Invalid output\nTransaction: %s\nPredicted value: %0d", m_item.convert2string(), m_item.data_in ^ test_val[0]))
        end
      end else begin
        if (m_item.data_out != m_item.data_in) begin
          `uvm_fatal("SB", $sformatf("Invalid output\nTransaction: %s\nPredicted value: %0d", m_item.convert2string(), m_item.data_in))
        end
      end
      test_val = test_val << 1;
      test_val[0] = xor_reg;
    end
  endfunction
endclass 
