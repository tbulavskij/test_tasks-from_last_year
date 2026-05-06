class item extends uvm_sequence_item;
  `uvm_object_utils(item)

  rand logic  A_i;
  rand logic  B_i;
  rand logic  Cin_i;
  logic  S_o;
  logic  Cout_o; 
  rand logic areset_i; 
  rand logic areset_i_delay;
  rand logic areset_i_duration;

  function new(string name = "item");
    super.new(name);
  endfunction

  virtual function string convert2string();
    return $sformatf("A_i = %0d, B_i = %0d, Cin_i= %0d, S_o = %0d, Cout_o = %0d, areset_i = %0d", A_i, B_i, Cin_i, S_o, Cout_o, areset_i);
  endfunction

  constraint item_c{
    areset_i_delay inside {[0 : 100]};
    areset_i_duration inside {[0 : 100]};
    areset_i dist {0:= 40, 1:=60};
    Cin_i dist {0:=30, 1:=70};
  }
endclass
