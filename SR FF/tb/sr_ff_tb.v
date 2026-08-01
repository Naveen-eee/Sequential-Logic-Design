module sr_ff_tb;
    reg s,r,clk;
    wire q,q_bar;

sr_ff dut(
    .s(s),
    .r(r),
    .clk(clk),
    .q(q),
    .q_bar(q_bar)
);

initial
    clk = 0;
    always
        #5 clk = ~clk;

initial
begin
    s=1;r=0;
    #10;
    s=0;r=0;
    #10;
    s=0;r=1;
    #10;
    s=0;r=0;
    #10;
    s=1;r=1;
    #10;
    $finish;
    
end

endmodule
