module dff(
    input clk,
    input rst,
    input d,
    output reg q,
    output notq
);

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end

    assign notq = ~q;
endmodule