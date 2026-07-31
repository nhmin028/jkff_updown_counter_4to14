module jkff_rst1 (
    input  wire clk,      
    input  wire rst_n,    
    input  wire J,
    input  wire K,
    output reg  Q
);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        Q <= 1'b1;
    else begin
        case ({J, K})
            2'b00: Q <= Q;      
            2'b01: Q <= 1'b0;   
            2'b10: Q <= 1'b1;   
            2'b11: Q <= ~Q;     
        endcase
    end
end

endmodule