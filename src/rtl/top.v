module top(
    input wire clk,
    input wire reset,
    output wire led,
    output wire baud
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
    Gowin_PLL u_pll (
        .clkin(clk),
        .clkout0(an_clk),
        .mdclk(clk)
    );
endmodule