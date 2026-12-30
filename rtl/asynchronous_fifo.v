module asynchronous_fifo #(
    parameter DATA_WIDTH = 8,
    parameter ADDR_WIDTH = 3,
    parameter DEPTH      = 8
)(
    input  wire                  wr_clk,
    input  wire                  rd_clk,
    input  wire                  rst_n,
    input  wire                  wr_en,
    input  wire                  rd_en,
    input  wire [DATA_WIDTH-1:0] din,
    output wire [DATA_WIDTH-1:0] dout,
    output wire                  full,
    output wire                  empty
);

    localparam PTR_WIDTH = ADDR_WIDTH + 1;

                               // Write domain//
    reg [PTR_WIDTH-1:0] wbin, wgray;
    reg [PTR_WIDTH-1:0] wbin_next, wgray_next;

    reg wfull, wfull_next;

    wire [PTR_WIDTH-1:0] wq2_rgray;

    assign full = wfull;

    always @(*) begin
        wbin_next = wbin;

        if (wr_en && !wfull)
            wbin_next = wbin + 1'b1;

        wgray_next = (wbin_next >> 1) ^ wbin_next;

        wfull_next = (wgray_next == {~wq2_rgray[PTR_WIDTH-1:PTR_WIDTH-2], wq2_rgray[PTR_WIDTH-3:0]});
    end

    always @(posedge wr_clk or negedge rst_n) begin
        if (!rst_n) begin
            wbin  <= {PTR_WIDTH{1'b0}};
            wgray <= {PTR_WIDTH{1'b0}};
            wfull <= 1'b0;
        end
        else begin
            wbin  <= wbin_next;
            wgray <= wgray_next;
            wfull <= wfull_next;
        end
    end

                               // Read domain //
    reg [PTR_WIDTH-1:0] rbin, rgray;
    reg [PTR_WIDTH-1:0] rbin_next, rgray_next;

    reg rempty, rempty_next;

    wire [PTR_WIDTH-1:0] rq2_wgray;

    assign empty = rempty;

    always @(*) begin
        rbin_next = rbin;

        if (rd_en && !rempty)
            rbin_next = rbin + 1'b1;

        rgray_next = (rbin_next >> 1) ^ rbin_next;

        rempty_next = (rgray_next == rq2_wgray);
    end

    always @(posedge rd_clk or negedge rst_n) begin
        if (!rst_n) begin
            rbin   <= {PTR_WIDTH{1'b0}};
            rgray  <= {PTR_WIDTH{1'b0}};
            rempty <= 1'b1;
        end
        else begin
            rbin   <= rbin_next;
            rgray  <= rgray_next;
            rempty <= rempty_next;
        end
    end

    // Pointer synchronizers
    synchronizer #(
        .WIDTH(PTR_WIDTH)
    ) sync_w2r (
        .clk(rd_clk),
        .rst_n(rst_n),
        .async_in(wgray),
        .sync_out(rq2_wgray)
    );

    synchronizer #(
        .WIDTH(PTR_WIDTH)
    ) sync_r2w (
        .clk(wr_clk),
        .rst_n(rst_n),
        .async_in(rgray),
        .sync_out(wq2_rgray)
    );

    // Memory control
    wire mem_wr_en;

    assign mem_wr_en = wr_en && !wfull;

    fifo_memory #(
        .DATA_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH),
        .DEPTH(DEPTH)
    ) FIFO_MEM (
        .wr_clk(wr_clk),
        .wr_en(mem_wr_en),
        .wr_addr(wbin[ADDR_WIDTH-1:0]),
        .wr_data(din),
        .rd_addr(rbin[ADDR_WIDTH-1:0]),
        .rd_data(dout)
    );

endmodule
