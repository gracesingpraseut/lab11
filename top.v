module top(
    input btnC,
    input btnU,
    output [6:0] led
);

    wire [2:0] rc_state;
    wire [2:0] mc_state;
    wire mc_out;

    ripple_counter rc(
        .clk(btnC),
        .rst(btnU),
        .state(rc_state)
    );

    modulo_counter mc(
        .clk(btnC),
        .rst(btnU),
        .state(mc_state),
        .out(mc_out)
    );

    assign led = {mc_out, mc_state, rc_state};

endmodule


module ripple_counter(
    input clk,
    input rst,
    output [2:0] state
);

    wire q0, q1, q2;
    wire nq0, nq1, nq2;

    tff t0(.clk(clk), .rst(rst), .t(1'b1), .q(q0), .notq(nq0));
    tff t1(.clk(q0), .rst(rst), .t(1'b1), .q(q1), .notq(nq1));
    tff t2(.clk(q1), .rst(rst), .t(1'b1), .q(q2), .notq(nq2));

    assign state = {q2, q1, q0};

endmodule


module modulo_counter(
    input clk,
    input rst,
    output [2:0] state,
    output out
);

    wire [2:0] q;
    wire [2:0] sum;
    wire wrap;

    wire c1, c2;

    wire nq0, nq1, nq2;
    wire out_nq;

    assign wrap = (q == 3'b101);

    full_adder fa0(
        .a(q[0]),
        .b(1'b1),
        .cin(1'b0),
        .sum(sum[0]),
        .cout(c1)
    );

    full_adder fa1(
        .a(q[1]),
        .b(1'b0),
        .cin(c1),
        .sum(sum[1]),
        .cout(c2)
    );

    full_adder fa2(
        .a(q[2]),
        .b(1'b0),
        .cin(c2),
        .sum(sum[2]),
        .cout()
    );

    wire [2:0] next;
    assign next = wrap ? 3'b000 : sum;

    dff d0(.clk(clk), .rst(rst), .d(next[0]), .q(q[0]), .notq(nq0));
    dff d1(.clk(clk), .rst(rst), .d(next[1]), .q(q[1]), .notq(nq1));
    dff d2(.clk(clk), .rst(rst), .d(next[2]), .q(q[2]), .notq(nq2));

    dff d_out(.clk(clk), .rst(rst), .d(wrap ^ out), .q(out), .notq(out_nq));

    assign state = q;

endmodule

