`timescale 1ns / 1ps

module tb_fifo_underflow;

    reg wr_clk;
    reg rd_clk;
    reg rst_n;
    reg wr_en;
    reg rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full;
    wire empty;

    integer i;

    // DUT instantiation
    asynchronous_fifo DUT (
        .wr_clk(wr_clk),
        .rd_clk(rd_clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    // Write clock: 10 ns period
    initial begin
        wr_clk = 0;
        forever #5 wr_clk = ~wr_clk;
    end

    // Read clock: 14 ns period
    initial begin
        rd_clk = 0;
        forever #7 rd_clk = ~rd_clk;
    end

    // Underflow test
    initial begin

        // Initialisation
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        din = 8'h00;

        // Reset
        #32;
        rst_n = 1;

        // Wait for reset release
        repeat (2) @(negedge rd_clk);

        // FIFO should be Empty
        // Attempt Read while Empty
        rd_en = 1;

        // Keep Read request active for 5 clock cycles
        repeat (5) @(negedge rd_clk);

        // Stop Read request
        rd_en = 0;

        #20;
        $finish;

    end

endmodule
