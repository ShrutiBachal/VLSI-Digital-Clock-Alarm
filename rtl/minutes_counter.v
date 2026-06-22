//=====================================================
// minutes_counter.v
// Counts from 0 to 59
//=====================================================

module minutes_counter(

    input  wire clk,
    input  wire reset,
    input  wire minute_tick,

    output reg [5:0] minutes,
    output reg hour_tick
);

    always @(posedge clk or posedge reset)
    begin
        if(reset)
        begin
            minutes   <= 0;
            hour_tick <= 0;
        end
        else
        begin
            hour_tick <= 0;

            if(minute_tick)
            begin
                if(minutes == 59)
                begin
                    minutes   <= 0;
                    hour_tick <= 1;
                end
                else
                begin
                    minutes <= minutes + 1;
                end
            end
        end
    end

endmodule