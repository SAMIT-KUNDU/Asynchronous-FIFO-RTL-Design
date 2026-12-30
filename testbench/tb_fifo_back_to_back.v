module tb_fifo_back_to_back;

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

    // Write clock: 10 ns
    initial begin
        wr_clk = 0;
        forever #5 wr_clk = ~wr_clk;
    end

    // Read clock: 14 ns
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

        // Back-to-back WRITE
        @(negedge wr_clk);

        wr_en = 1;

        for (i = 0; i < 8; i = i + 1) begin
            din = 8'hA0 + i;
            @(negedge wr_clk);
        end

        wr_en = 0;

        // Wait for pointer synchronisation
        repeat (3) @(negedge rd_clk);

        // Back-to-back READ
        rd_en = 1;

        repeat (8) @(negedge rd_clk);

        rd_en = 0;
        
        #30;
        $finish;
    end

endmodule
