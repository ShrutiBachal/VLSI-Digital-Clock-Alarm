//=====================================================
// clock_divider.v
// Generates 1-second tick from FPGA clock
//=====================================================

module clock_divider #(
    parameter CLK_FREQ = 50_000_000
)(
    input  wire clk,
    input  wire reset,
    output reg  tick_1hz
);

    reg [31:0] count;

    always @(posedge clk or posedge reset)
    begin
        if(reset)
        begin
            count    <= 0;
            tick_1hz <= 0;
        end
        else
        begin
            if(count == CLK_FREQ-1)
            begin
                count    <= 0;
                tick_1hz <= 1'b1;
            end
            else
            begin
                count    <= count + 1;
                tick_1hz <= 1'b0;
            end
        end
    end

endmodule