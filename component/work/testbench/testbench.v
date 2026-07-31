//////////////////////////////////////////////////////////////////////
// Created by SmartDesign Fri Jul 31 10:47:51 2026
// Version: 2025.1 2025.1.0.14
//////////////////////////////////////////////////////////////////////

`timescale 1ns / 100ps

// testbench
module testbench(
    // Outputs
    Q_0,
    Q_1,
    Q_2,
    Q_3
);

//--------------------------------------------------------------------
// Output
//--------------------------------------------------------------------
output Q_0;
output Q_1;
output Q_2;
output Q_3;
//--------------------------------------------------------------------
// Nets
//--------------------------------------------------------------------
wire   CLK_GEN_C0_0_CLK;
wire   Q_0_net_0;
wire   Q_1_net_0;
wire   Q_2_net_0;
wire   Q_3_net_0;
wire   RESET_GEN_C0_0_RESET;
wire   RESET_GEN_C1_0_RESET;
wire   Q_2_net_1;
wire   Q_0_net_1;
wire   Q_1_net_1;
wire   Q_3_net_1;
//--------------------------------------------------------------------
// Top level output port assignments
//--------------------------------------------------------------------
assign Q_2_net_1 = Q_2_net_0;
assign Q_2       = Q_2_net_1;
assign Q_0_net_1 = Q_0_net_0;
assign Q_0       = Q_0_net_1;
assign Q_1_net_1 = Q_1_net_0;
assign Q_1       = Q_1_net_1;
assign Q_3_net_1 = Q_3_net_0;
assign Q_3       = Q_3_net_1;
//--------------------------------------------------------------------
// Component instances
//--------------------------------------------------------------------
//--------CLK_GEN_C0
CLK_GEN_C0 CLK_GEN_C0_0(
        // Outputs
        .CLK ( CLK_GEN_C0_0_CLK ) 
        );

//--------main
main main_0(
        // Inputs
        .x_input ( RESET_GEN_C1_0_RESET ),
        .clk     ( CLK_GEN_C0_0_CLK ),
        .rst_n   ( RESET_GEN_C0_0_RESET ),
        // Outputs
        .Q_3     ( Q_3_net_0 ),
        .Q_0     ( Q_0_net_0 ),
        .Q_1     ( Q_1_net_0 ),
        .Q_2     ( Q_2_net_0 ) 
        );

//--------RESET_GEN_C0
RESET_GEN_C0 RESET_GEN_C0_0(
        // Outputs
        .RESET ( RESET_GEN_C0_0_RESET ) 
        );

//--------RESET_GEN_C1
RESET_GEN_C1 X_signal(
        // Outputs
        .RESET ( RESET_GEN_C1_0_RESET ) 
        );


endmodule
