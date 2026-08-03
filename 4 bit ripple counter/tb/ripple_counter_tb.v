`timescale 1ns/1ps
module ripple_counter_tb;

    reg clk,reset;
    wire [3:0]q;

ripple_counter dut(
    .clk(clk),
    .reset(reset),
    .q(q)
);

initial
    clk=0;

always
    #5 clk = ~clk;


initial
begin
    reset=1;
    #10;
    reset=0;
    #200;
    $finish;
end

endmodule
