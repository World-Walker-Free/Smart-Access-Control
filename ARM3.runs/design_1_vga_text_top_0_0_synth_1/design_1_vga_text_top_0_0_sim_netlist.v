// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Thu Jul  9 10:46:11 2026
// Host        : akr running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_vga_text_top_0_0_sim_netlist.v
// Design      : design_1_vga_text_top_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_vga_text_top_0_0,vga_text_top,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "vga_text_top,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    rst,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    vga_r,
    vga_g,
    vga_b,
    vga_hs,
    vga_vs);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET rst, FREQ_HZ 50000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWADDR" *) input [31:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWVALID" *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWREADY" *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WDATA" *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WVALID" *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WREADY" *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BRESP" *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BVALID" *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BREADY" *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARADDR" *) input [31:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 0, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input s_axi_rready;
  output [3:0]vga_r;
  output [3:0]vga_g;
  output [3:0]vga_b;
  output vga_hs;
  output vga_vs;

  wire \<const0> ;
  wire \<const1> ;
  wire clk;
  wire rst;
  wire [31:0]s_axi_araddr;
  wire [31:0]s_axi_awaddr;
  wire [1:0]\^s_axi_rdata ;
  wire [31:0]s_axi_wdata;
  wire s_axi_wvalid;
  wire [1:0]\^vga_b ;
  wire [3:1]\^vga_g ;
  wire vga_hs;
  wire [1:0]\^vga_r ;
  wire vga_vs;

  assign s_axi_arready = \<const1> ;
  assign s_axi_awready = \<const1> ;
  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_bvalid = \<const1> ;
  assign s_axi_rdata[31] = \<const0> ;
  assign s_axi_rdata[30] = \<const0> ;
  assign s_axi_rdata[29] = \<const0> ;
  assign s_axi_rdata[28] = \<const0> ;
  assign s_axi_rdata[27] = \<const0> ;
  assign s_axi_rdata[26] = \<const0> ;
  assign s_axi_rdata[25] = \<const0> ;
  assign s_axi_rdata[24] = \<const0> ;
  assign s_axi_rdata[23] = \<const0> ;
  assign s_axi_rdata[22] = \<const0> ;
  assign s_axi_rdata[21] = \<const0> ;
  assign s_axi_rdata[20] = \<const0> ;
  assign s_axi_rdata[19] = \<const0> ;
  assign s_axi_rdata[18] = \<const0> ;
  assign s_axi_rdata[17] = \<const0> ;
  assign s_axi_rdata[16] = \<const0> ;
  assign s_axi_rdata[15] = \<const0> ;
  assign s_axi_rdata[14] = \<const0> ;
  assign s_axi_rdata[13] = \<const0> ;
  assign s_axi_rdata[12] = \<const0> ;
  assign s_axi_rdata[11] = \<const0> ;
  assign s_axi_rdata[10] = \<const0> ;
  assign s_axi_rdata[9] = \<const0> ;
  assign s_axi_rdata[8] = \<const0> ;
  assign s_axi_rdata[7] = \<const0> ;
  assign s_axi_rdata[6] = \<const0> ;
  assign s_axi_rdata[5] = \<const0> ;
  assign s_axi_rdata[4] = \<const0> ;
  assign s_axi_rdata[3] = \<const0> ;
  assign s_axi_rdata[2] = \<const0> ;
  assign s_axi_rdata[1:0] = \^s_axi_rdata [1:0];
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  assign s_axi_rvalid = \<const1> ;
  assign s_axi_wready = \<const1> ;
  assign vga_b[3:2] = \^vga_b [1:0];
  assign vga_b[1:0] = \^vga_b [1:0];
  assign vga_g[3:1] = \^vga_g [3:1];
  assign vga_g[0] = \^vga_r [0];
  assign vga_r[3:2] = \^vga_r [1:0];
  assign vga_r[1:0] = \^vga_r [1:0];
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_text_top inst
       (.clk(clk),
        .rst(rst),
        .s_axi_araddr(s_axi_araddr[3:2]),
        .s_axi_awaddr(s_axi_awaddr[3:2]),
        .s_axi_rdata(\^s_axi_rdata ),
        .s_axi_wdata(s_axi_wdata[1:0]),
        .s_axi_wvalid(s_axi_wvalid),
        .vga_b(\^vga_b ),
        .vga_g(\^vga_g ),
        .vga_hs(vga_hs),
        .vga_r(\^vga_r ),
        .vga_vs(vga_vs));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_text_top
   (vga_r,
    vga_g,
    vga_b,
    vga_hs,
    vga_vs,
    s_axi_rdata,
    s_axi_wdata,
    s_axi_wvalid,
    s_axi_awaddr,
    clk,
    s_axi_araddr,
    rst);
  output [1:0]vga_r;
  output [2:0]vga_g;
  output [1:0]vga_b;
  output vga_hs;
  output vga_vs;
  output [1:0]s_axi_rdata;
  input [1:0]s_axi_wdata;
  input s_axi_wvalid;
  input [1:0]s_axi_awaddr;
  input clk;
  input [1:0]s_axi_araddr;
  input rst;

  wire clk;
  wire [9:0]hc;
  wire \hc[2]_i_1_n_0 ;
  wire \hc[5]_i_2_n_0 ;
  wire \hc[8]_i_2_n_0 ;
  wire \hc[8]_i_3_n_0 ;
  wire \hc[9]_i_2_n_0 ;
  wire \hc[9]_i_3_n_0 ;
  wire \hc_reg_n_0_[0] ;
  wire \hc_reg_n_0_[1] ;
  wire \hc_reg_n_0_[2] ;
  wire \hc_reg_n_0_[3] ;
  wire \hc_reg_n_0_[4] ;
  wire \hc_reg_n_0_[5] ;
  wire \hc_reg_n_0_[6] ;
  wire \hc_reg_n_0_[7] ;
  wire \hc_reg_n_0_[8] ;
  wire \hc_reg_n_0_[9] ;
  wire \mode[0]_i_1_n_0 ;
  wire \mode[1]_i_1_n_0 ;
  wire \mode_reg_n_0_[0] ;
  wire \mode_reg_n_0_[1] ;
  wire \outb[2]_i_1_n_0 ;
  wire \outb[3]_i_1_n_0 ;
  wire \outb[3]_i_2_n_0 ;
  wire \outb[3]_i_3_n_0 ;
  wire \outb[3]_i_4_n_0 ;
  wire \outb[3]_i_5_n_0 ;
  wire \outb[3]_i_6_n_0 ;
  wire \outb[3]_i_8_n_0 ;
  wire \outb_reg[3]_i_7_n_0 ;
  wire \outg[1]_i_1_n_0 ;
  wire \outg[2]_i_1_n_0 ;
  wire \outg[2]_i_2_n_0 ;
  wire \outg[3]_i_1_n_0 ;
  wire \outg[3]_i_2_n_0 ;
  wire \outr[2]_i_2_n_0 ;
  wire \outr[2]_i_3_n_0 ;
  wire \outr[2]_i_4_n_0 ;
  wire \outr[2]_i_5_n_0 ;
  wire \outr[3]_i_100_n_0 ;
  wire \outr[3]_i_101_n_0 ;
  wire \outr[3]_i_102_n_0 ;
  wire \outr[3]_i_103_n_0 ;
  wire \outr[3]_i_104_n_0 ;
  wire \outr[3]_i_105_n_0 ;
  wire \outr[3]_i_106_n_0 ;
  wire \outr[3]_i_107_n_0 ;
  wire \outr[3]_i_108_n_0 ;
  wire \outr[3]_i_109_n_0 ;
  wire \outr[3]_i_10_n_0 ;
  wire \outr[3]_i_110_n_0 ;
  wire \outr[3]_i_111_n_0 ;
  wire \outr[3]_i_112_n_0 ;
  wire \outr[3]_i_113_n_0 ;
  wire \outr[3]_i_114_n_0 ;
  wire \outr[3]_i_11_n_0 ;
  wire \outr[3]_i_12_n_0 ;
  wire \outr[3]_i_13_n_0 ;
  wire \outr[3]_i_14_n_0 ;
  wire \outr[3]_i_15_n_0 ;
  wire \outr[3]_i_16_n_0 ;
  wire \outr[3]_i_17_n_0 ;
  wire \outr[3]_i_18_n_0 ;
  wire \outr[3]_i_19_n_0 ;
  wire \outr[3]_i_1_n_0 ;
  wire \outr[3]_i_20_n_0 ;
  wire \outr[3]_i_21_n_0 ;
  wire \outr[3]_i_22_n_0 ;
  wire \outr[3]_i_23_n_0 ;
  wire \outr[3]_i_24_n_0 ;
  wire \outr[3]_i_25_n_0 ;
  wire \outr[3]_i_26_n_0 ;
  wire \outr[3]_i_27_n_0 ;
  wire \outr[3]_i_28_n_0 ;
  wire \outr[3]_i_29_n_0 ;
  wire \outr[3]_i_2_n_0 ;
  wire \outr[3]_i_30_n_0 ;
  wire \outr[3]_i_31_n_0 ;
  wire \outr[3]_i_33_n_0 ;
  wire \outr[3]_i_34_n_0 ;
  wire \outr[3]_i_35_n_0 ;
  wire \outr[3]_i_36_n_0 ;
  wire \outr[3]_i_37_n_0 ;
  wire \outr[3]_i_38_n_0 ;
  wire \outr[3]_i_39_n_0 ;
  wire \outr[3]_i_3_n_0 ;
  wire \outr[3]_i_40_n_0 ;
  wire \outr[3]_i_41_n_0 ;
  wire \outr[3]_i_42_n_0 ;
  wire \outr[3]_i_43_n_0 ;
  wire \outr[3]_i_44_n_0 ;
  wire \outr[3]_i_45_n_0 ;
  wire \outr[3]_i_46_n_0 ;
  wire \outr[3]_i_47_n_0 ;
  wire \outr[3]_i_48_n_0 ;
  wire \outr[3]_i_49_n_0 ;
  wire \outr[3]_i_4_n_0 ;
  wire \outr[3]_i_50_n_0 ;
  wire \outr[3]_i_51_n_0 ;
  wire \outr[3]_i_52_n_0 ;
  wire \outr[3]_i_53_n_0 ;
  wire \outr[3]_i_54_n_0 ;
  wire \outr[3]_i_55_n_0 ;
  wire \outr[3]_i_56_n_0 ;
  wire \outr[3]_i_58_n_0 ;
  wire \outr[3]_i_59_n_0 ;
  wire \outr[3]_i_5_n_0 ;
  wire \outr[3]_i_60_n_0 ;
  wire \outr[3]_i_61_n_0 ;
  wire \outr[3]_i_62_n_0 ;
  wire \outr[3]_i_63_n_0 ;
  wire \outr[3]_i_65_n_0 ;
  wire \outr[3]_i_66_n_0 ;
  wire \outr[3]_i_67_n_0 ;
  wire \outr[3]_i_6_n_0 ;
  wire \outr[3]_i_71_n_0 ;
  wire \outr[3]_i_72_n_0 ;
  wire \outr[3]_i_73_n_0 ;
  wire \outr[3]_i_74_n_0 ;
  wire \outr[3]_i_75_n_0 ;
  wire \outr[3]_i_76_n_0 ;
  wire \outr[3]_i_77_n_0 ;
  wire \outr[3]_i_78_n_0 ;
  wire \outr[3]_i_79_n_0 ;
  wire \outr[3]_i_7_n_0 ;
  wire \outr[3]_i_80_n_0 ;
  wire \outr[3]_i_81_n_0 ;
  wire \outr[3]_i_82_n_0 ;
  wire \outr[3]_i_83_n_0 ;
  wire \outr[3]_i_84_n_0 ;
  wire \outr[3]_i_85_n_0 ;
  wire \outr[3]_i_86_n_0 ;
  wire \outr[3]_i_87_n_0 ;
  wire \outr[3]_i_88_n_0 ;
  wire \outr[3]_i_89_n_0 ;
  wire \outr[3]_i_8_n_0 ;
  wire \outr[3]_i_90_n_0 ;
  wire \outr[3]_i_91_n_0 ;
  wire \outr[3]_i_92_n_0 ;
  wire \outr[3]_i_93_n_0 ;
  wire \outr[3]_i_94_n_0 ;
  wire \outr[3]_i_95_n_0 ;
  wire \outr[3]_i_96_n_0 ;
  wire \outr[3]_i_97_n_0 ;
  wire \outr[3]_i_98_n_0 ;
  wire \outr[3]_i_99_n_0 ;
  wire \outr[3]_i_9_n_0 ;
  wire \outr_reg[3]_i_57_n_0 ;
  wire \outr_reg[3]_i_64_n_0 ;
  wire pclk;
  wire pclk_d_i_1_n_0;
  wire pixel_on;
  wire rst;
  wire [1:0]s_axi_araddr;
  wire [1:0]s_axi_awaddr;
  wire [1:0]s_axi_rdata;
  wire [1:0]s_axi_wdata;
  wire s_axi_wvalid;
  wire [6:3]sel;
  wire \user_code[0]_i_1_n_0 ;
  wire \user_code[1]_i_1_n_0 ;
  wire \user_code[1]_i_2_n_0 ;
  wire \user_code_reg_n_0_[0] ;
  wire \user_code_reg_n_0_[1] ;
  wire vc;
  wire \vc[0]_i_1_n_0 ;
  wire \vc[0]_i_2_n_0 ;
  wire \vc[1]_i_1_n_0 ;
  wire \vc[2]_i_1_n_0 ;
  wire \vc[2]_i_2_n_0 ;
  wire \vc[3]_i_1_n_0 ;
  wire \vc[3]_i_2_n_0 ;
  wire \vc[3]_i_3_n_0 ;
  wire \vc[4]_i_1_n_0 ;
  wire \vc[5]_i_1_n_0 ;
  wire \vc[6]_i_1_n_0 ;
  wire \vc[6]_i_2_n_0 ;
  wire \vc[7]_i_1_n_0 ;
  wire \vc[8]_i_1_n_0 ;
  wire \vc[8]_i_2_n_0 ;
  wire \vc[9]_i_2_n_0 ;
  wire \vc[9]_i_3_n_0 ;
  wire \vc[9]_i_4_n_0 ;
  wire \vc[9]_i_5_n_0 ;
  wire \vc_reg_n_0_[0] ;
  wire \vc_reg_n_0_[1] ;
  wire \vc_reg_n_0_[2] ;
  wire \vc_reg_n_0_[3] ;
  wire \vc_reg_n_0_[4] ;
  wire \vc_reg_n_0_[5] ;
  wire \vc_reg_n_0_[6] ;
  wire \vc_reg_n_0_[7] ;
  wire \vc_reg_n_0_[8] ;
  wire \vc_reg_n_0_[9] ;
  wire [1:0]vga_b;
  wire [2:0]vga_g;
  wire vga_hs;
  wire [1:0]vga_r;
  wire vga_vs;
  wire vga_vs_INST_0_i_1_n_0;

  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \hc[0]_i_1 
       (.I0(\hc_reg_n_0_[0] ),
        .O(hc[0]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \hc[1]_i_1 
       (.I0(\hc_reg_n_0_[0] ),
        .I1(\hc_reg_n_0_[1] ),
        .O(hc[1]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \hc[2]_i_1 
       (.I0(\hc_reg_n_0_[2] ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .O(\hc[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \hc[3]_i_1 
       (.I0(\hc_reg_n_0_[3] ),
        .I1(\hc_reg_n_0_[0] ),
        .I2(\hc_reg_n_0_[1] ),
        .I3(\hc_reg_n_0_[2] ),
        .O(hc[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \hc[4]_i_1 
       (.I0(\hc_reg_n_0_[4] ),
        .I1(\hc_reg_n_0_[3] ),
        .I2(\hc_reg_n_0_[2] ),
        .I3(\hc_reg_n_0_[1] ),
        .I4(\hc_reg_n_0_[0] ),
        .O(hc[4]));
  LUT6 #(
    .INIT(64'hAAAAAAAA55555155)) 
    \hc[5]_i_1 
       (.I0(\hc_reg_n_0_[5] ),
        .I1(\hc_reg_n_0_[9] ),
        .I2(\hc_reg_n_0_[6] ),
        .I3(\hc_reg_n_0_[8] ),
        .I4(\hc_reg_n_0_[7] ),
        .I5(\hc[5]_i_2_n_0 ),
        .O(hc[5]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \hc[5]_i_2 
       (.I0(\hc_reg_n_0_[3] ),
        .I1(\hc_reg_n_0_[4] ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[1] ),
        .I4(\hc_reg_n_0_[2] ),
        .O(\hc[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \hc[6]_i_1 
       (.I0(\hc_reg_n_0_[6] ),
        .I1(\hc_reg_n_0_[3] ),
        .I2(\hc_reg_n_0_[4] ),
        .I3(\hc[8]_i_2_n_0 ),
        .I4(\hc_reg_n_0_[5] ),
        .O(hc[6]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \hc[7]_i_1 
       (.I0(\hc_reg_n_0_[7] ),
        .I1(\hc[8]_i_2_n_0 ),
        .I2(\hc_reg_n_0_[3] ),
        .I3(\hc_reg_n_0_[4] ),
        .I4(\hc_reg_n_0_[5] ),
        .I5(\hc_reg_n_0_[6] ),
        .O(hc[7]));
  LUT6 #(
    .INIT(64'h1444444444444444)) 
    \hc[8]_i_1 
       (.I0(vc),
        .I1(\hc_reg_n_0_[8] ),
        .I2(\hc[8]_i_2_n_0 ),
        .I3(\hc_reg_n_0_[3] ),
        .I4(\hc[8]_i_3_n_0 ),
        .I5(\hc_reg_n_0_[7] ),
        .O(hc[8]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \hc[8]_i_2 
       (.I0(\hc_reg_n_0_[2] ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .O(\hc[8]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \hc[8]_i_3 
       (.I0(\hc_reg_n_0_[4] ),
        .I1(\hc_reg_n_0_[5] ),
        .I2(\hc_reg_n_0_[6] ),
        .O(\hc[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7878783878787878)) 
    \hc[9]_i_1 
       (.I0(\hc[9]_i_2_n_0 ),
        .I1(\hc_reg_n_0_[8] ),
        .I2(\hc_reg_n_0_[9] ),
        .I3(\hc_reg_n_0_[6] ),
        .I4(\hc_reg_n_0_[7] ),
        .I5(\hc[9]_i_3_n_0 ),
        .O(hc[9]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \hc[9]_i_2 
       (.I0(\hc[8]_i_2_n_0 ),
        .I1(\hc_reg_n_0_[3] ),
        .I2(\hc_reg_n_0_[4] ),
        .I3(\hc_reg_n_0_[5] ),
        .I4(\hc_reg_n_0_[6] ),
        .I5(\hc_reg_n_0_[7] ),
        .O(\hc[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \hc[9]_i_3 
       (.I0(\hc_reg_n_0_[5] ),
        .I1(\hc_reg_n_0_[2] ),
        .I2(\hc_reg_n_0_[1] ),
        .I3(\hc_reg_n_0_[0] ),
        .I4(\hc_reg_n_0_[4] ),
        .I5(\hc_reg_n_0_[3] ),
        .O(\hc[9]_i_3_n_0 ));
  FDRE \hc_reg[0] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[0]),
        .Q(\hc_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \hc_reg[1] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[1]),
        .Q(\hc_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \hc_reg[2] 
       (.C(pclk),
        .CE(1'b1),
        .D(\hc[2]_i_1_n_0 ),
        .Q(\hc_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \hc_reg[3] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[3]),
        .Q(\hc_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \hc_reg[4] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[4]),
        .Q(\hc_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \hc_reg[5] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[5]),
        .Q(\hc_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \hc_reg[6] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[6]),
        .Q(\hc_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \hc_reg[7] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[7]),
        .Q(\hc_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \hc_reg[8] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[8]),
        .Q(\hc_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \hc_reg[9] 
       (.C(pclk),
        .CE(1'b1),
        .D(hc[9]),
        .Q(\hc_reg_n_0_[9] ),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \mode[0]_i_1 
       (.I0(s_axi_wdata[0]),
        .I1(s_axi_wvalid),
        .I2(s_axi_awaddr[0]),
        .I3(s_axi_awaddr[1]),
        .I4(\mode_reg_n_0_[0] ),
        .O(\mode[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFB0008)) 
    \mode[1]_i_1 
       (.I0(s_axi_wdata[1]),
        .I1(s_axi_wvalid),
        .I2(s_axi_awaddr[0]),
        .I3(s_axi_awaddr[1]),
        .I4(\mode_reg_n_0_[1] ),
        .O(\mode[1]_i_1_n_0 ));
  FDRE \mode_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\mode[0]_i_1_n_0 ),
        .Q(\mode_reg_n_0_[0] ),
        .R(\user_code[1]_i_1_n_0 ));
  FDRE \mode_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\mode[1]_i_1_n_0 ),
        .Q(\mode_reg_n_0_[1] ),
        .R(\user_code[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0002000200000002)) 
    \outb[2]_i_1 
       (.I0(\outr[3]_i_3_n_0 ),
        .I1(\outr[3]_i_4_n_0 ),
        .I2(\outr[3]_i_5_n_0 ),
        .I3(\outr[3]_i_1_n_0 ),
        .I4(\outr[3]_i_6_n_0 ),
        .I5(\outr[3]_i_7_n_0 ),
        .O(\outb[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F400F4000000F4)) 
    \outb[3]_i_1 
       (.I0(\outb[3]_i_2_n_0 ),
        .I1(\outr[3]_i_3_n_0 ),
        .I2(\outb[3]_i_3_n_0 ),
        .I3(\outr[3]_i_1_n_0 ),
        .I4(\outr[3]_i_6_n_0 ),
        .I5(\outr[3]_i_7_n_0 ),
        .O(\outb[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF00FF47470000)) 
    \outb[3]_i_2 
       (.I0(\outr[3]_i_20_n_0 ),
        .I1(\outr[3]_i_19_n_0 ),
        .I2(\outb[3]_i_4_n_0 ),
        .I3(\outb[3]_i_5_n_0 ),
        .I4(\outr[3]_i_10_n_0 ),
        .I5(\outr[3]_i_13_n_0 ),
        .O(\outb[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \outb[3]_i_3 
       (.I0(\mode_reg_n_0_[1] ),
        .I1(\mode_reg_n_0_[0] ),
        .O(\outb[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \outb[3]_i_4 
       (.I0(\outr[3]_i_63_n_0 ),
        .I1(\outr_reg[3]_i_64_n_0 ),
        .I2(\outr[3]_i_17_n_0 ),
        .I3(\outr[3]_i_61_n_0 ),
        .I4(\outr[3]_i_30_n_0 ),
        .I5(\outr_reg[3]_i_57_n_0 ),
        .O(\outb[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \outb[3]_i_5 
       (.I0(\outr[3]_i_61_n_0 ),
        .I1(\outr_reg[3]_i_57_n_0 ),
        .I2(\outr[3]_i_15_n_0 ),
        .I3(\outb[3]_i_6_n_0 ),
        .I4(\outr[3]_i_30_n_0 ),
        .I5(\outb_reg[3]_i_7_n_0 ),
        .O(\outb[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00004540)) 
    \outb[3]_i_6 
       (.I0(sel[5]),
        .I1(\outr[3]_i_92_n_0 ),
        .I2(sel[4]),
        .I3(\outb[3]_i_8_n_0 ),
        .I4(sel[6]),
        .O(\outb[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h00FF0000000000F4)) 
    \outb[3]_i_8 
       (.I0(\outr[3]_i_111_n_0 ),
        .I1(\outr[3]_i_99_n_0 ),
        .I2(\outr[3]_i_100_n_0 ),
        .I3(\outr[3]_i_67_n_0 ),
        .I4(\outr[3]_i_66_n_0 ),
        .I5(\outr[3]_i_65_n_0 ),
        .O(\outb[3]_i_8_n_0 ));
  FDRE \outb_reg[2] 
       (.C(pclk),
        .CE(1'b1),
        .D(\outb[2]_i_1_n_0 ),
        .Q(vga_b[0]),
        .R(1'b0));
  FDRE \outb_reg[3] 
       (.C(pclk),
        .CE(1'b1),
        .D(\outb[3]_i_1_n_0 ),
        .Q(vga_b[1]),
        .R(1'b0));
  MUXF7 \outb_reg[3]_i_7 
       (.I0(\outr[3]_i_48_n_0 ),
        .I1(\outr[3]_i_47_n_0 ),
        .O(\outb_reg[3]_i_7_n_0 ),
        .S(sel[6]));
  LUT6 #(
    .INIT(64'hAAAEAAAEFFFFAAAE)) 
    \outg[1]_i_1 
       (.I0(\mode_reg_n_0_[0] ),
        .I1(\outr[3]_i_3_n_0 ),
        .I2(\outr[3]_i_4_n_0 ),
        .I3(\outr[3]_i_5_n_0 ),
        .I4(\outr[3]_i_6_n_0 ),
        .I5(\outr[3]_i_7_n_0 ),
        .O(\outg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAEAAAEFFFFAAAE)) 
    \outg[2]_i_1 
       (.I0(\outg[2]_i_2_n_0 ),
        .I1(\outr[3]_i_3_n_0 ),
        .I2(\outr[3]_i_4_n_0 ),
        .I3(\outr[3]_i_5_n_0 ),
        .I4(\outr[3]_i_6_n_0 ),
        .I5(\outr[3]_i_7_n_0 ),
        .O(\outg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outg[2]_i_2 
       (.I0(\mode_reg_n_0_[1] ),
        .I1(\mode_reg_n_0_[0] ),
        .O(\outg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAEAAAEFFFFAAAE)) 
    \outg[3]_i_1 
       (.I0(\outg[3]_i_2_n_0 ),
        .I1(\outr[3]_i_3_n_0 ),
        .I2(\outr[3]_i_4_n_0 ),
        .I3(\outr[3]_i_5_n_0 ),
        .I4(\outr[3]_i_6_n_0 ),
        .I5(\outr[3]_i_7_n_0 ),
        .O(\outg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \outg[3]_i_2 
       (.I0(\mode_reg_n_0_[0] ),
        .I1(\mode_reg_n_0_[1] ),
        .O(\outg[3]_i_2_n_0 ));
  FDRE \outg_reg[1] 
       (.C(pclk),
        .CE(1'b1),
        .D(\outg[1]_i_1_n_0 ),
        .Q(vga_g[0]),
        .R(\outr[3]_i_1_n_0 ));
  FDRE \outg_reg[2] 
       (.C(pclk),
        .CE(1'b1),
        .D(\outg[2]_i_1_n_0 ),
        .Q(vga_g[1]),
        .R(\outr[3]_i_1_n_0 ));
  FDRE \outg_reg[3] 
       (.C(pclk),
        .CE(1'b1),
        .D(\outg[3]_i_1_n_0 ),
        .Q(vga_g[2]),
        .R(\outr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h101010FF10101010)) 
    \outr[2]_i_1 
       (.I0(\outr[2]_i_2_n_0 ),
        .I1(\outr[2]_i_3_n_0 ),
        .I2(\outr[3]_i_6_n_0 ),
        .I3(\outr[3]_i_5_n_0 ),
        .I4(\outr[3]_i_4_n_0 ),
        .I5(\outr[3]_i_3_n_0 ),
        .O(pixel_on));
  LUT6 #(
    .INIT(64'h3550503500000000)) 
    \outr[2]_i_2 
       (.I0(\outr[3]_i_16_n_0 ),
        .I1(\outr[3]_i_14_n_0 ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[1] ),
        .I4(\outr[2]_i_4_n_0 ),
        .I5(\outr[3]_i_27_n_0 ),
        .O(\outr[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0000013D)) 
    \outr[2]_i_3 
       (.I0(\outr[3]_i_14_n_0 ),
        .I1(\hc_reg_n_0_[0] ),
        .I2(\outr[2]_i_5_n_0 ),
        .I3(\outr[3]_i_18_n_0 ),
        .I4(\outr[3]_i_27_n_0 ),
        .I5(\outr[3]_i_25_n_0 ),
        .O(\outr[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h000000000F0FADF0)) 
    \outr[2]_i_4 
       (.I0(\hc_reg_n_0_[5] ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[4] ),
        .I3(\hc_reg_n_0_[2] ),
        .I4(\hc_reg_n_0_[3] ),
        .I5(\outr[3]_i_56_n_0 ),
        .O(\outr[2]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \outr[2]_i_5 
       (.I0(\hc_reg_n_0_[1] ),
        .I1(\outr[2]_i_4_n_0 ),
        .O(\outr[2]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFEEEA)) 
    \outr[3]_i_1 
       (.I0(vga_vs_INST_0_i_1_n_0),
        .I1(\hc_reg_n_0_[9] ),
        .I2(\hc_reg_n_0_[7] ),
        .I3(\hc_reg_n_0_[8] ),
        .I4(\vc_reg_n_0_[9] ),
        .O(\outr[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h11111FF1)) 
    \outr[3]_i_10 
       (.I0(\outr[3]_i_35_n_0 ),
        .I1(\outr[3]_i_36_n_0 ),
        .I2(\outr[3]_i_37_n_0 ),
        .I3(\outr[3]_i_38_n_0 ),
        .I4(\outr[3]_i_39_n_0 ),
        .O(\outr[3]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h00003757)) 
    \outr[3]_i_100 
       (.I0(\user_code_reg_n_0_[0] ),
        .I1(\outr[3]_i_55_n_0 ),
        .I2(\outr[2]_i_4_n_0 ),
        .I3(\user_code_reg_n_0_[1] ),
        .I4(\outr[3]_i_34_n_0 ),
        .O(\outr[3]_i_100_n_0 ));
  LUT5 #(
    .INIT(32'h8AFF8A00)) 
    \outr[3]_i_101 
       (.I0(\outr[3]_i_40_n_0 ),
        .I1(\outr[3]_i_88_n_0 ),
        .I2(\outr[3]_i_81_n_0 ),
        .I3(\mode_reg_n_0_[1] ),
        .I4(\outr[3]_i_36_n_0 ),
        .O(\outr[3]_i_101_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h311F)) 
    \outr[3]_i_102 
       (.I0(\user_code_reg_n_0_[1] ),
        .I1(\user_code_reg_n_0_[0] ),
        .I2(\outr[3]_i_55_n_0 ),
        .I3(\outr[2]_i_4_n_0 ),
        .O(\outr[3]_i_102_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \outr[3]_i_103 
       (.I0(\hc_reg_n_0_[1] ),
        .I1(\hc_reg_n_0_[0] ),
        .I2(\hc_reg_n_0_[2] ),
        .O(\outr[3]_i_103_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \outr[3]_i_104 
       (.I0(\vc_reg_n_0_[9] ),
        .I1(\hc_reg_n_0_[9] ),
        .O(\outr[3]_i_104_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \outr[3]_i_105 
       (.I0(\vc_reg_n_0_[6] ),
        .I1(\vc_reg_n_0_[5] ),
        .O(\outr[3]_i_105_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hAAA9FFFF)) 
    \outr[3]_i_106 
       (.I0(\hc_reg_n_0_[3] ),
        .I1(\hc_reg_n_0_[2] ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[1] ),
        .I4(\hc_reg_n_0_[4] ),
        .O(\outr[3]_i_106_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \outr[3]_i_107 
       (.I0(\hc_reg_n_0_[1] ),
        .I1(\hc_reg_n_0_[0] ),
        .I2(\hc_reg_n_0_[2] ),
        .O(\outr[3]_i_107_n_0 ));
  LUT6 #(
    .INIT(64'h3337373FC4C4C440)) 
    \outr[3]_i_108 
       (.I0(\hc_reg_n_0_[5] ),
        .I1(\hc_reg_n_0_[3] ),
        .I2(\hc_reg_n_0_[2] ),
        .I3(\hc_reg_n_0_[0] ),
        .I4(\hc_reg_n_0_[1] ),
        .I5(\hc_reg_n_0_[4] ),
        .O(\outr[3]_i_108_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hAAA80015)) 
    \outr[3]_i_109 
       (.I0(\hc_reg_n_0_[4] ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[2] ),
        .I4(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_109_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h69)) 
    \outr[3]_i_11 
       (.I0(\hc_reg_n_0_[1] ),
        .I1(\hc_reg_n_0_[0] ),
        .I2(\outr[3]_i_40_n_0 ),
        .O(\outr[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAAA9555555555555)) 
    \outr[3]_i_110 
       (.I0(\hc_reg_n_0_[5] ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[2] ),
        .I4(\hc_reg_n_0_[4] ),
        .I5(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_110_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h0001FFFF)) 
    \outr[3]_i_111 
       (.I0(\outr[3]_i_89_n_0 ),
        .I1(\outr[3]_i_40_n_0 ),
        .I2(\mode_reg_n_0_[1] ),
        .I3(\mode_reg_n_0_[0] ),
        .I4(\outr[3]_i_34_n_0 ),
        .O(\outr[3]_i_111_n_0 ));
  LUT6 #(
    .INIT(64'hF0FAF0F0F2FAF2FA)) 
    \outr[3]_i_112 
       (.I0(\outr[3]_i_113_n_0 ),
        .I1(\outr[3]_i_110_n_0 ),
        .I2(\outr[3]_i_84_n_0 ),
        .I3(\outr[3]_i_106_n_0 ),
        .I4(\outr[3]_i_78_n_0 ),
        .I5(\outr[3]_i_86_n_0 ),
        .O(\outr[3]_i_112_n_0 ));
  LUT6 #(
    .INIT(64'h6A6A6A6A6A6A6AAA)) 
    \outr[3]_i_113 
       (.I0(\hc_reg_n_0_[6] ),
        .I1(\hc_reg_n_0_[5] ),
        .I2(\outr[3]_i_114_n_0 ),
        .I3(\hc_reg_n_0_[2] ),
        .I4(\hc_reg_n_0_[0] ),
        .I5(\hc_reg_n_0_[1] ),
        .O(\outr[3]_i_113_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outr[3]_i_114 
       (.I0(\hc_reg_n_0_[4] ),
        .I1(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_114_n_0 ));
  LUT6 #(
    .INIT(64'hC03F56A9FC0303FC)) 
    \outr[3]_i_12 
       (.I0(\outr[3]_i_41_n_0 ),
        .I1(\hc_reg_n_0_[0] ),
        .I2(\hc_reg_n_0_[1] ),
        .I3(\hc_reg_n_0_[2] ),
        .I4(\outr[3]_i_42_n_0 ),
        .I5(\outr[3]_i_40_n_0 ),
        .O(\outr[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h0036366399990066)) 
    \outr[3]_i_13 
       (.I0(\outr[3]_i_42_n_0 ),
        .I1(\hc_reg_n_0_[2] ),
        .I2(\outr[3]_i_41_n_0 ),
        .I3(\hc_reg_n_0_[0] ),
        .I4(\hc_reg_n_0_[1] ),
        .I5(\outr[3]_i_40_n_0 ),
        .O(\outr[3]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \outr[3]_i_14 
       (.I0(\outr[3]_i_43_n_0 ),
        .I1(\outr[3]_i_30_n_0 ),
        .I2(\outr[3]_i_44_n_0 ),
        .I3(sel[6]),
        .I4(\outr[3]_i_45_n_0 ),
        .O(\outr[3]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h09)) 
    \outr[3]_i_15 
       (.I0(\outr[3]_i_40_n_0 ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .O(\outr[3]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \outr[3]_i_16 
       (.I0(\outr[3]_i_46_n_0 ),
        .I1(\outr[3]_i_30_n_0 ),
        .I2(\outr[3]_i_47_n_0 ),
        .I3(sel[6]),
        .I4(\outr[3]_i_48_n_0 ),
        .O(\outr[3]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h6F)) 
    \outr[3]_i_17 
       (.I0(\outr[3]_i_40_n_0 ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .O(\outr[3]_i_17_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \outr[3]_i_18 
       (.I0(\outr[3]_i_49_n_0 ),
        .I1(\outr[3]_i_30_n_0 ),
        .I2(\outr[3]_i_50_n_0 ),
        .I3(sel[6]),
        .I4(\outr[3]_i_51_n_0 ),
        .O(\outr[3]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h9CFF3663999999FF)) 
    \outr[3]_i_19 
       (.I0(\outr[3]_i_42_n_0 ),
        .I1(\hc_reg_n_0_[2] ),
        .I2(\outr[3]_i_41_n_0 ),
        .I3(\hc_reg_n_0_[0] ),
        .I4(\hc_reg_n_0_[1] ),
        .I5(\outr[3]_i_40_n_0 ),
        .O(\outr[3]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAAAEAAAEFFFFAAAE)) 
    \outr[3]_i_2 
       (.I0(\mode_reg_n_0_[1] ),
        .I1(\outr[3]_i_3_n_0 ),
        .I2(\outr[3]_i_4_n_0 ),
        .I3(\outr[3]_i_5_n_0 ),
        .I4(\outr[3]_i_6_n_0 ),
        .I5(\outr[3]_i_7_n_0 ),
        .O(\outr[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \outr[3]_i_20 
       (.I0(\outr[3]_i_52_n_0 ),
        .I1(\outr[3]_i_30_n_0 ),
        .I2(\outr[3]_i_53_n_0 ),
        .I3(sel[6]),
        .I4(\outr[3]_i_54_n_0 ),
        .O(\outr[3]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h09999906)) 
    \outr[3]_i_21 
       (.I0(\hc_reg_n_0_[2] ),
        .I1(\outr[3]_i_55_n_0 ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[1] ),
        .I4(\outr[2]_i_4_n_0 ),
        .O(\outr[3]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'h110100EAEEFEFF54)) 
    \outr[3]_i_22 
       (.I0(\outr[3]_i_56_n_0 ),
        .I1(\hc_reg_n_0_[5] ),
        .I2(\hc_reg_n_0_[4] ),
        .I3(\hc_reg_n_0_[1] ),
        .I4(\hc_reg_n_0_[2] ),
        .I5(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h66696009)) 
    \outr[3]_i_23 
       (.I0(\hc_reg_n_0_[2] ),
        .I1(\outr[3]_i_55_n_0 ),
        .I2(\hc_reg_n_0_[1] ),
        .I3(\outr[2]_i_4_n_0 ),
        .I4(\hc_reg_n_0_[0] ),
        .O(\outr[3]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'h55D5DDDD55D55555)) 
    \outr[3]_i_24 
       (.I0(\outr[3]_i_23_n_0 ),
        .I1(\outr[3]_i_26_n_0 ),
        .I2(\outr[3]_i_43_n_0 ),
        .I3(sel[6]),
        .I4(\outr[3]_i_30_n_0 ),
        .I5(\outr_reg[3]_i_57_n_0 ),
        .O(\outr[3]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFEF)) 
    \outr[3]_i_25 
       (.I0(\outr[3]_i_58_n_0 ),
        .I1(\outr[3]_i_59_n_0 ),
        .I2(\hc_reg_n_0_[8] ),
        .I3(\vc_reg_n_0_[9] ),
        .I4(\hc_reg_n_0_[9] ),
        .I5(\outr[3]_i_60_n_0 ),
        .O(\outr[3]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h90)) 
    \outr[3]_i_26 
       (.I0(\outr[2]_i_4_n_0 ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .O(\outr[3]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hF0F11E5AA5A45B0F)) 
    \outr[3]_i_27 
       (.I0(\outr[3]_i_56_n_0 ),
        .I1(\hc_reg_n_0_[3] ),
        .I2(\hc_reg_n_0_[2] ),
        .I3(\hc_reg_n_0_[4] ),
        .I4(\hc_reg_n_0_[1] ),
        .I5(\hc_reg_n_0_[5] ),
        .O(\outr[3]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \outr[3]_i_28 
       (.I0(\outr[3]_i_61_n_0 ),
        .I1(\outr_reg[3]_i_57_n_0 ),
        .I2(\outr[3]_i_62_n_0 ),
        .I3(\outr[3]_i_63_n_0 ),
        .I4(\outr[3]_i_30_n_0 ),
        .I5(\outr_reg[3]_i_64_n_0 ),
        .O(\outr[3]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h000000003E7F7F7F)) 
    \outr[3]_i_29 
       (.I0(\outr[3]_i_65_n_0 ),
        .I1(\outr[3]_i_66_n_0 ),
        .I2(\outr[3]_i_67_n_0 ),
        .I3(sel[4]),
        .I4(sel[3]),
        .I5(sel[5]),
        .O(\outr[3]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h3332333330303230)) 
    \outr[3]_i_3 
       (.I0(\outr[3]_i_8_n_0 ),
        .I1(\outr[3]_i_9_n_0 ),
        .I2(\outr[3]_i_10_n_0 ),
        .I3(\outr[3]_i_11_n_0 ),
        .I4(\hc_reg_n_0_[0] ),
        .I5(\outr[3]_i_12_n_0 ),
        .O(\outr[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h40101400)) 
    \outr[3]_i_30 
       (.I0(\outr[3]_i_34_n_0 ),
        .I1(\outr[2]_i_4_n_0 ),
        .I2(\outr[3]_i_55_n_0 ),
        .I3(\user_code_reg_n_0_[1] ),
        .I4(\user_code_reg_n_0_[0] ),
        .O(\outr[3]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h0010260707072753)) 
    \outr[3]_i_31 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_65_n_0 ),
        .I4(\outr[3]_i_66_n_0 ),
        .I5(\outr[3]_i_67_n_0 ),
        .O(\outr[3]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'h00FDFDFFF5FDFDE7)) 
    \outr[3]_i_33 
       (.I0(sel[5]),
        .I1(sel[3]),
        .I2(sel[4]),
        .I3(\outr[3]_i_67_n_0 ),
        .I4(\outr[3]_i_66_n_0 ),
        .I5(\outr[3]_i_65_n_0 ),
        .O(\outr[3]_i_33_n_0 ));
  LUT5 #(
    .INIT(32'h33200320)) 
    \outr[3]_i_34 
       (.I0(\outr[3]_i_73_n_0 ),
        .I1(\outr[3]_i_74_n_0 ),
        .I2(\hc_reg_n_0_[7] ),
        .I3(\hc_reg_n_0_[8] ),
        .I4(\outr[3]_i_75_n_0 ),
        .O(\outr[3]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEE66444455DDF)) 
    \outr[3]_i_35 
       (.I0(\outr[3]_i_42_n_0 ),
        .I1(\outr[3]_i_40_n_0 ),
        .I2(\hc_reg_n_0_[1] ),
        .I3(\hc_reg_n_0_[0] ),
        .I4(\hc_reg_n_0_[2] ),
        .I5(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h78FF78FFFF787878)) 
    \outr[3]_i_36 
       (.I0(\hc[8]_i_3_n_0 ),
        .I1(\outr[3]_i_76_n_0 ),
        .I2(\hc_reg_n_0_[7] ),
        .I3(\outr[3]_i_77_n_0 ),
        .I4(\hc[8]_i_2_n_0 ),
        .I5(\hc_reg_n_0_[6] ),
        .O(\outr[3]_i_36_n_0 ));
  LUT5 #(
    .INIT(32'h007D7DFF)) 
    \outr[3]_i_37 
       (.I0(\outr[3]_i_36_n_0 ),
        .I1(\outr[3]_i_42_n_0 ),
        .I2(\outr[3]_i_40_n_0 ),
        .I3(\outr[3]_i_41_n_0 ),
        .I4(\outr[3]_i_78_n_0 ),
        .O(\outr[3]_i_37_n_0 ));
  LUT5 #(
    .INIT(32'hC3E10F2D)) 
    \outr[3]_i_38 
       (.I0(\outr[3]_i_40_n_0 ),
        .I1(\outr[3]_i_42_n_0 ),
        .I2(\outr[3]_i_79_n_0 ),
        .I3(\outr[3]_i_36_n_0 ),
        .I4(\outr[3]_i_80_n_0 ),
        .O(\outr[3]_i_38_n_0 ));
  LUT5 #(
    .INIT(32'h8AAA8A8A)) 
    \outr[3]_i_39 
       (.I0(\outr[3]_i_81_n_0 ),
        .I1(\outr[3]_i_82_n_0 ),
        .I2(\hc_reg_n_0_[5] ),
        .I3(\outr[3]_i_78_n_0 ),
        .I4(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_39_n_0 ));
  LUT5 #(
    .INIT(32'h8A888AAA)) 
    \outr[3]_i_4 
       (.I0(\outr[3]_i_13_n_0 ),
        .I1(\outr[3]_i_10_n_0 ),
        .I2(\outr[3]_i_14_n_0 ),
        .I3(\outr[3]_i_15_n_0 ),
        .I4(\outr[3]_i_16_n_0 ),
        .O(\outr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000000A8AAFFFF)) 
    \outr[3]_i_40 
       (.I0(\outr[3]_i_83_n_0 ),
        .I1(\outr[3]_i_84_n_0 ),
        .I2(\outr[3]_i_85_n_0 ),
        .I3(\outr[3]_i_86_n_0 ),
        .I4(\outr[3]_i_36_n_0 ),
        .I5(\outr[3]_i_87_n_0 ),
        .O(\outr[3]_i_40_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h09)) 
    \outr[3]_i_41 
       (.I0(\hc_reg_n_0_[1] ),
        .I1(\hc_reg_n_0_[0] ),
        .I2(\outr[3]_i_80_n_0 ),
        .O(\outr[3]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'h4F44)) 
    \outr[3]_i_42 
       (.I0(\outr[3]_i_88_n_0 ),
        .I1(\outr[3]_i_81_n_0 ),
        .I2(\outr[3]_i_89_n_0 ),
        .I3(\outr[3]_i_36_n_0 ),
        .O(\outr[3]_i_42_n_0 ));
  LUT6 #(
    .INIT(64'h0000000041400914)) 
    \outr[3]_i_43 
       (.I0(\outr[3]_i_65_n_0 ),
        .I1(\outr[3]_i_66_n_0 ),
        .I2(\outr[3]_i_67_n_0 ),
        .I3(sel[3]),
        .I4(sel[4]),
        .I5(sel[5]),
        .O(\outr[3]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'h007E7D585059587C)) 
    \outr[3]_i_44 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_65_n_0 ),
        .I4(\outr[3]_i_67_n_0 ),
        .I5(\outr[3]_i_66_n_0 ),
        .O(\outr[3]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'h001F72800200037D)) 
    \outr[3]_i_45 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_67_n_0 ),
        .I4(\outr[3]_i_65_n_0 ),
        .I5(\outr[3]_i_66_n_0 ),
        .O(\outr[3]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'h0000000041400908)) 
    \outr[3]_i_46 
       (.I0(\outr[3]_i_65_n_0 ),
        .I1(\outr[3]_i_66_n_0 ),
        .I2(\outr[3]_i_67_n_0 ),
        .I3(sel[3]),
        .I4(sel[4]),
        .I5(sel[5]),
        .O(\outr[3]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'h0037002001000074)) 
    \outr[3]_i_47 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_65_n_0 ),
        .I4(\outr[3]_i_67_n_0 ),
        .I5(\outr[3]_i_66_n_0 ),
        .O(\outr[3]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'h00701D020000807D)) 
    \outr[3]_i_48 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_65_n_0 ),
        .I4(\outr[3]_i_67_n_0 ),
        .I5(\outr[3]_i_66_n_0 ),
        .O(\outr[3]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h0000000022100494)) 
    \outr[3]_i_49 
       (.I0(\outr[3]_i_66_n_0 ),
        .I1(\outr[3]_i_65_n_0 ),
        .I2(sel[3]),
        .I3(\outr[3]_i_67_n_0 ),
        .I4(sel[4]),
        .I5(sel[5]),
        .O(\outr[3]_i_49_n_0 ));
  LUT6 #(
    .INIT(64'h000002A2AAAA02A2)) 
    \outr[3]_i_5 
       (.I0(\outr[3]_i_10_n_0 ),
        .I1(\outr[3]_i_14_n_0 ),
        .I2(\outr[3]_i_17_n_0 ),
        .I3(\outr[3]_i_18_n_0 ),
        .I4(\outr[3]_i_19_n_0 ),
        .I5(\outr[3]_i_20_n_0 ),
        .O(\outr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0037040001200074)) 
    \outr[3]_i_50 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_65_n_0 ),
        .I4(\outr[3]_i_67_n_0 ),
        .I5(\outr[3]_i_66_n_0 ),
        .O(\outr[3]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h00709D020100007D)) 
    \outr[3]_i_51 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_65_n_0 ),
        .I4(\outr[3]_i_67_n_0 ),
        .I5(\outr[3]_i_66_n_0 ),
        .O(\outr[3]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h0000000022400141)) 
    \outr[3]_i_52 
       (.I0(\outr[3]_i_65_n_0 ),
        .I1(\outr[3]_i_66_n_0 ),
        .I2(\outr[3]_i_67_n_0 ),
        .I3(sel[3]),
        .I4(sel[4]),
        .I5(sel[5]),
        .O(\outr[3]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'h0014260707032753)) 
    \outr[3]_i_53 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_65_n_0 ),
        .I4(\outr[3]_i_66_n_0 ),
        .I5(\outr[3]_i_67_n_0 ),
        .O(\outr[3]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'h00E495EDE4EFE492)) 
    \outr[3]_i_54 
       (.I0(sel[5]),
        .I1(sel[4]),
        .I2(sel[3]),
        .I3(\outr[3]_i_67_n_0 ),
        .I4(\outr[3]_i_65_n_0 ),
        .I5(\outr[3]_i_66_n_0 ),
        .O(\outr[3]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'h000000000015FFEE)) 
    \outr[3]_i_55 
       (.I0(\hc_reg_n_0_[3] ),
        .I1(\hc_reg_n_0_[2] ),
        .I2(\hc_reg_n_0_[1] ),
        .I3(\hc_reg_n_0_[4] ),
        .I4(\hc_reg_n_0_[5] ),
        .I5(\outr[3]_i_56_n_0 ),
        .O(\outr[3]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEAAAAAAAB)) 
    \outr[3]_i_56 
       (.I0(\hc_reg_n_0_[7] ),
        .I1(\hc_reg_n_0_[5] ),
        .I2(\hc_reg_n_0_[3] ),
        .I3(\hc_reg_n_0_[2] ),
        .I4(\hc_reg_n_0_[4] ),
        .I5(\hc_reg_n_0_[6] ),
        .O(\outr[3]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'hF0FFFFFFFFFFFFBB)) 
    \outr[3]_i_58 
       (.I0(\vc[6]_i_2_n_0 ),
        .I1(\outr[3]_i_90_n_0 ),
        .I2(\outr[3]_i_91_n_0 ),
        .I3(\vc_reg_n_0_[4] ),
        .I4(\vc_reg_n_0_[5] ),
        .I5(\vc_reg_n_0_[6] ),
        .O(\outr[3]_i_58_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \outr[3]_i_59 
       (.I0(\hc_reg_n_0_[2] ),
        .I1(\hc_reg_n_0_[4] ),
        .I2(\hc_reg_n_0_[3] ),
        .I3(\hc_reg_n_0_[6] ),
        .I4(\hc_reg_n_0_[5] ),
        .O(\outr[3]_i_59_n_0 ));
  LUT5 #(
    .INIT(32'hCFF2CFC2)) 
    \outr[3]_i_6 
       (.I0(\outr[3]_i_8_n_0 ),
        .I1(\outr[3]_i_21_n_0 ),
        .I2(\outr[3]_i_22_n_0 ),
        .I3(\outr[3]_i_23_n_0 ),
        .I4(\outr[3]_i_20_n_0 ),
        .O(\outr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    \outr[3]_i_60 
       (.I0(\hc_reg_n_0_[7] ),
        .I1(\hc_reg_n_0_[3] ),
        .I2(\hc_reg_n_0_[2] ),
        .I3(\hc_reg_n_0_[4] ),
        .I4(\hc_reg_n_0_[5] ),
        .I5(\hc_reg_n_0_[6] ),
        .O(\outr[3]_i_60_n_0 ));
  LUT5 #(
    .INIT(32'h00004540)) 
    \outr[3]_i_61 
       (.I0(sel[5]),
        .I1(\outr[3]_i_92_n_0 ),
        .I2(sel[4]),
        .I3(\outr[3]_i_93_n_0 ),
        .I4(sel[6]),
        .O(\outr[3]_i_61_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \outr[3]_i_62 
       (.I0(\hc_reg_n_0_[0] ),
        .I1(\outr[2]_i_4_n_0 ),
        .I2(\hc_reg_n_0_[1] ),
        .O(\outr[3]_i_62_n_0 ));
  LUT5 #(
    .INIT(32'h00004540)) 
    \outr[3]_i_63 
       (.I0(sel[5]),
        .I1(\outr[3]_i_92_n_0 ),
        .I2(sel[4]),
        .I3(\outr[3]_i_94_n_0 ),
        .I4(sel[6]),
        .O(\outr[3]_i_63_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h090F)) 
    \outr[3]_i_65 
       (.I0(\vc_reg_n_0_[2] ),
        .I1(\outr[3]_i_34_n_0 ),
        .I2(\vc_reg_n_0_[1] ),
        .I3(\vc_reg_n_0_[3] ),
        .O(\outr[3]_i_65_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'hC314)) 
    \outr[3]_i_66 
       (.I0(\vc_reg_n_0_[3] ),
        .I1(\vc_reg_n_0_[2] ),
        .I2(\outr[3]_i_34_n_0 ),
        .I3(\vc_reg_n_0_[1] ),
        .O(\outr[3]_i_66_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h3264)) 
    \outr[3]_i_67 
       (.I0(\outr[3]_i_34_n_0 ),
        .I1(\vc_reg_n_0_[3] ),
        .I2(\vc_reg_n_0_[1] ),
        .I3(\vc_reg_n_0_[2] ),
        .O(\outr[3]_i_67_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \outr[3]_i_68 
       (.I0(\outr[3]_i_95_n_0 ),
        .I1(\mode_reg_n_0_[0] ),
        .I2(\outr[3]_i_96_n_0 ),
        .I3(\outr[3]_i_34_n_0 ),
        .I4(\outr[3]_i_97_n_0 ),
        .O(sel[4]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFE000000)) 
    \outr[3]_i_69 
       (.I0(\outr[3]_i_98_n_0 ),
        .I1(\mode_reg_n_0_[1] ),
        .I2(\mode_reg_n_0_[0] ),
        .I3(\outr[3]_i_34_n_0 ),
        .I4(\outr[3]_i_99_n_0 ),
        .I5(\outr[3]_i_100_n_0 ),
        .O(sel[3]));
  LUT6 #(
    .INIT(64'hF5F1F1F1F5F1F1FF)) 
    \outr[3]_i_7 
       (.I0(\outr[3]_i_24_n_0 ),
        .I1(\outr[3]_i_16_n_0 ),
        .I2(\outr[3]_i_25_n_0 ),
        .I3(\outr[3]_i_26_n_0 ),
        .I4(\outr[3]_i_27_n_0 ),
        .I5(\outr[3]_i_28_n_0 ),
        .O(\outr[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h7F70FFFF7F700000)) 
    \outr[3]_i_70 
       (.I0(\outr[3]_i_88_n_0 ),
        .I1(\outr[3]_i_39_n_0 ),
        .I2(\mode_reg_n_0_[0] ),
        .I3(\outr[3]_i_101_n_0 ),
        .I4(\outr[3]_i_34_n_0 ),
        .I5(\outr[3]_i_102_n_0 ),
        .O(sel[5]));
  LUT4 #(
    .INIT(16'h199F)) 
    \outr[3]_i_71 
       (.I0(\user_code_reg_n_0_[0] ),
        .I1(\user_code_reg_n_0_[1] ),
        .I2(\outr[2]_i_4_n_0 ),
        .I3(\outr[3]_i_55_n_0 ),
        .O(\outr[3]_i_71_n_0 ));
  LUT6 #(
    .INIT(64'h3333F0F0FF44B0B0)) 
    \outr[3]_i_72 
       (.I0(\outr[3]_i_40_n_0 ),
        .I1(\outr[3]_i_42_n_0 ),
        .I2(\outr[3]_i_36_n_0 ),
        .I3(\outr[3]_i_89_n_0 ),
        .I4(\mode_reg_n_0_[1] ),
        .I5(\mode_reg_n_0_[0] ),
        .O(\outr[3]_i_72_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h00800000)) 
    \outr[3]_i_73 
       (.I0(\hc_reg_n_0_[6] ),
        .I1(\hc_reg_n_0_[5] ),
        .I2(\hc_reg_n_0_[4] ),
        .I3(\outr[3]_i_103_n_0 ),
        .I4(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_73_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEFFEFFFFFFFFF)) 
    \outr[3]_i_74 
       (.I0(\vc_reg_n_0_[8] ),
        .I1(\outr[3]_i_104_n_0 ),
        .I2(\vc_reg_n_0_[3] ),
        .I3(\outr[3]_i_105_n_0 ),
        .I4(\vc_reg_n_0_[4] ),
        .I5(\vc_reg_n_0_[7] ),
        .O(\outr[3]_i_74_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \outr[3]_i_75 
       (.I0(\hc_reg_n_0_[6] ),
        .I1(\hc_reg_n_0_[5] ),
        .I2(\hc_reg_n_0_[4] ),
        .I3(\hc[8]_i_2_n_0 ),
        .I4(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_75_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \outr[3]_i_76 
       (.I0(\hc_reg_n_0_[3] ),
        .I1(\hc_reg_n_0_[2] ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[1] ),
        .O(\outr[3]_i_76_n_0 ));
  LUT6 #(
    .INIT(64'hFE00000000000000)) 
    \outr[3]_i_77 
       (.I0(\hc_reg_n_0_[1] ),
        .I1(\hc_reg_n_0_[0] ),
        .I2(\hc_reg_n_0_[2] ),
        .I3(\hc_reg_n_0_[4] ),
        .I4(\hc_reg_n_0_[3] ),
        .I5(\hc_reg_n_0_[5] ),
        .O(\outr[3]_i_77_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hA9)) 
    \outr[3]_i_78 
       (.I0(\hc_reg_n_0_[2] ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .O(\outr[3]_i_78_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h5556)) 
    \outr[3]_i_79 
       (.I0(\hc_reg_n_0_[3] ),
        .I1(\hc_reg_n_0_[2] ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[1] ),
        .O(\outr[3]_i_79_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \outr[3]_i_8 
       (.I0(\outr[3]_i_29_n_0 ),
        .I1(\outr[3]_i_30_n_0 ),
        .I2(\outr[3]_i_31_n_0 ),
        .I3(sel[6]),
        .I4(\outr[3]_i_33_n_0 ),
        .O(\outr[3]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h00008808AAAAAAAA)) 
    \outr[3]_i_80 
       (.I0(\outr[3]_i_36_n_0 ),
        .I1(\outr[3]_i_86_n_0 ),
        .I2(\outr[3]_i_78_n_0 ),
        .I3(\outr[3]_i_106_n_0 ),
        .I4(\outr[3]_i_84_n_0 ),
        .I5(\outr[3]_i_83_n_0 ),
        .O(\outr[3]_i_80_n_0 ));
  LUT6 #(
    .INIT(64'h2000000045555555)) 
    \outr[3]_i_81 
       (.I0(\hc_reg_n_0_[7] ),
        .I1(\outr[3]_i_103_n_0 ),
        .I2(\hc_reg_n_0_[4] ),
        .I3(\hc_reg_n_0_[3] ),
        .I4(\hc_reg_n_0_[5] ),
        .I5(\hc_reg_n_0_[6] ),
        .O(\outr[3]_i_81_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hAAA95555)) 
    \outr[3]_i_82 
       (.I0(\hc_reg_n_0_[4] ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[2] ),
        .I4(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_82_n_0 ));
  LUT6 #(
    .INIT(64'hFE7EEEFEAAAAAAAA)) 
    \outr[3]_i_83 
       (.I0(\hc_reg_n_0_[7] ),
        .I1(\hc_reg_n_0_[5] ),
        .I2(\hc_reg_n_0_[4] ),
        .I3(\outr[3]_i_103_n_0 ),
        .I4(\hc_reg_n_0_[3] ),
        .I5(\hc_reg_n_0_[6] ),
        .O(\outr[3]_i_83_n_0 ));
  LUT6 #(
    .INIT(64'hA6AAAAAAAAAAAAAA)) 
    \outr[3]_i_84 
       (.I0(\hc_reg_n_0_[7] ),
        .I1(\hc_reg_n_0_[3] ),
        .I2(\outr[3]_i_103_n_0 ),
        .I3(\hc_reg_n_0_[4] ),
        .I4(\hc_reg_n_0_[5] ),
        .I5(\hc_reg_n_0_[6] ),
        .O(\outr[3]_i_84_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h0002A800)) 
    \outr[3]_i_85 
       (.I0(\hc_reg_n_0_[4] ),
        .I1(\hc_reg_n_0_[1] ),
        .I2(\hc_reg_n_0_[0] ),
        .I3(\hc_reg_n_0_[2] ),
        .I4(\hc_reg_n_0_[3] ),
        .O(\outr[3]_i_85_n_0 ));
  LUT6 #(
    .INIT(64'h8088808808008808)) 
    \outr[3]_i_86 
       (.I0(\hc_reg_n_0_[5] ),
        .I1(\hc_reg_n_0_[6] ),
        .I2(\outr[3]_i_103_n_0 ),
        .I3(\hc_reg_n_0_[3] ),
        .I4(\outr[3]_i_107_n_0 ),
        .I5(\hc_reg_n_0_[4] ),
        .O(\outr[3]_i_86_n_0 ));
  LUT6 #(
    .INIT(64'h0000000090090909)) 
    \outr[3]_i_87 
       (.I0(\hc_reg_n_0_[6] ),
        .I1(\outr[3]_i_77_n_0 ),
        .I2(\hc_reg_n_0_[7] ),
        .I3(\outr[3]_i_76_n_0 ),
        .I4(\hc[8]_i_3_n_0 ),
        .I5(\outr[3]_i_108_n_0 ),
        .O(\outr[3]_i_87_n_0 ));
  LUT6 #(
    .INIT(64'h5A4A4A6AAAAAAAAA)) 
    \outr[3]_i_88 
       (.I0(\hc_reg_n_0_[5] ),
        .I1(\hc_reg_n_0_[2] ),
        .I2(\hc_reg_n_0_[3] ),
        .I3(\hc_reg_n_0_[1] ),
        .I4(\hc_reg_n_0_[0] ),
        .I5(\hc_reg_n_0_[4] ),
        .O(\outr[3]_i_88_n_0 ));
  LUT6 #(
    .INIT(64'h7878787878FF7878)) 
    \outr[3]_i_89 
       (.I0(\hc[8]_i_3_n_0 ),
        .I1(\outr[3]_i_76_n_0 ),
        .I2(\hc_reg_n_0_[7] ),
        .I3(\outr[3]_i_109_n_0 ),
        .I4(\hc_reg_n_0_[6] ),
        .I5(\outr[3]_i_110_n_0 ),
        .O(\outr[3]_i_89_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h02FF)) 
    \outr[3]_i_9 
       (.I0(\vc_reg_n_0_[3] ),
        .I1(\vc_reg_n_0_[2] ),
        .I2(\vc_reg_n_0_[1] ),
        .I3(\outr[3]_i_34_n_0 ),
        .O(\outr[3]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \outr[3]_i_90 
       (.I0(\vc_reg_n_0_[8] ),
        .I1(\vc_reg_n_0_[7] ),
        .O(\outr[3]_i_90_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'hBFFFFFFF)) 
    \outr[3]_i_91 
       (.I0(\vc_reg_n_0_[7] ),
        .I1(\vc_reg_n_0_[8] ),
        .I2(\vc_reg_n_0_[1] ),
        .I3(\vc_reg_n_0_[3] ),
        .I4(\vc_reg_n_0_[2] ),
        .O(\outr[3]_i_91_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FF0000F4)) 
    \outr[3]_i_92 
       (.I0(\outr[3]_i_111_n_0 ),
        .I1(\outr[3]_i_99_n_0 ),
        .I2(\outr[3]_i_100_n_0 ),
        .I3(\outr[3]_i_66_n_0 ),
        .I4(\outr[3]_i_67_n_0 ),
        .I5(\outr[3]_i_65_n_0 ),
        .O(\outr[3]_i_92_n_0 ));
  LUT6 #(
    .INIT(64'h00F40000000B0BF4)) 
    \outr[3]_i_93 
       (.I0(\outr[3]_i_111_n_0 ),
        .I1(\outr[3]_i_99_n_0 ),
        .I2(\outr[3]_i_100_n_0 ),
        .I3(\outr[3]_i_67_n_0 ),
        .I4(\outr[3]_i_66_n_0 ),
        .I5(\outr[3]_i_65_n_0 ),
        .O(\outr[3]_i_93_n_0 ));
  LUT6 #(
    .INIT(64'h5510000000CF5510)) 
    \outr[3]_i_94 
       (.I0(\outr[3]_i_67_n_0 ),
        .I1(\outr[3]_i_111_n_0 ),
        .I2(\outr[3]_i_99_n_0 ),
        .I3(\outr[3]_i_100_n_0 ),
        .I4(\outr[3]_i_65_n_0 ),
        .I5(\outr[3]_i_66_n_0 ),
        .O(\outr[3]_i_94_n_0 ));
  LUT5 #(
    .INIT(32'h2F22DDDD)) 
    \outr[3]_i_95 
       (.I0(\outr[3]_i_81_n_0 ),
        .I1(\outr[3]_i_108_n_0 ),
        .I2(\outr[3]_i_42_n_0 ),
        .I3(\outr[3]_i_40_n_0 ),
        .I4(\mode_reg_n_0_[1] ),
        .O(\outr[3]_i_95_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hEFE0EFEF)) 
    \outr[3]_i_96 
       (.I0(\outr[3]_i_89_n_0 ),
        .I1(\outr[3]_i_40_n_0 ),
        .I2(\mode_reg_n_0_[1] ),
        .I3(\outr[3]_i_112_n_0 ),
        .I4(\outr[3]_i_42_n_0 ),
        .O(\outr[3]_i_96_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hABD7)) 
    \outr[3]_i_97 
       (.I0(\user_code_reg_n_0_[0] ),
        .I1(\outr[2]_i_4_n_0 ),
        .I2(\outr[3]_i_55_n_0 ),
        .I3(\user_code_reg_n_0_[1] ),
        .O(\outr[3]_i_97_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \outr[3]_i_98 
       (.I0(\outr[3]_i_89_n_0 ),
        .I1(\outr[3]_i_40_n_0 ),
        .O(\outr[3]_i_98_n_0 ));
  LUT6 #(
    .INIT(64'hFC3F3F3F4F7F4F4F)) 
    \outr[3]_i_99 
       (.I0(\outr[3]_i_89_n_0 ),
        .I1(\outr[3]_i_36_n_0 ),
        .I2(\mode_reg_n_0_[1] ),
        .I3(\outr[3]_i_42_n_0 ),
        .I4(\outr[3]_i_40_n_0 ),
        .I5(\mode_reg_n_0_[0] ),
        .O(\outr[3]_i_99_n_0 ));
  FDRE \outr_reg[2] 
       (.C(pclk),
        .CE(1'b1),
        .D(pixel_on),
        .Q(vga_r[0]),
        .R(\outr[3]_i_1_n_0 ));
  FDRE \outr_reg[3] 
       (.C(pclk),
        .CE(1'b1),
        .D(\outr[3]_i_2_n_0 ),
        .Q(vga_r[1]),
        .R(\outr[3]_i_1_n_0 ));
  MUXF7 \outr_reg[3]_i_32 
       (.I0(\outr[3]_i_71_n_0 ),
        .I1(\outr[3]_i_72_n_0 ),
        .O(sel[6]),
        .S(\outr[3]_i_34_n_0 ));
  MUXF7 \outr_reg[3]_i_57 
       (.I0(\outr[3]_i_45_n_0 ),
        .I1(\outr[3]_i_44_n_0 ),
        .O(\outr_reg[3]_i_57_n_0 ),
        .S(sel[6]));
  MUXF7 \outr_reg[3]_i_64 
       (.I0(\outr[3]_i_51_n_0 ),
        .I1(\outr[3]_i_50_n_0 ),
        .O(\outr_reg[3]_i_64_n_0 ),
        .S(sel[6]));
  LUT1 #(
    .INIT(2'h1)) 
    pclk_d_i_1
       (.I0(pclk),
        .O(pclk_d_i_1_n_0));
  FDRE pclk_d_reg
       (.C(clk),
        .CE(1'b1),
        .D(pclk_d_i_1_n_0),
        .Q(pclk),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    \s_axi_rdata[0]_INST_0 
       (.I0(\mode_reg_n_0_[0] ),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\user_code_reg_n_0_[0] ),
        .O(s_axi_rdata[0]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    \s_axi_rdata[1]_INST_0 
       (.I0(\mode_reg_n_0_[1] ),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\user_code_reg_n_0_[1] ),
        .O(s_axi_rdata[1]));
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    \user_code[0]_i_1 
       (.I0(s_axi_wdata[0]),
        .I1(s_axi_wvalid),
        .I2(s_axi_awaddr[1]),
        .I3(s_axi_awaddr[0]),
        .I4(\user_code_reg_n_0_[0] ),
        .O(\user_code[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \user_code[1]_i_1 
       (.I0(rst),
        .O(\user_code[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    \user_code[1]_i_2 
       (.I0(s_axi_wdata[1]),
        .I1(s_axi_wvalid),
        .I2(s_axi_awaddr[1]),
        .I3(s_axi_awaddr[0]),
        .I4(\user_code_reg_n_0_[1] ),
        .O(\user_code[1]_i_2_n_0 ));
  FDRE \user_code_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\user_code[0]_i_1_n_0 ),
        .Q(\user_code_reg_n_0_[0] ),
        .R(\user_code[1]_i_1_n_0 ));
  FDRE \user_code_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\user_code[1]_i_2_n_0 ),
        .Q(\user_code_reg_n_0_[1] ),
        .R(\user_code[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \vc[0]_i_1 
       (.I0(\vc_reg_n_0_[0] ),
        .I1(\vc[0]_i_2_n_0 ),
        .O(\vc[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0002000000000000)) 
    \vc[0]_i_2 
       (.I0(\vc_reg_n_0_[2] ),
        .I1(\vc_reg_n_0_[1] ),
        .I2(\vc_reg_n_0_[8] ),
        .I3(\vc_reg_n_0_[7] ),
        .I4(\vc[9]_i_4_n_0 ),
        .I5(\vc_reg_n_0_[9] ),
        .O(\vc[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \vc[1]_i_1 
       (.I0(\vc_reg_n_0_[1] ),
        .I1(\vc_reg_n_0_[0] ),
        .O(\vc[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h34C4)) 
    \vc[2]_i_1 
       (.I0(\vc[2]_i_2_n_0 ),
        .I1(\vc_reg_n_0_[2] ),
        .I2(\vc_reg_n_0_[0] ),
        .I3(\vc_reg_n_0_[1] ),
        .O(\vc[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h01000000)) 
    \vc[2]_i_2 
       (.I0(\vc_reg_n_0_[8] ),
        .I1(\vc_reg_n_0_[7] ),
        .I2(\vc_reg_n_0_[1] ),
        .I3(\vc[9]_i_4_n_0 ),
        .I4(\vc_reg_n_0_[9] ),
        .O(\vc[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7878F0F07878F0B0)) 
    \vc[3]_i_1 
       (.I0(\vc_reg_n_0_[0] ),
        .I1(\vc_reg_n_0_[2] ),
        .I2(\vc_reg_n_0_[3] ),
        .I3(\vc[3]_i_2_n_0 ),
        .I4(\vc_reg_n_0_[1] ),
        .I5(\vc[3]_i_3_n_0 ),
        .O(\vc[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \vc[3]_i_2 
       (.I0(\vc_reg_n_0_[8] ),
        .I1(\vc_reg_n_0_[7] ),
        .O(\vc[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \vc[3]_i_3 
       (.I0(\vc_reg_n_0_[9] ),
        .I1(\vc[9]_i_4_n_0 ),
        .O(\vc[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \vc[4]_i_1 
       (.I0(\vc_reg_n_0_[4] ),
        .I1(\vc_reg_n_0_[1] ),
        .I2(\vc_reg_n_0_[0] ),
        .I3(\vc_reg_n_0_[3] ),
        .I4(\vc_reg_n_0_[2] ),
        .O(\vc[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \vc[5]_i_1 
       (.I0(\vc_reg_n_0_[5] ),
        .I1(\vc_reg_n_0_[2] ),
        .I2(\vc_reg_n_0_[3] ),
        .I3(\vc_reg_n_0_[0] ),
        .I4(\vc_reg_n_0_[1] ),
        .I5(\vc_reg_n_0_[4] ),
        .O(\vc[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \vc[6]_i_1 
       (.I0(\vc_reg_n_0_[6] ),
        .I1(\vc_reg_n_0_[4] ),
        .I2(\vc_reg_n_0_[1] ),
        .I3(\vc_reg_n_0_[0] ),
        .I4(\vc[6]_i_2_n_0 ),
        .I5(\vc_reg_n_0_[5] ),
        .O(\vc[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \vc[6]_i_2 
       (.I0(\vc_reg_n_0_[3] ),
        .I1(\vc_reg_n_0_[2] ),
        .O(\vc[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \vc[7]_i_1 
       (.I0(\vc_reg_n_0_[7] ),
        .I1(\vc[8]_i_2_n_0 ),
        .I2(\vc_reg_n_0_[4] ),
        .I3(\vc_reg_n_0_[5] ),
        .I4(\vc_reg_n_0_[6] ),
        .O(\vc[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \vc[8]_i_1 
       (.I0(\vc_reg_n_0_[8] ),
        .I1(\vc_reg_n_0_[6] ),
        .I2(\vc_reg_n_0_[5] ),
        .I3(\vc_reg_n_0_[4] ),
        .I4(\vc[8]_i_2_n_0 ),
        .I5(\vc_reg_n_0_[7] ),
        .O(\vc[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \vc[8]_i_2 
       (.I0(\vc_reg_n_0_[2] ),
        .I1(\vc_reg_n_0_[3] ),
        .I2(\vc_reg_n_0_[0] ),
        .I3(\vc_reg_n_0_[1] ),
        .O(\vc[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000100000)) 
    \vc[9]_i_1 
       (.I0(\hc[5]_i_2_n_0 ),
        .I1(\hc_reg_n_0_[5] ),
        .I2(\hc_reg_n_0_[9] ),
        .I3(\hc_reg_n_0_[6] ),
        .I4(\hc_reg_n_0_[8] ),
        .I5(\hc_reg_n_0_[7] ),
        .O(vc));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h00FFEF00)) 
    \vc[9]_i_2 
       (.I0(\vc_reg_n_0_[0] ),
        .I1(\vc[9]_i_3_n_0 ),
        .I2(\vc[9]_i_4_n_0 ),
        .I3(\vc_reg_n_0_[9] ),
        .I4(\vc[9]_i_5_n_0 ),
        .O(\vc[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hFEFF)) 
    \vc[9]_i_3 
       (.I0(\vc_reg_n_0_[7] ),
        .I1(\vc_reg_n_0_[8] ),
        .I2(\vc_reg_n_0_[1] ),
        .I3(\vc_reg_n_0_[2] ),
        .O(\vc[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00000000000D0000)) 
    \vc[9]_i_4 
       (.I0(\vc_reg_n_0_[6] ),
        .I1(\vc_reg_n_0_[7] ),
        .I2(\vc_reg_n_0_[8] ),
        .I3(\vc_reg_n_0_[4] ),
        .I4(\vc_reg_n_0_[3] ),
        .I5(\vc_reg_n_0_[5] ),
        .O(\vc[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \vc[9]_i_5 
       (.I0(\vc_reg_n_0_[7] ),
        .I1(\vc_reg_n_0_[8] ),
        .I2(\vc[8]_i_2_n_0 ),
        .I3(\vc_reg_n_0_[4] ),
        .I4(\vc_reg_n_0_[5] ),
        .I5(\vc_reg_n_0_[6] ),
        .O(\vc[9]_i_5_n_0 ));
  FDRE \vc_reg[0] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[0]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \vc_reg[1] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[1]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \vc_reg[2] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[2]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \vc_reg[3] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[3]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \vc_reg[4] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[4]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \vc_reg[5] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[5]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \vc_reg[6] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[6]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \vc_reg[7] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[7]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \vc_reg[8] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[8]_i_1_n_0 ),
        .Q(\vc_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \vc_reg[9] 
       (.C(pclk),
        .CE(vc),
        .D(\vc[9]_i_2_n_0 ),
        .Q(\vc_reg_n_0_[9] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFDFDFDFDFDFDFFF)) 
    vga_hs_INST_0
       (.I0(\hc_reg_n_0_[9] ),
        .I1(\hc_reg_n_0_[8] ),
        .I2(\hc_reg_n_0_[7] ),
        .I3(\hc_reg_n_0_[4] ),
        .I4(\hc_reg_n_0_[5] ),
        .I5(\hc_reg_n_0_[6] ),
        .O(vga_hs));
  LUT6 #(
    .INIT(64'hFFFFFFF7FFFFFFFF)) 
    vga_vs_INST_0
       (.I0(vga_vs_INST_0_i_1_n_0),
        .I1(\vc_reg_n_0_[1] ),
        .I2(\vc_reg_n_0_[9] ),
        .I3(\vc_reg_n_0_[2] ),
        .I4(\vc_reg_n_0_[4] ),
        .I5(\vc_reg_n_0_[3] ),
        .O(vga_vs));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    vga_vs_INST_0_i_1
       (.I0(\vc_reg_n_0_[7] ),
        .I1(\vc_reg_n_0_[8] ),
        .I2(\vc_reg_n_0_[5] ),
        .I3(\vc_reg_n_0_[6] ),
        .O(vga_vs_INST_0_i_1_n_0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
