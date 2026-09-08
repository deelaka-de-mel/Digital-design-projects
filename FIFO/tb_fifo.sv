module tb_fifo;
    localparam DATA_WIDTH = 8;
    localparam DEPTH = 8;

    logic clk;
    logic reset;
    logic wr_en;
    logic [DATA_WIDTH-1:0] wr_data;
    logic rd_en;
    logic [DATA_WIDTH-1:0] rd_data;
    logic full;
    logic empty;


    fifo #(
    .DATA_WIDTH(DATA_WIDTH),
    .DEPTH(DEPTH)
    ) dut(
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .wr_data(wr_data),
        .rd_en(rd_en),
        .rd_data(rd_data),
        .full(full),
        .empty(empty)
    );

    initial begin
       clk = 0;
       reset = 1;
       wr_en = 0;
       rd_en = 0;
       wr_data = 0;
       forever #5 clk = ~clk; // Clock period of 10 time units
    end

    initial begin
        // Reset the FIFO
        #10 reset = 0;

        // Write data to the FIFO
        for (int i = 0; i < DEPTH; i++) begin
            wr_en = 1;
            wr_data = i;
            @(posedge clk);
        end

        // Stop writing
        @(posedge clk);
        wr_en = 0;

        // Read data from the FIFO
        for (int i = 0; i < DEPTH; i++) begin
            rd_en = 1;
            @(posedge clk);
        end

        // Stop reading
        @(posedge clk);
        rd_en = 0;

        // Finish simulation
        #10 $finish;
    end


endmodule