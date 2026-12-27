`timescale 1ns / 1ps

module tb_top;
    reg clk = 0;
    reg reset = 0;
    // Add reg/wire signals matching your top module ports here
    wire led;
    wire baud;
    wire tx;

    // 50 MHz clock (20 ns period)
    always #10 clk = ~clk;

    // Instantiate your top module
    top uut (
        .clk(clk),
        .reset(reset),
        .led(led),
        .tx(tx),
	.baud(baud)
    );

    initial begin
        $dumpfile("sim/wave.vcd");
        $dumpvars(0, tb_top);

        // Hold reset briefly, then release
        #100;
        reset = 0;

        // Run long enough to see UART/blink activity
        #1500000;
        $finish;
    end
endmodule
