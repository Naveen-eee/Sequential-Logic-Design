module jk_ff(
    input j,k,clk,reset,
    output reg q,
    output q_bar    
);

always @(posedge clk or posedge reset)
begin
    if(reset)
        q<=0;
    else    
        case({j,k})
        2'b00: q<=q;
        2'b01: q<=0;
        2'b10: q<=1;
        2'b11: q<= ~q;
        endcase
end

assign q_bar = ~q;

endmodule

