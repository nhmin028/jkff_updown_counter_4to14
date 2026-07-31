//////////////////////////////////////////////////////////////////////
// Created by SmartDesign Fri Jul 31 10:51:57 2026
// Version: 2025.1 2025.1.0.14
//////////////////////////////////////////////////////////////////////

`timescale 1ns / 100ps

// main
module main(
    // Inputs
    clk,
    rst_n,
    x_input,
    // Outputs
    Q_0,
    Q_1,
    Q_2,
    Q_3
);

//--------------------------------------------------------------------
// Input
//--------------------------------------------------------------------
input  clk;
input  rst_n;
input  x_input;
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
wire   AND2_0_Y;
wire   AND2_1_Y;
wire   AND3_0_0_Y;
wire   AND3_0_Y;
wire   chiatanso_0_clk_out;
wire   clk;
wire   NAND2_0_Y;
wire   NAND2_0_Y_0;
wire   NOR2_0_Y;
wire   NOR3_0_Y;
wire   NOR4_0_Y;
wire   NOR4_1_Y;
wire   OR2_0_0_0_Y;
wire   OR2_0_0_1_Y;
wire   OR2_0_0_Y;
wire   OR2_0_Y;
wire   OR3_0_Y;
wire   OR3_1_Y;
wire   Q_0_net_0;
wire   Q_1_net_0;
wire   Q_2_net_0;
wire   Q_3_net_0;
wire   rst_n;
wire   x_input;
wire   XOR2_0_Y;
wire   XOR2_1_Y;
wire   Q_3_net_1;
wire   Q_0_net_1;
wire   Q_1_net_1;
wire   Q_2_net_1;
//--------------------------------------------------------------------
// TiedOff Nets
//--------------------------------------------------------------------
wire   VCC_net;
//--------------------------------------------------------------------
// Constant assignments
//--------------------------------------------------------------------
assign VCC_net = 1'b1;
//--------------------------------------------------------------------
// Top level output port assignments
//--------------------------------------------------------------------
assign Q_3_net_1 = Q_3_net_0;
assign Q_3       = Q_3_net_1;
assign Q_0_net_1 = Q_0_net_0;
assign Q_0       = Q_0_net_1;
assign Q_1_net_1 = Q_1_net_0;
assign Q_1       = Q_1_net_1;
assign Q_2_net_1 = Q_2_net_0;
assign Q_2       = Q_2_net_1;
//--------------------------------------------------------------------
// Component instances
//--------------------------------------------------------------------
//--------AND2
AND2 AND2_0(
        // Inputs
        .A ( x_input ),
        .B ( Q_0_net_0 ),
        // Outputs
        .Y ( AND2_0_Y ) 
        );

//--------AND2
AND2 AND2_1(
        // Inputs
        .A ( Q_3_net_0 ),
        .B ( Q_2_net_0 ),
        // Outputs
        .Y ( AND2_1_Y ) 
        );

//--------AND3
AND3 AND3_0(
        // Inputs
        .A ( x_input ),
        .B ( Q_1_net_0 ),
        .C ( Q_0_net_0 ),
        // Outputs
        .Y ( AND3_0_Y ) 
        );

//--------AND3
AND3 AND3_0_0(
        // Inputs
        .A ( x_input ),
        .B ( Q_1_net_0 ),
        .C ( Q_2_net_0 ),
        // Outputs
        .Y ( AND3_0_0_Y ) 
        );

//--------chiatanso
chiatanso chiatanso_0(
        // Inputs
        .clk_in  ( clk ),
        .rst_n   ( rst_n ),
        // Outputs
        .clk_out ( chiatanso_0_clk_out ) 
        );

//--------jk_ff
jk_ff jk_ff_0(
        // Inputs
        .clk   ( chiatanso_0_clk_out ),
        .rst_n ( rst_n ),
        .J     ( OR3_1_Y ),
        .K     ( VCC_net ),
        // Outputs
        .Q     ( Q_0_net_0 ) 
        );

//--------jk_ff
jk_ff jk_ff_0_0(
        // Inputs
        .clk   ( chiatanso_0_clk_out ),
        .rst_n ( rst_n ),
        .J     ( OR2_0_0_1_Y ),
        .K     ( OR3_0_Y ),
        // Outputs
        .Q     ( Q_1_net_0 ) 
        );

//--------jk_ff
jk_ff jk_ff_0_0_0(
        // Inputs
        .clk   ( chiatanso_0_clk_out ),
        .rst_n ( rst_n ),
        .J     ( OR2_0_Y ),
        .K     ( OR2_0_0_Y ),
        // Outputs
        .Q     ( Q_3_net_0 ) 
        );

//--------jkff_rst1
jkff_rst1 jkff_rst1_0(
        // Inputs
        .clk   ( chiatanso_0_clk_out ),
        .rst_n ( rst_n ),
        .J     ( OR2_0_Y ),
        .K     ( OR2_0_0_0_Y ),
        // Outputs
        .Q     ( Q_2_net_0 ) 
        );

//--------NAND2
NAND2 NAND2_0(
        // Inputs
        .A ( Q_2_net_0 ),
        .B ( Q_2_net_0 ),
        // Outputs
        .Y ( NAND2_0_Y_0 ) 
        );

//--------NOR2
NOR2 NOR2_0(
        // Inputs
        .A ( x_input ),
        .B ( Q_0_net_0 ),
        // Outputs
        .Y ( NOR2_0_Y ) 
        );

//--------NOR3
NOR3 NOR3_0(
        // Inputs
        .A ( x_input ),
        .B ( Q_0_net_0 ),
        .C ( Q_1_net_0 ),
        // Outputs
        .Y ( NOR3_0_Y ) 
        );

//--------NOR4
NOR4 NOR4_0(
        // Inputs
        .A ( x_input ),
        .B ( Q_1_net_0 ),
        .C ( Q_0_net_0 ),
        .D ( NAND2_0_Y ),
        // Outputs
        .Y ( NOR4_0_Y ) 
        );

//--------NOR4
NOR4 NOR4_1(
        // Inputs
        .A ( x_input ),
        .B ( Q_0_net_0 ),
        .C ( Q_1_net_0 ),
        .D ( Q_2_net_0 ),
        // Outputs
        .Y ( NOR4_1_Y ) 
        );

//--------OR2
OR2 OR2_0(
        // Inputs
        .A ( NOR3_0_Y ),
        .B ( AND3_0_Y ),
        // Outputs
        .Y ( OR2_0_Y ) 
        );

//--------OR2
OR2 OR2_0_0(
        // Inputs
        .A ( AND3_0_0_Y ),
        .B ( NOR4_1_Y ),
        // Outputs
        .Y ( OR2_0_0_Y ) 
        );

//--------OR2
OR2 OR2_0_0_0(
        // Inputs
        .A ( AND3_0_Y ),
        .B ( NOR4_0_Y ),
        // Outputs
        .Y ( OR2_0_0_0_Y ) 
        );

//--------OR2
OR2 OR2_0_0_1(
        // Inputs
        .A ( NOR2_0_Y ),
        .B ( AND2_0_Y ),
        // Outputs
        .Y ( OR2_0_0_1_Y ) 
        );

//--------OR3
OR3 OR3_0(
        // Inputs
        .A ( NOR2_0_Y ),
        .B ( AND2_0_Y ),
        .C ( AND2_1_Y ),
        // Outputs
        .Y ( OR3_0_Y ) 
        );

//--------OR3
OR3 OR3_1(
        // Inputs
        .A ( XOR2_0_Y ),
        .B ( XOR2_1_Y ),
        .C ( NAND2_0_Y_0 ),
        // Outputs
        .Y ( OR3_1_Y ) 
        );

//--------NAND2
NAND2 q3_bu(
        // Inputs
        .A ( Q_3_net_0 ),
        .B ( Q_3_net_0 ),
        // Outputs
        .Y ( NAND2_0_Y ) 
        );

//--------XOR2
XOR2 XOR2_0(
        // Inputs
        .A ( x_input ),
        .B ( Q_1_net_0 ),
        // Outputs
        .Y ( XOR2_0_Y ) 
        );

//--------XOR2
XOR2 XOR2_1(
        // Inputs
        .A ( x_input ),
        .B ( Q_3_net_0 ),
        // Outputs
        .Y ( XOR2_1_Y ) 
        );


endmodule
