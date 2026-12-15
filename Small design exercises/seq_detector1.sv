// 1011 overlapping detector
module seq_detector1(
    input logic valid,
    input logic data_in,
    input logic clk,
    input logic rst,
    output logic done
);

    typedef enum logic [2:0] {
        IDLE,
        A,
        B,
        C,
        D
    } state_t;

    state_t state, next_state;

    always_ff @(posedge clk) begin
        if (rst) state <= IDLE;
        else begin
            state <= next_state;
        end 
    end

    always_comb begin
        next_state = state; //default values
        done= 0;

        case (state)
            IDLE: begin
                
                if (valid) begin
                    next_state = data_in? A : IDLE;
                end
                else next_state = IDLE;
            end 

            A: begin

                if (valid) begin
                    next_state = data_in? A: B;
                end
                else  next_state = A;
            end

            B : begin

                if (valid) begin
                    next_state = data_in? C: IDLE;
                end
                else  next_state = B;
            end

            C: begin

                if (valid) begin
                    next_state = data_in? D: B;
                end
                else  next_state = C; 
            end

            D: begin
                done = 1;
                if (valid) begin
                    next_state = data_in? A : B;
                end
                else begin
                    next_state = D;
                    
                end 
            end
        endcase

    end

endmodule
