`timescale 1ns/1ps

module tb_fifo_memory;

    reg wr_clk;
    reg wr_en;
    reg [2:0] wr_addr;
    reg [7:0] wr_data;
    reg [2:0] rd_addr;

    wire [7:0] rd_data;

    integer i;

    // DUT instantiation
    fifo_memory #(
        .DATA_WIDTH(8),
        .ADDR_WIDTH(3),
        .DEPTH(8)
    ) DUT (
        .wr_clk(wr_clk),
        .wr_en(wr_en),
        .wr_addr(wr_addr),
        .wr_data(wr_data),
        .rd_addr(rd_addr),
        .rd_data(rd_data)
    );

    // Clock generation
        always #5 wr_clk = ~wr_clk;

    // Write and Read operation
    initial begin
        wr_clk  = 0;
        wr_en   = 0;
        wr_addr = 0;
        wr_data = 0;
        rd_addr = 0;

        // Write data into memory
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge wr_clk);
            wr_en   = 1;
            wr_addr = i;
            wr_data = i * 10;
        end

        // Disable write operation
        @(negedge wr_clk);
        wr_en = 0;

        // Read data from memory
        for (i = 0; i < 8; i = i + 1) begin
            rd_addr = i;
            #10;
        end

        #10;
        $finish;

    end

endmodule
