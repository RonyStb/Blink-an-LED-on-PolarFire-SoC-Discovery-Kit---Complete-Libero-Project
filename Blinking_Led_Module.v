module Blinking_Led_Module( 
    input wire clk,
    output reg led = 28'd0


 );

 
 reg [27:0] cnt=28'd0;
 
 always @(posedge clk) begin
    if (cnt == 28'd159999999) begin
        cnt <= 28'd0;
        led <= ~led;
    end else begin
        cnt <= cnt + 28'd1;
    end
end


endmodule