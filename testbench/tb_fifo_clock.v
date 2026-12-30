`timescale 1ns/1ps

module tb_fifo_clock;

    reg wr_clk, rd_clk, rst_n;
    reg wr_en, rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full, empty;

    reg [7:0] expected [0:7];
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

             
             
            //READ OPERATION FASTER THEN WRITE AND BOTH ARE IN DIFFERENT PHASE//
            
    // Write clock: 50 MHz
    initial begin
        wr_clk = 0;
        forever #10 wr_clk = ~wr_clk;
    end

    // Read clock: 100 MHz
    initial begin
        rd_clk = 0;
        #3
        forever #5 rd_clk = ~rd_clk;
    end

    initial begin
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        din = 0;

        expected[0] = 8'h11;
        expected[1] = 8'h22;
        expected[2] = 8'h33;
        expected[3] = 8'h44;
        expected[4] = 8'h55;
        expected[5] = 8'h66;
        expected[6] = 8'h77;
        expected[7] = 8'h88;

        #20;
        rst_n = 1;

        // Write 8 data values
        @(negedge wr_clk);
        wr_en = 1;

        for (i = 0; i < 8; i = i + 1) begin
            din = expected[i];
            @(negedge wr_clk);
        end

        wr_en = 0;

        // wait for CDC synchronization 
        repeat (3) @(negedge rd_clk);

        if (full)
            $display("PASS: FIFO FULL");
        else
            $display("FAIL: FIFO FULL not detected");

        // Read all 8 data values
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge rd_clk);
            rd_en = 1;

            #1;
            if (!empty && dout === expected[i])
                $display("PASS: Data = %h", dout);
            else
                $display("FAIL: Expected = %h, Actual = %h",  expected[i], dout);

        end

        @(negedge rd_clk);
        rd_en = 0;

        if (empty)
            $display("PASS: FIFO EMPTY");
        else
            $display("FAIL: FIFO EMPTY not detected");

        $display("CLOCK FREQUENCY TEST COMPLETED");

        $finish;
    end

endmodule
