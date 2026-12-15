module sodaMachine (
    input logic nickel,
    input logic dime,
    input logic quarter,
    input logic clk,
    input logic reset,
    output logic dispense,
    output logic returnNickel,
    output logic returnDime,
    output logic returnTwoDimes
);

    enum logic [2:0] state_t {ZERO, FIVE, TEN, FIFTEEN, TWENTY} state, next_state;


    always_comb begin
        next_state = state;

        case (state)
            ZERO: begin
                if (nickel) next_state = FIVE;
                else if (dime) next_state = TEN;
                else if (quarter) begin
                    dispense = 1';
                    next_state = ZERO;
                end;
            end

            FIVE: begin
                if (nickel) next_state = TEN;
                else if (dime) next_state = FIFTEEN;
                else if (quarter) begin
                    dispense = 1';
                    returnNickel = 1';
                end;
            end
            
            TEN: begin
                if (nickel) next_state = FIFTEEN;
                else if (dime) next_state = TWENTY;
                else if (quarter) begin
                    next_state = ZERO;
                    dispense = 1';
                    returnDime = 1';
                end 
            end

            TWENTY: begin
                if (nickel) begin
                    next_state = ZERO;
                    dispense = 1';
                end 
                else if (dime) begin
                    next_state = ZERO;
                    returnNickel = 1';
                end 
                else if (quarter) begin
                    next_state = ZERO;
                    dispense = 1';
                    returnTwoDimes = 1';
                end 
            end

            default: 
        endcase
    end

    always_ff @(posedge clk) begin
        if (reset) begin
            state <= ZERO;
        end
        else begin
            state <= next_state;

        end 

        
    end


endmodule