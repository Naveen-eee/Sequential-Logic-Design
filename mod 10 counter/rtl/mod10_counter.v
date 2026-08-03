module mod10_counter(
    input clk,reset,
    output [3:0] q
);

//wire a,b;

wire t9;

assign t9 = q[0] & ~q[1] & ~q[2] & q[3];

t_ff t0(
    .clk(clk),
    .reset(reset | t9),
    .t(~t9),
    .q(q[0])
);

t_ff t1(
    .clk(clk),
    .reset(reset | t9),
    .t(q[0]),
    .q(q[1])
);

t_ff t2(
    .clk(clk),
    .reset(reset | t9),
    .t(q[0] & q[1]),
    .q(q[2])
);

t_ff t3(
    .clk(clk),
    .reset(reset | t9),
    .t(q[0] & q[1] & q[2]),
    .q(q[3])
);

//assign a = (q[0] & q[1]) ;
//assign b = a & q[2] ;


endmodule
