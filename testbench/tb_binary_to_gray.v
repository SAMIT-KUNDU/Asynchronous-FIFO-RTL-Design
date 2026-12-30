`timescale 1ns/1ps

module tb_binary_to_gray;

    reg  [3:0] binary;
    wire [3:0] gray;

    integer i;

    binary_to_gray #(
        .PTR_WIDTH(4)
    ) DUT (
        .binary(binary),
        .gray(gray)
    );

    initial begin

        $display("Binary | Gray");

        for (i = 0; i < 16; i = i + 1) begin

            binary = i;

            #10;

            $display("%b | %b", binary, gray);

        end

        $finish;

    end

endmodule
