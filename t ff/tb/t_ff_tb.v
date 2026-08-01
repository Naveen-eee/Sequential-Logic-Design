module t_ff_tb;
    reg clk,reset,t;
    wire q,q_bar;

t_ff dut(
    .clk(clk),
    .q(q),
    .q_bar(q_bar),
    .t(t),
    .reset(reset)
);

initial 
clk=0;

always
#5 clk=~clk;

initial
begin
    t=1;reset=0;
    #20;
    t=0;reset=0;
    #20;
    t=1;reset=1;
    #30;
    $finish;
end
endmodule

