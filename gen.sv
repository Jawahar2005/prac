import uvm_pkg::*;
`include "uvm_macros.svh"

class gen extends uvm_component;

    `uvm_component_utils(gen)

    int val;

    uvm_blocking_put_port #(int) put_port;

    function new(string name = "gen",uvm_component parent);
        super.new(name, parent);
        put_port = new("put_port", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
        for (int i = 0; i < 5; i++) begin
            val = $random;
            put_port.put(val);
        end
    endtask

endclass


class drv extends uvm_component;

    `uvm_component_utils(drv)

    int val;

    uvm_blocking_get_port #(int) get_port;

    function new(string name = "drv",uvm_component parent);
        super.new(name, parent);
        get_port = new("get_port", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
        repeat (5) begin
            get_port.get(val);
            $display("val = %0d", val);
        end
    endtask

endclass


class agt extends uvm_component;

    `uvm_component_utils(agt)

    uvm_tlm_fifo #(int) fifo;

    drv drvh;
    gen genh;

    function new(string name = "agt",uvm_component parent);
        super.new(name, parent);
        fifo = new("fifo", this, 5);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        drvh = drv::type_id::create("drvh", this);
        genh = gen::type_id::create("genh", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        genh.put_port.connect(fifo.put_export);
        drvh.get_port.connect(fifo.get_export);
    endfunction

endclass

class my_test extends uvm_test;

    `uvm_component_utils(my_test)

    agt agth;

    function new(string name = "my_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        agth = agt::type_id::create("agth", this);
    endfunction

endclass

module top_tb;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    initial begin
        run_test("my_test");
    end

endmodule
