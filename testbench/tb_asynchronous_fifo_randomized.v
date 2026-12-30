`timescale 1ns/1ps

module tb_asynchronous_fifo_randomized;

    
    // 1. DUT SIGNAL DECLARATIONS //
    reg wr_clk, rd_clk;
    reg rst_n;

    reg wr_en, rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full, empty;

 
    // 2. REFERENCE MODEL DECLARATIONS
    
    reg [7:0] expected_mem [0:7];
    reg [2:0] model_wptr;
    reg [2:0] model_rptr;


    //3. VERIFICATION COUNTERS

    integer pass_count;
    integer fail_count;
   
    integer accepted_write_count;
    integer accepted_read_count;
   
    integer blocked_write_count;
    integer blocked_read_count;

    integer wr_seed;
    integer rd_seed;

    integer wr_i;
    integer rd_i;

    reg wr_done;
    reg rd_done;


    // 4. DUT INSTANTIATION
    

    asynchronous_fifo #(
        .DATA_WIDTH(8),
        .ADDR_WIDTH(3),
        .DEPTH(8)
    ) DUT (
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


    // 5. WRITE CLOCK GENERATION
    // Period = 10 ns
   
    initial begin

        wr_clk = 0;

        forever #5 wr_clk = ~wr_clk;

    end


    // 6. READ CLOCK GENERATION
    // Period = 14 ns

    initial begin

        rd_clk = 0;

        forever #7 rd_clk = ~rd_clk;

    end


    //7. RESET INITIALIZATION

    initial begin

        rst_n = 0;

        wr_en = 0;
        rd_en = 0;

        din = 0;

        wr_done = 0;
        rd_done = 0;

        #32;

        rst_n = 1;

    end

    // 8. RANDOM WRITE STIMULUS
   
    initial begin

        wr_done = 0;

        wr_seed = 123;

        wait (rst_n == 1);

        for (wr_i = 0; wr_i < 100; wr_i = wr_i + 1) begin

            @(negedge wr_clk);

            // 65% probability of Write request

            wr_en = (($random(wr_seed) & 32'h7fffffff)% 100 < 65);

            // Random 8-bit input data

            din = $random(wr_seed);

        end

        @(negedge wr_clk);

        wr_en = 0;

        wr_done = 1;

    end


    // 9. RANDOM READ STIMULUS

    initial begin

        rd_done = 0;

        rd_seed = 456;

        wait (rst_n == 1);

        for (rd_i = 0; rd_i < 100;rd_i = rd_i + 1) begin

            @(negedge rd_clk);

            // 65% probability of Read request

            rd_en =(($random(rd_seed) & 32'h7fffffff) % 100 < 65);

        end

        @(negedge rd_clk);

        rd_en = 0;

        // Wait until all Write requests are finished

        wait (wr_done == 1);

        // Allow synchronized pointer to settle

        repeat (3) @(negedge rd_clk);

        // Drain remaining FIFO data for scoreboard verification

        rd_en = 1;

        while (!empty) begin

            @(negedge rd_clk);

        end

        rd_en = 0;

        rd_done = 1;

    end


    // 10. SCOREBOARD WRITE MONITOR

    always @(posedge wr_clk or negedge rst_n) begin

        if (!rst_n) begin

            model_wptr <= 0;

            accepted_write_count = 0;
            blocked_write_count = 0;

        end

        else if (wr_en && !full) begin

            // Store accepted Write data in reference model

            expected_mem[model_wptr] <= din;

            $display( "MODEL WRITE: Time=%0t Data=%h Address=%0d", $time, din, model_wptr);

            model_wptr <= model_wptr + 1'b1;

            accepted_write_count = accepted_write_count + 1;

        end

        else if (wr_en && full) begin

            // Write rejected because FIFO is Full

            blocked_write_count = blocked_write_count + 1;

            $display(  "WRITE BLOCKED: Time=%0t FIFO FULL Data=%h",$time, din);
 end

    end


    // 11. SCOREBOARD READ MONITOR
    

    always @(posedge rd_clk or negedge rst_n) begin

        if (!rst_n) begin

            model_rptr <= 0;

            pass_count = 0;
            fail_count = 0;

            accepted_read_count = 0;
            blocked_read_count = 0;

        end

        else if (rd_en && !empty) begin

            // Compare actual data with expected data

            if (dout !== expected_mem[model_rptr]) begin

                $display("FAIL: Time=%0t Expected=%h Actual=%h Address=%0d", $time,expected_mem[model_rptr],dout, model_rptr);

                fail_count = fail_count + 1;

            end

            else begin

                $display( "PASS: Time=%0t Data=%h Address=%0d", $time, dout, model_rptr);

                pass_count = pass_count + 1;

            end

            model_rptr <= model_rptr + 1'b1;

            accepted_read_count =accepted_read_count + 1;

        end

        else if (rd_en && empty) begin

            // Read rejected because FIFO is Empty

            blocked_read_count =blocked_read_count + 1;

            $display( "READ BLOCKED: Time=%0t FIFO EMPTY", $time);

     end
end


    // 12. FINAL VERIFICATION REPORT
   

    initial begin

        wait (wr_done && rd_done);

        #1;

        $display("\n");

        $display("####### FIFO VERIFICATION REPORT ########  ");
        

        $display("Accepted Writes = %0d",accepted_write_count);

        $display("Accepted Reads  = %0d",  accepted_read_count);

        $display("Blocked Writes  = %0d",blocked_write_count);

        $display("Blocked Reads   = %0d", blocked_read_count);

        $display( "PASS COUNT = %0d", pass_count);

        $display("FAIL COUNT  = %0d",fail_count);

        $display("------------------------------------");

        if (fail_count != 0) begin

            $display("FIFO VERIFICATION FAILED");

        end

        else if (accepted_write_count !=accepted_read_count) begin

            $display("VERIFICATION INCOMPLETE: DATA COUNT MISMATCH");

        end

        else if (blocked_write_count == 0 || blocked_read_count == 0) begin

            $display("VERIFICATION INCOMPLETE: BLOCKED CASE NOT COVERED");

        end

        else begin

            $display("FIFO VERIFICATION PASSED");

        end

        $display("---------------------------");

        $finish;

    end
    
endmodule
