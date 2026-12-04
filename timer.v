module timer(
    input clk,
    input rst,
    input en,
    input load,
    input [5:0] load_value,
    output [5:0] state
);
    wire [5:0] decremented;
    wire [5:0] count_or_hold;
    wire [5:0] next_state;
    wire can_count;

    adder6 decrement (
        .A(state),
        .B(6'b111111),
        .Sum(decremented)
    );

    // Count only when enabled and at least one state bit is 1.
    assign can_count = en & (|state);

    mux2_6 enable_mux (
        .a(state),
        .b(decremented),
        .sel(can_count),
        .y(count_or_hold)
    );

    // Load gets the final choice, even when the timer is paused.
    mux2_6 load_mux (
        .a(count_or_hold),
        .b(load_value),
        .sel(load),
        .y(next_state)
    );

    dff count_bits [5:0] (
        .clk(clk),
        .rst(rst),
        .d(next_state),
        .q(state)
    );
endmodule