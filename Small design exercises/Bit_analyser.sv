module Bit_analyser #(
    parameter int N = 8,
    localparam int IDX_W = $clog2(N+1)
)(
    input logic [N-1 : 0] data_in,
    output logic [IDX_W:0] ones_count,
    output logic [IDX_W:0] first_one,
    output logic [IDX_W:0] last_one,
    output logic valid,
    output logic is_power_of_two
);

    always_comb begin
        last_one = '0;
        first_one = '0;
        ones_count = '0;
        valid = 0;
        for (int i=0 ; i < N ; i++) begin
            if (data_in[i]) begin
                last_one = (IDX_W)'(i);
                valid = 1'b1;
                ones_count = ones_count + 1;
            end 
        end

        for (int j = N-1; j>=0 ; j--) begin
            if (data_in[j]) first_one = (IDX_W)'(j);
        end

    end

    always_comb begin
        
    end

    assign is_power_of_two = (ones_count == 1);


endmodule