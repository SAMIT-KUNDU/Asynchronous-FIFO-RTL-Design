`timescale 1ns/1ps

module tb_fifo_boundary;

    reg wr_clk, rd_clk, rst_n;
    reg wr_en, rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full, empty;

    integer i;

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

    initial begin
        wr_clk = 0;
        forever #5 wr_clk = ~wr_clk;
    end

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
        // First write: Empty boundary
        @(negedge wr_clk);
        wr_en = 1;
        din = 8'h11;

       @(negedge wr_clk);
       wr_en = 0;

    // Allow write pointer synchronization
      repeat (3) @(negedge rd_clk);

      if (!empty)
        $display("PASS: Empty deasserted after first write");
      else
        $display("FAIL: Empty did not deassert");

        // Fill remaining locations
        for (i = 1; i < 8; i = i + 1) begin
            @(negedge wr_clk);
            wr_en = 1;
            din = i + 8'h11;
        end

        @(negedge wr_clk);
        wr_en = 0;

        // Allow pointer synchronization
        repeat (3) @(negedge wr_clk);

        // Full and pointer wrap check
        if (full && DUT.wbin == 4'b1000)
            $display("PASS: Full and pointer wrap-around");
        else
            $display("FAIL: Full or pointer wrap error");

        // Read one data
        repeat (3) @(negedge rd_clk);

        rd_en = 1;

        @(negedge rd_clk);
        rd_en = 0;

        // Allow read pointer synchronization
        repeat (3) @(negedge wr_clk);

        if (!full)
            $display("PASS: Full deasserted after read");
        else
            $display("FAIL: Full did not deassert");

        $display("BOUNDARY TEST COMPLETED");

        $finish;
    end

endmodule
