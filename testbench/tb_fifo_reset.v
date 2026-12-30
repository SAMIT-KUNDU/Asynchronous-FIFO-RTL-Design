`timescale 1ns/1ps

module tb_fifo_reset;

    reg wr_clk;
    reg rd_clk;
    reg rst_n;

    reg wr_en;
    reg rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full;
    wire empty;

    // DUT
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

    initial begin

        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        din = 0;

        #20;
        rst_n = 1;

        // Write four data values
        @(negedge wr_clk);
        wr_en = 1;
        din = 8'hA1;

        @(negedge wr_clk);
        din = 8'hB2;

        @(negedge wr_clk);
        din = 8'hC3;

        @(negedge wr_clk);
        din = 8'hD4;

        @(negedge wr_clk);
        wr_en = 0;

        // Allow CDC synchronization
        repeat (3) @(negedge rd_clk);

        // Check FIFO is not empty
        if (empty == 0)
            $display("PASS: Data stored before reset");
        else
            $display("FAIL: FIFO unexpectedly empty");

        // Apply reset during operation
        #3;
        rst_n = 0;

        #20;

        // Check reset status
        if (full == 0 && empty == 1)
            $display("PASS: FIFO flags reset correctly");
        else
            $display("FAIL: FIFO flags reset incorrectly");

        // Release reset
        rst_n = 1;

        repeat (2) @(negedge wr_clk);
        repeat (2) @(negedge rd_clk);

        // Test FIFO operation after reset
        @(negedge wr_clk);
        wr_en = 1;
        din = 8'h55;

        @(negedge wr_clk);
        wr_en = 0;

        repeat (3) @(negedge rd_clk);

        @(negedge rd_clk);
        rd_en = 1;

        @(negedge rd_clk);
        rd_en = 0;

        #20;

        $display("RESET TEST COMPLETED");

        $finish;

    end

endmodule
