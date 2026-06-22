//=====================================================
// seconds_counter.v
// Counts from 0 to 59
//=====================================================

module seconds_counter(
    input  wire clk,
    input  wire reset,
    input  wire tick_1hz,

    output reg [5:0] seconds,
    output reg minute_tick
);

    always @(posedge clk or posedge reset)
    begin
        if(reset)
        begin
            seconds     <= 0;
            minute_tick <= 0;
        end
        else
        begin
            minute_tick <= 0;

            if(tick_1hz)
            begin
                if(seconds == 59)
                begin
                    seconds     <= 0;
                    minute_tick <= 1;
                end
                else
                begin
                    seconds <= seconds + 1;
                end
            end
        end
    end

endmodule