module state_rx (
    input wire clk,
    input wire rst,
    input wire din,
    output reg detected
);
    localparam [1:0] IDLE = 2'd0,
                     START = 2'd1,
                     DATA = 2'd2,
                     STOP = 2'd3;

    reg [1:0] state, next_state;

    always @(posedge clk) begin
        if(!rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end
    
    always @(*) begin
        state = next_state;
        case(state)
            IDLE: begin
                    if (din)
                        next_state = START;
                  end

            START: begin
                    next_state = DATA;
                   end

            DATA: begin
                    next_state = STOP;
                  end

            STOP: begin
                    next_state = IDLE;
                  end
        endcase
    end
    
    always @(*) begin
        next_state = state;
        detected = 1'b0;
        case(state)
            IDLE: 
            START:
            DATA:
            STOP: