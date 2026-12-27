`timescale 1ns / 1ps

module Gowin_PLL (
    input  wire clkin,
    output wire clkout0,
    input  wire mdclk
);
    // Behavioral simulation bypass (adjust delay if you need a specific multiplied/divided frequency)
    assign clkout0 = clkin;
endmodule
