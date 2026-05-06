interface scr_if(input clk);
  import scr_pkg::DATA_WIDTH;
  import scr_pkg::SCR_WIDTH;
  bit                          kill;
  bit                          scr_en;
  bit  [DATA_WIDTH-1:0]        data_in;
  bit                          data_in_en;
  bit  [SCR_WIDTH-1:0]         init_val;
  bit                          init_val_en;
  bit  [DATA_WIDTH-1:0]        data_out;
  bit                          data_out_en;
endinterface
