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

  bit reset_active;

  virtual function void write(item m_item);

  bit S_o_test = m_item.A_i ^ m_item.B_i ^ m_item.Cin_i;
  bit Cout_o_test = ( m_item.A_i & m_item.B_i ) | ( m_item.A_i & m_item.Cin_i ) | ( m_item.B_i & m_item.Cin_i );

    if (m_item.areset_i) begin
      if (reset_active) begin
        if ((m_item.S_o != 0) || (m_item.Cout_o != 0)) begin
          `uvm_fatal("SB", $sformatf("Invalid reset\nTransaction: %s\n", m_item.convert2string()))
        end  
        reset_active = 0;
      end  
      else begin
        if (m_item.S_o != S_o_test)begin
          `uvm_fatal("SB", $sformatf("Invalid sum\nTransaction: %s\nPredicted value: %0d", m_item.convert2string(), S_o_test))
        end
        if (m_item.Cout_o != Cout_o_test) begin
        `uvm_fatal("SB", $sformatf("Invalid Carry bit\nTransaction: %s\nPredicted value: %0d", m_item.convert2string(), Cout_o_test))
        end
      end
    end
    else begin
      reset_active = 1;
      if (((m_item.S_o != 0) || (m_item.Cout_o != 0)) && ((m_item.S_o != 'x) || (m_item.Cout_o != 'x)))
      `uvm_fatal("SB", $sformatf("Invalid reset\nTransaction: %s\n", m_item.convert2string()))
    end  
    
  endfunction
endclass 
