module d_latch(
    input D,
    input E,
    output reg Q,
    output NotQ
);

always @(*) begin
    if (E)
        Q <= D;
end

assign NotQ = ~Q;

endmodule