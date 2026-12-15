module tb_Bit_analyser;

    timeunit 1ns;
    timeprecision 1ps;

    localparam int N = 8;
    localparam int IDX_W = $clog2(N+1);


    logic [N-1 : 0] data_in;
    logic [IDX_W:0] ones_count;
    logic [IDX_W:0] first_one;
    logic [IDX_W:0] last_one;
    logic valid;
    logic is_power_of_two;

   initial begin

    // Test case 1
    data_in = 8'b00110101;

    #10;

    assert (ones_count == 4)
    else $error("incorrect ones_count");

    // Test case 2
    data_in = 8'b00000000;

    #10;

    assert (ones_count == 5)
    else $error("incorrect ones_count");

    data_in = 8'b00100000;

    #10;

    assert (ones_count == 5)
    else $error("incorrect ones_count");

    #10;

    $finish;

end
    

    Bit_analyser #(
        .N(N)
    ) dut (
        .data_in(data_in),
        .ones_count(ones_count),
        .first_one(first_one),
        .last_one(last_one),
        .valid(valid),
        .is_power_of_two(is_power_of_two)
    );

endmodule