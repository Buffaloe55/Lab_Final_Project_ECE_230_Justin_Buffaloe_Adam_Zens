module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state
);
    wire [5:0] incremented;
    wire [5:0] running_count;
    wire [5:0] next_state;
    wire at_59;

    // Compute the next count using the six full adders.
    adder6 increment (
        .A(state),
        .B(6'b000001),
        .Sum(incremented)
    );

    // 59 is 111011. Only bit 2 is zero.
    assign at_59 = state[5] & state[4] & state[3] &
                   ~state[2] & state[1] & state[0];

    // While running, wrap to zero when the current count is 59.
    mux2_6 rollover_mux (
        .a(incremented),
        .b(6'b000000),
        .sel(at_59),
        .y(running_count)
    );

    // When paused, feed the current count back into the flip-flops.
    mux2_6 enable_mux (
        .a(state),
        .b(running_count),
        .sel(en),
        .y(next_state)
    );

    // Six D flip-flops store the count. All share the same clock and reset.
    dff count_bits [5:0] (
        .clk(clk),
        .rst(rst),
        .d(next_state),
        .q(state)
    );
endmodule



