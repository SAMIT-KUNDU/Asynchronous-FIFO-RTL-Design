`timescale 1ns/1ps

module tb_synchronizer;

    reg clk;
    reg rst_n;
    reg [3:0] async_in;

    wire [3:0] sync_out;

    // DUT
    synchronizer #(
        .WIDTH(4)
    ) DUT (
        .clk(clk),
        .rst_n(rst_n),
        .async_in(async_in),
        .sync_out(sync_out)
    );

    // Clock generation: 10 ns period
        always #5 clk = ~clk;
    

    // Input stimulus
    initial begin
        clk=0;
        rst_n = 0;
        async_in = 4'b0000;

        #12;
        rst_n = 1;

        #8;
        async_in = 4'b0001;

        #20;
        async_in = 4'b0011;

        #20;
        async_in = 4'b0110;

        #20;
        async_in = 4'b1100;

        #30;
        $finish;
    end

endmodule

