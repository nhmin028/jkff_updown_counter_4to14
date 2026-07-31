module chiatan_simulation (
    input wire clk_in,
    input wire rst_n,
    output reg clk_out
);

    // Thu nh? thanh ghi xu?ng 4 bit [3:0] vì ch? d?m t?i 4
    reg [3:0] counter;

    always @(posedge clk_in or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 4'd0;
            clk_out <= 1'b0;
        end 
        else if (counter == 4'd4) begin 
            counter <= 4'd0;
            clk_out <= ~clk_out;
        end 
        else begin
            counter <= counter + 1'b1;
        end
    end

endmodule