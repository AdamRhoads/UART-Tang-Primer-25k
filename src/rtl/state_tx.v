module state_tx (
    input wire clk,
    input wire rst,
    input wire tx_start,
    input wire [7:0] data,
    output reg tx_out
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
        end else if(tick_counter == 4'd15) begin
            bit_counter <= bit_counter + 1;
        end
        if(!rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end
    
    always @(*) begin
        next_state = state;
        tx_out = 1'b0;
        case(state)
            IDLE: begin
                tx_out = 1'b1;
                if(tx_start) begin
                    next_state = START;
                end 
            end
            START: begin
                    tx_out = 1'd0;
                    if(tick_counter == 4'd15) begin
                        next_state = DATA;
                    end
                   end
            DATA: begin
                    tx_out = (data >> bit_counter) & 1;
                    if(tick_counter == 4'd15 && bit_counter >= 7) begin
                        next_state = STOP;
                    end
            end
            STOP: begin
                    tx_out = 1'd1;
                    if(tick_counter == 4'd15) begin
                        next_state = IDLE;
                    end
            end
        endcase
    end
endmodule
