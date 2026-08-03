module sync_up_down_tb;
    reg clk,up_down,reset;
    wire [3:0] q;

sync_up_down dut(
    .clk(clk),
    .reset(reset),
    .up_down(up_down),
    .q(q)
);


initial
    clk = 0;

always
    #5 clk = ~clk;

initial
begin
    reset=0;up_down=1;
    #50;
    reset=1;up_down=0;
    #10;
    reset=0;up_down=1;
    #200;
    reset=0;up_down=0;
    #200;
    $finish;
end
endmodule

