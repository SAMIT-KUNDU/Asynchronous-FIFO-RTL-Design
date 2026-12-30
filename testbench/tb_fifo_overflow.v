`timescale 1ns / 1ps

module tb_fifo_overflow;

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

    // Overflow test
    initial begin

        // Initialisation
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        din = 8'h00;

        // Reset
        #32;
        rst_n = 1;

        // Write 8 data into FIFO
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge wr_clk);
            wr_en = 1;
            din = 8'hA0 + i;
        end

        // Stop normal write requests
        @(negedge wr_clk);
        wr_en = 0;

        // Wait until FIFO becomes Full
        wait (full == 1'b1);

        // Attempt 9th write
        @(negedge wr_clk);
        wr_en = 1;
        din = 8'hA8;

        // Observe the attempted write
        @(posedge wr_clk);
        #1;

        // Stop write request
        @(negedge wr_clk);
        wr_en = 0;

        // Finish simulation
        #30;
        $finish;

    end

endmodule

