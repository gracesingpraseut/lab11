module tff(
    input clk,
    input rst,
    input t,
    output q,
    output notq
);

    wire d;

    assign d = t ^ q;

    dff store(
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .notq(notq)
    );

endmodule