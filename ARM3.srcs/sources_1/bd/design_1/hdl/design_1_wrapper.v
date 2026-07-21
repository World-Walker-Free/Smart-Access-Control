//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
//Date        : Thu Jul  9 10:45:34 2026
//Host        : akr running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (GPIO_0_tri_o,
    SWCLKTCK_0,
    UART_0_rxd,
    UART_0_txd,
    clk_in1_0,
    ext_reset_in_0,
    swd_io_0,
    vga_b_0,
    vga_g_0,
    vga_hs_0,
    vga_r_0,
    vga_vs_0);
  output [3:0]GPIO_0_tri_o;
  input SWCLKTCK_0;
  input UART_0_rxd;
  output UART_0_txd;
  input clk_in1_0;
  input ext_reset_in_0;
  inout swd_io_0;
  output [3:0]vga_b_0;
  output [3:0]vga_g_0;
  output vga_hs_0;
  output [3:0]vga_r_0;
  output vga_vs_0;

  wire [3:0]GPIO_0_tri_o;
  wire SWCLKTCK_0;
  wire UART_0_rxd;
  wire UART_0_txd;
  wire clk_in1_0;
  wire ext_reset_in_0;
  wire swd_io_0;
  wire [3:0]vga_b_0;
  wire [3:0]vga_g_0;
  wire vga_hs_0;
  wire [3:0]vga_r_0;
  wire vga_vs_0;

  design_1 design_1_i
       (.GPIO_0_tri_o(GPIO_0_tri_o),
        .SWCLKTCK_0(SWCLKTCK_0),
        .UART_0_rxd(UART_0_rxd),
        .UART_0_txd(UART_0_txd),
        .clk_in1_0(clk_in1_0),
        .ext_reset_in_0(ext_reset_in_0),
        .swd_io_0(swd_io_0),
        .vga_b_0(vga_b_0),
        .vga_g_0(vga_g_0),
        .vga_hs_0(vga_hs_0),
        .vga_r_0(vga_r_0),
        .vga_vs_0(vga_vs_0));
endmodule
