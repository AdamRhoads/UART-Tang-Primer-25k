module baud_gen (
    input wire clk,
    input wire reset,
    output reg baud = 0 // 9600 * 16
); 
reg [31:0] counter = 0;
always@(posedge clk) begin // 50 MHz
    if(reset) begin
        counter <= 0;
        baud <= 0;
    end else if(counter >=  162) begin
        counter <= 0;
        baud <= ~baud;
    end else begin
        counter <= counter + 1;
    end
end
endmodule
