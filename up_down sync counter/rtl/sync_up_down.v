module sync_up_down (
    input        clk,
    input        reset,
    input        up_down,
    output [3:0] q
);

wire t0, t1, t2, t3;
wire q_bar0, q_bar1, q_bar2, q_bar3;


assign t0 = 1'b1;

assign t1 = (up_down) ? q[0] : q_bar0;

assign t2 = (up_down) ?
            (q[0] & q[1]) :
            (q_bar0 & q_bar1);

assign t3 = (up_down) ?
            (q[0] & q[1] & q[2]) :
            (q_bar0 & q_bar1 & q_bar2);



t_ff ff0(
    .clk(clk),
    .reset(reset),
    .t(t0),
    .q(q[0]),
    .q_bar(q_bar0)
);


t_ff ff1(
    .clk(clk),
    .reset(reset),
    .t(t1),
    .q(q[1]),
    .q_bar(q_bar1)
);


t_ff ff2(
    .clk(clk),
    .reset(reset),
    .t(t2),
    .q(q[2]),
    .q_bar(q_bar2)
);


t_ff ff3(
    .clk(clk),
    .reset(reset),
    .t(t3),
    .q(q[3]),
    .q_bar(q_bar3)
);

endmodule