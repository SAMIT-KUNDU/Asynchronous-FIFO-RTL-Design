module synchronizer #(
    parameter WIDTH = 4
)(
    input  wire             clk,
    input  wire             rst_n,
    input  wire [WIDTH-1:0] async_in,
    output wire [WIDTH-1:0] sync_out
);

    // First and second synchronizer stages

    reg [WIDTH-1:0] sync_stage1;

    reg [WIDTH-1:0] sync_stage2;

    // Two-stage synchronizer
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync_stage1 <= {WIDTH{1'b0}};
            sync_stage2 <= {WIDTH{1'b0}};
        end
        else begin
            sync_stage1 <= async_in;
            sync_stage2 <= sync_stage1;
        end
    end

    // Only second-stage output is exposed
    assign sync_out = sync_stage2;

endmodule
