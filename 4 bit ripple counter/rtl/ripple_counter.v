module ripple_counter(
    input clk,reset,
    output [3:0] q
);
 

t_ff t0(
    .t(1'b1),
    .clk(clk),
    .reset(reset),
    .q(q[0]),
    .q_bar()
);

t_ff t1(
    .t(1'b1),
    .clk(q[0]),
    .reset(reset),
    .q(q[1]),
    .q_bar()
);

t_ff t2(
    .t(1'b1),
    .clk(q[1]),
    .reset(reset),
    .q(q[2]),
    .q_bar()
);

t_ff t3(
    .t(1'b1),
    .clk(q[2]),
    .reset(reset),
    .q(q[3]),
    .q_bar()
);

endmodule