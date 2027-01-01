module counter(
    input wire clk,
    input wire rst, //active low reset
    input wire en,
    input wire up_down, // 1-up , 0-down
    output reg [3:0]count 
);

always @(posedge clk)
begin
    if (!rst)
        count <= 4'd0;
    else if (en)
        begin
            if (up_down)
                count <= count + 4'd1;
            else
                count <= count - 4'd1;
        end
end
endmodule