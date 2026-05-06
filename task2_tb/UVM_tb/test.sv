class fulladder_test extends uvm_test;
  `uvm_component_utils(fulladder_test)
  function new(string name = "fulladder_test", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  env  				e0;
  gen_item_seq 		seq;
  virtual  	fulladder_if 	vif;

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    e0 = env::type_id::create("e0", this);


    if (!uvm_config_db#(virtual fulladder_if)::get(this, "", "fulladder_vif", vif))
      `uvm_fatal("TEST", "Did not get vif")
    uvm_config_db#(virtual fulladder_if)::set(this, "e0.a0.*", "fulladder_vif", vif);

    seq = gen_item_seq::type_id::create("seq");
    seq.randomize();
  endfunction

  virtual task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq.start(e0.a0.s0);
    phase.drop_objection(this);
  endtask

endclass