module piso(
    input clk,reset,mode,
    input [3:0] data_in,
    output data_out,
    output [3:0] q
);

wire a,b,c,d;

assign a = mode ? data_in[0]: 1'b0;
assign b = mode ? data_in[1] : q[0] ;
assign c = mode ? data_in[2] : q[1] ;
assign d = mode ? data_in[3] : q[2] ;


d_ff d0(
    .clk(clk),
    .reset(reset),
    .d(a),
    .q(q[0])
);

d_ff d1(
    .clk(clk),
    .reset(reset),
    .d(b),
    .q(q[1])
);

d_ff d2(
    .clk(clk),
    .reset(reset),
    .d(c),
    .q(q[2])
);

d_ff d3(
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q[3])
);


assign data_out = q[3] ;

endmodule