module jk_ff_tb;
    reg j,k,clk,reset;
    wire q,q_bar;

jk_ff dut(
    .j(j),
    .k(k),
    .clk(clk),
    .reset(reset),
    .q(q),
    .q_bar(q_bar)
);

initial 
    clk = 0;

always
    #5 clk = ~clk;

initial
begin
    j=1;k=0;reset=0;
    #10;
    j=0;k=0;reset=0;
    #10
    j=1;k=0;reset=0;
    #10;
    j=0;k=0;reset=0;
    #10;
    j=1;k=1;reset=0;
    #40;
    j=1;k=0;reset=1;
    #10;
    $finish;
end

endmodule

