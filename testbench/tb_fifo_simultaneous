`timescale 1ns / 1ps

module tb_fifo_simultaneous;

    reg wr_clk, rd_clk;
    reg rst_n;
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

        #32;
        rst_n = 1;

        // Initial four writes
        for (i = 0; i < 4; i = i + 1) begin
            @(negedge wr_clk);
            wr_en = 1;
            din = 8'hA0 + i;
        end

        @(negedge wr_clk);
        wr_en = 0;

        // Wait until FIFO becomes non-empty
        wait (empty == 0);

        // Simultaneous Read and Write
        fork
            begin
                @(negedge wr_clk);
                wr_en = 1;

                for (i = 0; i < 6; i = i + 1) begin
                    din = 8'hB0 + i;
                    @(negedge wr_clk);
                end

                wr_en = 0;
            end

            begin
                @(negedge rd_clk);
                rd_en = 1;

                repeat (6) @(negedge rd_clk);

                rd_en = 0;
            end
        join
   // wait untill both simultaneous read and write operations are finished 
        #40;
        $finish;
    end

endmodule

