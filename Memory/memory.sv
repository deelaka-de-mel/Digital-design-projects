module memory#(
    parammeter int ADDR_W = 3
    parameter int DATA_W = 16
)(
    input logic  clk,
    input logic [7:0] addr,
    input logic [DATA_W-1:0] wdata,
    input logic w_en,
    output logic [DATA_W-1:0] rdata
);
    logic [DATA_W-1:0] mem [0:2**ADDR_W];
    logic [ADDR_W-1:0] addr_short;

    always_comb begin
        addr_short = addr[ADDR_W-1:0];
    end

    always_ff @(posedge clk) begin
        if (w_en) mem[addr_short] <= wdata;
    end

    assign rdata = mem[addr_short]

endmodule