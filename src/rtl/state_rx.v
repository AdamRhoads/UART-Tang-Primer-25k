module state_rx (
    input wire clk,
    input wire rst,
    input wire rx_in,
    output reg done = 0,
    output reg [7:0] data = 0
);
    localparam [1:0] IDLE = 2'd0,
                     START = 2'd1,
                     DATA = 2'd2,
                     STOP = 2'd3;
    reg [1:0] state = IDLE;
    reg [1:0] next_state;
    reg [3:0] bit_counter = 4'd0;
    reg [3:0] tick_counter = 0;
    
    always @(posedge clk) begin
        if(state != IDLE) begin
            tick_counter <= tick_counter + 1;
        end else tick_counter <= 0;
        if(state != DATA) begin
            bit_counter <= 0;
        end else if(tick_counter >= 4'd15) begin
            bit_counter <= bit_counter + 1;
        end
        if(!rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
        if(state == START) data <= 8'd0;
        if(state == DATA) begin
            if(tick_counter == 4'd7) begin
                data <= data | (rx_in << bit_counter); // LSB
            end
        end
        if(state == STOP) begin
            done <= tick_counter < 4'd14;
        end
    end

    always @(*) begin
        next_state = state;
        case(state)
            IDLE: begin
                if(rx_in == 1'b0) begin
                    next_state = START;
                end
            end
            START: begin
                if(tick_counter == 4'd15) begin
                    next_state <= DATA;
                end
            end
            DATA: begin
                if(bit_counter >= 7 && tick_counter >= 4'd15) next_state <= STOP;
            end
            STOP: begin
                if(tick_counter >= 4'd15) next_state <= IDLE;
            end
        endcase
    end
endmodule
