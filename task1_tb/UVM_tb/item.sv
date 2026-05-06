class item extends uvm_sequence_item;
  `uvm_object_utils(item)

  rand int delay;
  rand logic  [DATA_WIDTH-1:0]        data_in;

  rand logic  [SCR_WIDTH-1:0]         init_val;
  rand logic                          init_val_en;

  logic  [DATA_WIDTH-1:0]             data_out;

  rand logic                          kill;
  rand int                            kill_delay;
  rand int                            kill_duration;

  rand logic                          scr_en;

  function new(string name = "item");
    super.new(name);
  endfunction

  virtual function string convert2string();
    return $sformatf("data_in = %0d, data_out = %0d, init_val = %0d, scr_en = %0d", data_in, data_out, init_val, scr_en);
  endfunction

  constraint item_c{
    delay inside {[0 : 10]};
    kill_delay inside {[0 : 10]};
    kill_duration inside {[0 : 10]};
    kill dist {0:= 90, 1:=10};
    scr_en dist {0:=5, 1:=95};
    init_val_en dist {0:=80, 1:=20};

  }
endclass
