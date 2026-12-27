module top(
    input wire clk,
    input wire reset,
    output wire led,
    output wire baud,
    output wire tx
);
    wire an_clk;
    blink u_blink (
        .clk(clk),
        .led(led)
    );
    baud_gen u_baud (
        .clk(clk),
        .reset(1'b0),
        .baud(baud)
    );
    state_tx fsm_tx (
        .clk(baud),
        .rst(1'b1),
	.tx_start(1'b1),
        .data(8'd4),
        .tx_out(tx)
    );
    Gowin_PLL u_pll (
        .clkin(clk),
        .clkout0(an_clk),
        .mdclk(clk)
    );
endmodule
