//The width of a FIFO refers to the number of bits that can be stored in each entry or slot within the FIFO.
// It essentially defines how much data can be written or read in one operation.
//The depth of a FIFO refers to the total number of data entries it can hold

module fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH      = 8
)(
    input logic clk,
    input logic reset,
    input logic wr_en,
    input logic [DATA_WIDTH-1:0] wr_data,
    input logic rd_en,
    output logic [DATA_WIDTH-1:0] rd_data,
    output logic full,
    output logic empty
);
    localparam int N =$clog2(DEPTH) ;
    logic [$clog2(DEPTH):0] wr_ptr;
    logic [$clog2(DEPTH):0] rd_ptr;
    logic [DATA_WIDTH-1:0] memory [DEPTH-1:0];

    always_ff @(posedge clk) begin
        if (reset) begin
            wr_ptr <=0;
            rd_ptr <=0;
        end

        else begin

            if (wr_en & !full) begin
                memory[wr_ptr[N-1:0]] <= wr_data;
                wr_ptr <= wr_ptr +1;

            end

            if (rd_en & !empty) begin
            rd_data <= memory[rd_ptr[N-1:0]];
            rd_ptr <= rd_ptr +1;
            end

        end
        
    end

    always_comb begin 
        empty = (wr_ptr == rd_ptr);
        full = (wr_ptr[N-1:0] == rd_ptr[N-1:0]) && (wr_ptr[N] != rd_ptr[N]) ;

    end

endmodule