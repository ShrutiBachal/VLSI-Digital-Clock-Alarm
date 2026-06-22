//=====================================================
// alarm_comparator.v
// Alarm logic
//=====================================================

module alarm_comparator(

    input wire [4:0] current_hour,
    input wire [5:0] current_minute,

    input wire [4:0] alarm_hour,
    input wire [5:0] alarm_minute,

    input wire alarm_enable,

    output reg alarm_out
);

    always @(*)
    begin
        if(alarm_enable &&
           current_hour   == alarm_hour &&
           current_minute == alarm_minute)
        begin
            alarm_out = 1'b1;
        end
        else
        begin
            alarm_out = 1'b0;
        end
    end

endmodule