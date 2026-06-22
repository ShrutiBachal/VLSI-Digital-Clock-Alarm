//=====================================================
// hours_counter.v
// Counts from 0 to 23
//=====================================================

module hours_counter(

    input  wire clk,
    input  wire reset,
    input  wire hour_tick,

    output reg [4:0] hours
);

    always @(posedge clk or posedge reset)
    begin
        if(reset)
        begin
            hours <= 0;
        end
        else
        begin
            if(hour_tick)
            begin
                if(hours == 23)
                    hours <= 0;
                else
                    hours <= hours + 1;
            end
        end
    end

endmodule