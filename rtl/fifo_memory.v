module fifo_memory #(
    parameter DATA_WIDTH = 8,
    parameter ADDR_WIDTH = 3,
    parameter DEPTH      = 8
)(
    input  wire                  wr_clk,
    input  wire                  wr_en,
    input  wire [ADDR_WIDTH-1:0] wr_addr,
    input  wire [DATA_WIDTH-1:0] wr_data,
    input  wire [ADDR_WIDTH-1:0] rd_addr,
    
    output wire [DATA_WIDTH-1:0] rd_data
);
  
 //  defining memory 
    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    // Write operation
    always @(posedge wr_clk) begin

        if (wr_en) begin
            mem[wr_addr] <= wr_data;
        end

    end

    // Asynchronous read operation
    assign rd_data = mem[rd_addr];

endmodule

