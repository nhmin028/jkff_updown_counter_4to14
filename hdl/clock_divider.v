module chiatanso (
    input wire clk_in,
    input wire rst_n,
    output reg clk_out
);

    reg [25:0] counter;

    always @(posedge clk_in or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 26'd0;
            clk_out <= 1'b0;
        end 
        else if (counter == 26'd24_999_999) begin 
            counter <= 26'd0;
            clk_out <= ~clk_out;
        end 
        else begin
            counter <= counter + 1'b1;
        end
    end

endmodule