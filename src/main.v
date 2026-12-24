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
    

module blink (
    input wire clk,
    output wire led
);
reg [7:0] counter = 0;
always@(posedge clk) begin
    if(counter < 100) counter <= counter + 1;
    else counter <= 0;
end
assign led = (counter < 50) ? 1:0; 

endmodule

module baud_gen (
    input wire clk,
    input wire reset,
    output reg baud
); 
reg [31:0] counter = 0;
always@(posedge clk) begin // 50 MHz
    if(reset) begin
        counter <= 0;
        baud <= 0;
    end else if(counter >=  50_000_000) begin
        counter <= 0;
        baud = ~baud;
    end else begin
        counter = counter + 1;
    end
end
endmodule
        