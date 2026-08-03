module d_ff(
    input clk,d,reset,
    output reg q,
    output q_bar
);

always @(posedge clk or posedge reset)
begin
    if(reset)
        q<=0;
    else
        q<=d;
end

assign q_bar = ~q;

endmodule

