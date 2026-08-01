`timescale 1ns/1ps
module d_latch_tb;
    reg enb,d;
    wire q, q_bar;

d_latch dut(
    .enb(enb),
    .d(d),
    .q(q),
    .q_bar(q_bar)
);


initial
begin
    enb=1;d=1;
    #10;
    enb=0;d=0;
    #10;
    enb=1;d=0;
    #10;
    enb=0;d=1;
    #10;
    $finish;
end
endmodule
