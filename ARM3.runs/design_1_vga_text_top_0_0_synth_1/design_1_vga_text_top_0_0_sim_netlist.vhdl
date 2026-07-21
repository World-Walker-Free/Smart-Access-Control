-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Thu Jul  9 10:46:11 2026
-- Host        : akr running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_vga_text_top_0_0_sim_netlist.vhdl
-- Design      : design_1_vga_text_top_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_text_top is
  port (
    vga_r : out STD_LOGIC_VECTOR ( 1 downto 0 );
    vga_g : out STD_LOGIC_VECTOR ( 2 downto 0 );
    vga_b : out STD_LOGIC_VECTOR ( 1 downto 0 );
    vga_hs : out STD_LOGIC;
    vga_vs : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_wdata : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    clk : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    rst : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_text_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_text_top is
  signal hc : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \hc[2]_i_1_n_0\ : STD_LOGIC;
  signal \hc[5]_i_2_n_0\ : STD_LOGIC;
  signal \hc[8]_i_2_n_0\ : STD_LOGIC;
  signal \hc[8]_i_3_n_0\ : STD_LOGIC;
  signal \hc[9]_i_2_n_0\ : STD_LOGIC;
  signal \hc[9]_i_3_n_0\ : STD_LOGIC;
  signal \hc_reg_n_0_[0]\ : STD_LOGIC;
  signal \hc_reg_n_0_[1]\ : STD_LOGIC;
  signal \hc_reg_n_0_[2]\ : STD_LOGIC;
  signal \hc_reg_n_0_[3]\ : STD_LOGIC;
  signal \hc_reg_n_0_[4]\ : STD_LOGIC;
  signal \hc_reg_n_0_[5]\ : STD_LOGIC;
  signal \hc_reg_n_0_[6]\ : STD_LOGIC;
  signal \hc_reg_n_0_[7]\ : STD_LOGIC;
  signal \hc_reg_n_0_[8]\ : STD_LOGIC;
  signal \hc_reg_n_0_[9]\ : STD_LOGIC;
  signal \mode[0]_i_1_n_0\ : STD_LOGIC;
  signal \mode[1]_i_1_n_0\ : STD_LOGIC;
  signal \mode_reg_n_0_[0]\ : STD_LOGIC;
  signal \mode_reg_n_0_[1]\ : STD_LOGIC;
  signal \outb[2]_i_1_n_0\ : STD_LOGIC;
  signal \outb[3]_i_1_n_0\ : STD_LOGIC;
  signal \outb[3]_i_2_n_0\ : STD_LOGIC;
  signal \outb[3]_i_3_n_0\ : STD_LOGIC;
  signal \outb[3]_i_4_n_0\ : STD_LOGIC;
  signal \outb[3]_i_5_n_0\ : STD_LOGIC;
  signal \outb[3]_i_6_n_0\ : STD_LOGIC;
  signal \outb[3]_i_8_n_0\ : STD_LOGIC;
  signal \outb_reg[3]_i_7_n_0\ : STD_LOGIC;
  signal \outg[1]_i_1_n_0\ : STD_LOGIC;
  signal \outg[2]_i_1_n_0\ : STD_LOGIC;
  signal \outg[2]_i_2_n_0\ : STD_LOGIC;
  signal \outg[3]_i_1_n_0\ : STD_LOGIC;
  signal \outg[3]_i_2_n_0\ : STD_LOGIC;
  signal \outr[2]_i_2_n_0\ : STD_LOGIC;
  signal \outr[2]_i_3_n_0\ : STD_LOGIC;
  signal \outr[2]_i_4_n_0\ : STD_LOGIC;
  signal \outr[2]_i_5_n_0\ : STD_LOGIC;
  signal \outr[3]_i_100_n_0\ : STD_LOGIC;
  signal \outr[3]_i_101_n_0\ : STD_LOGIC;
  signal \outr[3]_i_102_n_0\ : STD_LOGIC;
  signal \outr[3]_i_103_n_0\ : STD_LOGIC;
  signal \outr[3]_i_104_n_0\ : STD_LOGIC;
  signal \outr[3]_i_105_n_0\ : STD_LOGIC;
  signal \outr[3]_i_106_n_0\ : STD_LOGIC;
  signal \outr[3]_i_107_n_0\ : STD_LOGIC;
  signal \outr[3]_i_108_n_0\ : STD_LOGIC;
  signal \outr[3]_i_109_n_0\ : STD_LOGIC;
  signal \outr[3]_i_10_n_0\ : STD_LOGIC;
  signal \outr[3]_i_110_n_0\ : STD_LOGIC;
  signal \outr[3]_i_111_n_0\ : STD_LOGIC;
  signal \outr[3]_i_112_n_0\ : STD_LOGIC;
  signal \outr[3]_i_113_n_0\ : STD_LOGIC;
  signal \outr[3]_i_114_n_0\ : STD_LOGIC;
  signal \outr[3]_i_11_n_0\ : STD_LOGIC;
  signal \outr[3]_i_12_n_0\ : STD_LOGIC;
  signal \outr[3]_i_13_n_0\ : STD_LOGIC;
  signal \outr[3]_i_14_n_0\ : STD_LOGIC;
  signal \outr[3]_i_15_n_0\ : STD_LOGIC;
  signal \outr[3]_i_16_n_0\ : STD_LOGIC;
  signal \outr[3]_i_17_n_0\ : STD_LOGIC;
  signal \outr[3]_i_18_n_0\ : STD_LOGIC;
  signal \outr[3]_i_19_n_0\ : STD_LOGIC;
  signal \outr[3]_i_1_n_0\ : STD_LOGIC;
  signal \outr[3]_i_20_n_0\ : STD_LOGIC;
  signal \outr[3]_i_21_n_0\ : STD_LOGIC;
  signal \outr[3]_i_22_n_0\ : STD_LOGIC;
  signal \outr[3]_i_23_n_0\ : STD_LOGIC;
  signal \outr[3]_i_24_n_0\ : STD_LOGIC;
  signal \outr[3]_i_25_n_0\ : STD_LOGIC;
  signal \outr[3]_i_26_n_0\ : STD_LOGIC;
  signal \outr[3]_i_27_n_0\ : STD_LOGIC;
  signal \outr[3]_i_28_n_0\ : STD_LOGIC;
  signal \outr[3]_i_29_n_0\ : STD_LOGIC;
  signal \outr[3]_i_2_n_0\ : STD_LOGIC;
  signal \outr[3]_i_30_n_0\ : STD_LOGIC;
  signal \outr[3]_i_31_n_0\ : STD_LOGIC;
  signal \outr[3]_i_33_n_0\ : STD_LOGIC;
  signal \outr[3]_i_34_n_0\ : STD_LOGIC;
  signal \outr[3]_i_35_n_0\ : STD_LOGIC;
  signal \outr[3]_i_36_n_0\ : STD_LOGIC;
  signal \outr[3]_i_37_n_0\ : STD_LOGIC;
  signal \outr[3]_i_38_n_0\ : STD_LOGIC;
  signal \outr[3]_i_39_n_0\ : STD_LOGIC;
  signal \outr[3]_i_3_n_0\ : STD_LOGIC;
  signal \outr[3]_i_40_n_0\ : STD_LOGIC;
  signal \outr[3]_i_41_n_0\ : STD_LOGIC;
  signal \outr[3]_i_42_n_0\ : STD_LOGIC;
  signal \outr[3]_i_43_n_0\ : STD_LOGIC;
  signal \outr[3]_i_44_n_0\ : STD_LOGIC;
  signal \outr[3]_i_45_n_0\ : STD_LOGIC;
  signal \outr[3]_i_46_n_0\ : STD_LOGIC;
  signal \outr[3]_i_47_n_0\ : STD_LOGIC;
  signal \outr[3]_i_48_n_0\ : STD_LOGIC;
  signal \outr[3]_i_49_n_0\ : STD_LOGIC;
  signal \outr[3]_i_4_n_0\ : STD_LOGIC;
  signal \outr[3]_i_50_n_0\ : STD_LOGIC;
  signal \outr[3]_i_51_n_0\ : STD_LOGIC;
  signal \outr[3]_i_52_n_0\ : STD_LOGIC;
  signal \outr[3]_i_53_n_0\ : STD_LOGIC;
  signal \outr[3]_i_54_n_0\ : STD_LOGIC;
  signal \outr[3]_i_55_n_0\ : STD_LOGIC;
  signal \outr[3]_i_56_n_0\ : STD_LOGIC;
  signal \outr[3]_i_58_n_0\ : STD_LOGIC;
  signal \outr[3]_i_59_n_0\ : STD_LOGIC;
  signal \outr[3]_i_5_n_0\ : STD_LOGIC;
  signal \outr[3]_i_60_n_0\ : STD_LOGIC;
  signal \outr[3]_i_61_n_0\ : STD_LOGIC;
  signal \outr[3]_i_62_n_0\ : STD_LOGIC;
  signal \outr[3]_i_63_n_0\ : STD_LOGIC;
  signal \outr[3]_i_65_n_0\ : STD_LOGIC;
  signal \outr[3]_i_66_n_0\ : STD_LOGIC;
  signal \outr[3]_i_67_n_0\ : STD_LOGIC;
  signal \outr[3]_i_6_n_0\ : STD_LOGIC;
  signal \outr[3]_i_71_n_0\ : STD_LOGIC;
  signal \outr[3]_i_72_n_0\ : STD_LOGIC;
  signal \outr[3]_i_73_n_0\ : STD_LOGIC;
  signal \outr[3]_i_74_n_0\ : STD_LOGIC;
  signal \outr[3]_i_75_n_0\ : STD_LOGIC;
  signal \outr[3]_i_76_n_0\ : STD_LOGIC;
  signal \outr[3]_i_77_n_0\ : STD_LOGIC;
  signal \outr[3]_i_78_n_0\ : STD_LOGIC;
  signal \outr[3]_i_79_n_0\ : STD_LOGIC;
  signal \outr[3]_i_7_n_0\ : STD_LOGIC;
  signal \outr[3]_i_80_n_0\ : STD_LOGIC;
  signal \outr[3]_i_81_n_0\ : STD_LOGIC;
  signal \outr[3]_i_82_n_0\ : STD_LOGIC;
  signal \outr[3]_i_83_n_0\ : STD_LOGIC;
  signal \outr[3]_i_84_n_0\ : STD_LOGIC;
  signal \outr[3]_i_85_n_0\ : STD_LOGIC;
  signal \outr[3]_i_86_n_0\ : STD_LOGIC;
  signal \outr[3]_i_87_n_0\ : STD_LOGIC;
  signal \outr[3]_i_88_n_0\ : STD_LOGIC;
  signal \outr[3]_i_89_n_0\ : STD_LOGIC;
  signal \outr[3]_i_8_n_0\ : STD_LOGIC;
  signal \outr[3]_i_90_n_0\ : STD_LOGIC;
  signal \outr[3]_i_91_n_0\ : STD_LOGIC;
  signal \outr[3]_i_92_n_0\ : STD_LOGIC;
  signal \outr[3]_i_93_n_0\ : STD_LOGIC;
  signal \outr[3]_i_94_n_0\ : STD_LOGIC;
  signal \outr[3]_i_95_n_0\ : STD_LOGIC;
  signal \outr[3]_i_96_n_0\ : STD_LOGIC;
  signal \outr[3]_i_97_n_0\ : STD_LOGIC;
  signal \outr[3]_i_98_n_0\ : STD_LOGIC;
  signal \outr[3]_i_99_n_0\ : STD_LOGIC;
  signal \outr[3]_i_9_n_0\ : STD_LOGIC;
  signal \outr_reg[3]_i_57_n_0\ : STD_LOGIC;
  signal \outr_reg[3]_i_64_n_0\ : STD_LOGIC;
  signal pclk : STD_LOGIC;
  signal pclk_d_i_1_n_0 : STD_LOGIC;
  signal pixel_on : STD_LOGIC;
  signal sel : STD_LOGIC_VECTOR ( 6 downto 3 );
  signal \user_code[0]_i_1_n_0\ : STD_LOGIC;
  signal \user_code[1]_i_1_n_0\ : STD_LOGIC;
  signal \user_code[1]_i_2_n_0\ : STD_LOGIC;
  signal \user_code_reg_n_0_[0]\ : STD_LOGIC;
  signal \user_code_reg_n_0_[1]\ : STD_LOGIC;
  signal vc : STD_LOGIC;
  signal \vc[0]_i_1_n_0\ : STD_LOGIC;
  signal \vc[0]_i_2_n_0\ : STD_LOGIC;
  signal \vc[1]_i_1_n_0\ : STD_LOGIC;
  signal \vc[2]_i_1_n_0\ : STD_LOGIC;
  signal \vc[2]_i_2_n_0\ : STD_LOGIC;
  signal \vc[3]_i_1_n_0\ : STD_LOGIC;
  signal \vc[3]_i_2_n_0\ : STD_LOGIC;
  signal \vc[3]_i_3_n_0\ : STD_LOGIC;
  signal \vc[4]_i_1_n_0\ : STD_LOGIC;
  signal \vc[5]_i_1_n_0\ : STD_LOGIC;
  signal \vc[6]_i_1_n_0\ : STD_LOGIC;
  signal \vc[6]_i_2_n_0\ : STD_LOGIC;
  signal \vc[7]_i_1_n_0\ : STD_LOGIC;
  signal \vc[8]_i_1_n_0\ : STD_LOGIC;
  signal \vc[8]_i_2_n_0\ : STD_LOGIC;
  signal \vc[9]_i_2_n_0\ : STD_LOGIC;
  signal \vc[9]_i_3_n_0\ : STD_LOGIC;
  signal \vc[9]_i_4_n_0\ : STD_LOGIC;
  signal \vc[9]_i_5_n_0\ : STD_LOGIC;
  signal \vc_reg_n_0_[0]\ : STD_LOGIC;
  signal \vc_reg_n_0_[1]\ : STD_LOGIC;
  signal \vc_reg_n_0_[2]\ : STD_LOGIC;
  signal \vc_reg_n_0_[3]\ : STD_LOGIC;
  signal \vc_reg_n_0_[4]\ : STD_LOGIC;
  signal \vc_reg_n_0_[5]\ : STD_LOGIC;
  signal \vc_reg_n_0_[6]\ : STD_LOGIC;
  signal \vc_reg_n_0_[7]\ : STD_LOGIC;
  signal \vc_reg_n_0_[8]\ : STD_LOGIC;
  signal \vc_reg_n_0_[9]\ : STD_LOGIC;
  signal vga_vs_INST_0_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \hc[0]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \hc[1]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \hc[2]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \hc[3]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \hc[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \hc[5]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \hc[6]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \hc[8]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \hc[8]_i_3\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \outb[3]_i_3\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \outg[2]_i_2\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \outg[3]_i_2\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \outr[3]_i_100\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \outr[3]_i_102\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \outr[3]_i_103\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \outr[3]_i_105\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \outr[3]_i_106\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \outr[3]_i_107\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \outr[3]_i_109\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \outr[3]_i_11\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \outr[3]_i_111\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \outr[3]_i_114\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \outr[3]_i_15\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \outr[3]_i_17\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \outr[3]_i_21\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \outr[3]_i_23\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \outr[3]_i_26\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \outr[3]_i_30\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \outr[3]_i_41\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \outr[3]_i_59\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \outr[3]_i_62\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \outr[3]_i_65\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \outr[3]_i_66\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \outr[3]_i_67\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \outr[3]_i_73\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \outr[3]_i_75\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \outr[3]_i_76\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \outr[3]_i_78\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \outr[3]_i_79\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \outr[3]_i_82\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \outr[3]_i_85\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \outr[3]_i_9\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \outr[3]_i_90\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \outr[3]_i_91\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \outr[3]_i_96\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \outr[3]_i_97\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \outr[3]_i_98\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \s_axi_rdata[0]_INST_0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \s_axi_rdata[1]_INST_0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \vc[1]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \vc[2]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \vc[2]_i_2\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \vc[3]_i_2\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \vc[3]_i_3\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \vc[4]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \vc[7]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \vc[8]_i_2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \vc[9]_i_2\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \vc[9]_i_3\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of vga_vs_INST_0_i_1 : label is "soft_lutpair21";
begin
\hc[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \hc_reg_n_0_[0]\,
      O => hc(0)
    );
\hc[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \hc_reg_n_0_[0]\,
      I1 => \hc_reg_n_0_[1]\,
      O => hc(1)
    );
\hc[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \hc_reg_n_0_[2]\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      O => \hc[2]_i_1_n_0\
    );
\hc[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \hc_reg_n_0_[3]\,
      I1 => \hc_reg_n_0_[0]\,
      I2 => \hc_reg_n_0_[1]\,
      I3 => \hc_reg_n_0_[2]\,
      O => hc(3)
    );
\hc[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \hc_reg_n_0_[4]\,
      I1 => \hc_reg_n_0_[3]\,
      I2 => \hc_reg_n_0_[2]\,
      I3 => \hc_reg_n_0_[1]\,
      I4 => \hc_reg_n_0_[0]\,
      O => hc(4)
    );
\hc[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAA55555155"
    )
        port map (
      I0 => \hc_reg_n_0_[5]\,
      I1 => \hc_reg_n_0_[9]\,
      I2 => \hc_reg_n_0_[6]\,
      I3 => \hc_reg_n_0_[8]\,
      I4 => \hc_reg_n_0_[7]\,
      I5 => \hc[5]_i_2_n_0\,
      O => hc(5)
    );
\hc[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \hc_reg_n_0_[3]\,
      I1 => \hc_reg_n_0_[4]\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[1]\,
      I4 => \hc_reg_n_0_[2]\,
      O => \hc[5]_i_2_n_0\
    );
\hc[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \hc_reg_n_0_[6]\,
      I1 => \hc_reg_n_0_[3]\,
      I2 => \hc_reg_n_0_[4]\,
      I3 => \hc[8]_i_2_n_0\,
      I4 => \hc_reg_n_0_[5]\,
      O => hc(6)
    );
\hc[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \hc_reg_n_0_[7]\,
      I1 => \hc[8]_i_2_n_0\,
      I2 => \hc_reg_n_0_[3]\,
      I3 => \hc_reg_n_0_[4]\,
      I4 => \hc_reg_n_0_[5]\,
      I5 => \hc_reg_n_0_[6]\,
      O => hc(7)
    );
\hc[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1444444444444444"
    )
        port map (
      I0 => vc,
      I1 => \hc_reg_n_0_[8]\,
      I2 => \hc[8]_i_2_n_0\,
      I3 => \hc_reg_n_0_[3]\,
      I4 => \hc[8]_i_3_n_0\,
      I5 => \hc_reg_n_0_[7]\,
      O => hc(8)
    );
\hc[8]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \hc_reg_n_0_[2]\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      O => \hc[8]_i_2_n_0\
    );
\hc[8]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \hc_reg_n_0_[4]\,
      I1 => \hc_reg_n_0_[5]\,
      I2 => \hc_reg_n_0_[6]\,
      O => \hc[8]_i_3_n_0\
    );
\hc[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7878783878787878"
    )
        port map (
      I0 => \hc[9]_i_2_n_0\,
      I1 => \hc_reg_n_0_[8]\,
      I2 => \hc_reg_n_0_[9]\,
      I3 => \hc_reg_n_0_[6]\,
      I4 => \hc_reg_n_0_[7]\,
      I5 => \hc[9]_i_3_n_0\,
      O => hc(9)
    );
\hc[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \hc[8]_i_2_n_0\,
      I1 => \hc_reg_n_0_[3]\,
      I2 => \hc_reg_n_0_[4]\,
      I3 => \hc_reg_n_0_[5]\,
      I4 => \hc_reg_n_0_[6]\,
      I5 => \hc_reg_n_0_[7]\,
      O => \hc[9]_i_2_n_0\
    );
\hc[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000000"
    )
        port map (
      I0 => \hc_reg_n_0_[5]\,
      I1 => \hc_reg_n_0_[2]\,
      I2 => \hc_reg_n_0_[1]\,
      I3 => \hc_reg_n_0_[0]\,
      I4 => \hc_reg_n_0_[4]\,
      I5 => \hc_reg_n_0_[3]\,
      O => \hc[9]_i_3_n_0\
    );
\hc_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(0),
      Q => \hc_reg_n_0_[0]\,
      R => '0'
    );
\hc_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(1),
      Q => \hc_reg_n_0_[1]\,
      R => '0'
    );
\hc_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => \hc[2]_i_1_n_0\,
      Q => \hc_reg_n_0_[2]\,
      R => '0'
    );
\hc_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(3),
      Q => \hc_reg_n_0_[3]\,
      R => '0'
    );
\hc_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(4),
      Q => \hc_reg_n_0_[4]\,
      R => '0'
    );
\hc_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(5),
      Q => \hc_reg_n_0_[5]\,
      R => '0'
    );
\hc_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(6),
      Q => \hc_reg_n_0_[6]\,
      R => '0'
    );
\hc_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(7),
      Q => \hc_reg_n_0_[7]\,
      R => '0'
    );
\hc_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(8),
      Q => \hc_reg_n_0_[8]\,
      R => '0'
    );
\hc_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => hc(9),
      Q => \hc_reg_n_0_[9]\,
      R => '0'
    );
\mode[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_wdata(0),
      I1 => s_axi_wvalid,
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => \mode_reg_n_0_[0]\,
      O => \mode[0]_i_1_n_0\
    );
\mode[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFB0008"
    )
        port map (
      I0 => s_axi_wdata(1),
      I1 => s_axi_wvalid,
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => \mode_reg_n_0_[1]\,
      O => \mode[1]_i_1_n_0\
    );
\mode_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \mode[0]_i_1_n_0\,
      Q => \mode_reg_n_0_[0]\,
      R => \user_code[1]_i_1_n_0\
    );
\mode_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \mode[1]_i_1_n_0\,
      Q => \mode_reg_n_0_[1]\,
      R => \user_code[1]_i_1_n_0\
    );
\outb[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0002000200000002"
    )
        port map (
      I0 => \outr[3]_i_3_n_0\,
      I1 => \outr[3]_i_4_n_0\,
      I2 => \outr[3]_i_5_n_0\,
      I3 => \outr[3]_i_1_n_0\,
      I4 => \outr[3]_i_6_n_0\,
      I5 => \outr[3]_i_7_n_0\,
      O => \outb[2]_i_1_n_0\
    );
\outb[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F400F4000000F4"
    )
        port map (
      I0 => \outb[3]_i_2_n_0\,
      I1 => \outr[3]_i_3_n_0\,
      I2 => \outb[3]_i_3_n_0\,
      I3 => \outr[3]_i_1_n_0\,
      I4 => \outr[3]_i_6_n_0\,
      I5 => \outr[3]_i_7_n_0\,
      O => \outb[3]_i_1_n_0\
    );
\outb[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF00FF47470000"
    )
        port map (
      I0 => \outr[3]_i_20_n_0\,
      I1 => \outr[3]_i_19_n_0\,
      I2 => \outb[3]_i_4_n_0\,
      I3 => \outb[3]_i_5_n_0\,
      I4 => \outr[3]_i_10_n_0\,
      I5 => \outr[3]_i_13_n_0\,
      O => \outb[3]_i_2_n_0\
    );
\outb[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \mode_reg_n_0_[1]\,
      I1 => \mode_reg_n_0_[0]\,
      O => \outb[3]_i_3_n_0\
    );
\outb[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \outr[3]_i_63_n_0\,
      I1 => \outr_reg[3]_i_64_n_0\,
      I2 => \outr[3]_i_17_n_0\,
      I3 => \outr[3]_i_61_n_0\,
      I4 => \outr[3]_i_30_n_0\,
      I5 => \outr_reg[3]_i_57_n_0\,
      O => \outb[3]_i_4_n_0\
    );
\outb[3]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \outr[3]_i_61_n_0\,
      I1 => \outr_reg[3]_i_57_n_0\,
      I2 => \outr[3]_i_15_n_0\,
      I3 => \outb[3]_i_6_n_0\,
      I4 => \outr[3]_i_30_n_0\,
      I5 => \outb_reg[3]_i_7_n_0\,
      O => \outb[3]_i_5_n_0\
    );
\outb[3]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004540"
    )
        port map (
      I0 => sel(5),
      I1 => \outr[3]_i_92_n_0\,
      I2 => sel(4),
      I3 => \outb[3]_i_8_n_0\,
      I4 => sel(6),
      O => \outb[3]_i_6_n_0\
    );
\outb[3]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF0000000000F4"
    )
        port map (
      I0 => \outr[3]_i_111_n_0\,
      I1 => \outr[3]_i_99_n_0\,
      I2 => \outr[3]_i_100_n_0\,
      I3 => \outr[3]_i_67_n_0\,
      I4 => \outr[3]_i_66_n_0\,
      I5 => \outr[3]_i_65_n_0\,
      O => \outb[3]_i_8_n_0\
    );
\outb_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => \outb[2]_i_1_n_0\,
      Q => vga_b(0),
      R => '0'
    );
\outb_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => \outb[3]_i_1_n_0\,
      Q => vga_b(1),
      R => '0'
    );
\outb_reg[3]_i_7\: unisim.vcomponents.MUXF7
     port map (
      I0 => \outr[3]_i_48_n_0\,
      I1 => \outr[3]_i_47_n_0\,
      O => \outb_reg[3]_i_7_n_0\,
      S => sel(6)
    );
\outg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEAAAEFFFFAAAE"
    )
        port map (
      I0 => \mode_reg_n_0_[0]\,
      I1 => \outr[3]_i_3_n_0\,
      I2 => \outr[3]_i_4_n_0\,
      I3 => \outr[3]_i_5_n_0\,
      I4 => \outr[3]_i_6_n_0\,
      I5 => \outr[3]_i_7_n_0\,
      O => \outg[1]_i_1_n_0\
    );
\outg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEAAAEFFFFAAAE"
    )
        port map (
      I0 => \outg[2]_i_2_n_0\,
      I1 => \outr[3]_i_3_n_0\,
      I2 => \outr[3]_i_4_n_0\,
      I3 => \outr[3]_i_5_n_0\,
      I4 => \outr[3]_i_6_n_0\,
      I5 => \outr[3]_i_7_n_0\,
      O => \outg[2]_i_1_n_0\
    );
\outg[2]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \mode_reg_n_0_[1]\,
      I1 => \mode_reg_n_0_[0]\,
      O => \outg[2]_i_2_n_0\
    );
\outg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEAAAEFFFFAAAE"
    )
        port map (
      I0 => \outg[3]_i_2_n_0\,
      I1 => \outr[3]_i_3_n_0\,
      I2 => \outr[3]_i_4_n_0\,
      I3 => \outr[3]_i_5_n_0\,
      I4 => \outr[3]_i_6_n_0\,
      I5 => \outr[3]_i_7_n_0\,
      O => \outg[3]_i_1_n_0\
    );
\outg[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \mode_reg_n_0_[0]\,
      I1 => \mode_reg_n_0_[1]\,
      O => \outg[3]_i_2_n_0\
    );
\outg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => \outg[1]_i_1_n_0\,
      Q => vga_g(0),
      R => \outr[3]_i_1_n_0\
    );
\outg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => \outg[2]_i_1_n_0\,
      Q => vga_g(1),
      R => \outr[3]_i_1_n_0\
    );
\outg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => \outg[3]_i_1_n_0\,
      Q => vga_g(2),
      R => \outr[3]_i_1_n_0\
    );
\outr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"101010FF10101010"
    )
        port map (
      I0 => \outr[2]_i_2_n_0\,
      I1 => \outr[2]_i_3_n_0\,
      I2 => \outr[3]_i_6_n_0\,
      I3 => \outr[3]_i_5_n_0\,
      I4 => \outr[3]_i_4_n_0\,
      I5 => \outr[3]_i_3_n_0\,
      O => pixel_on
    );
\outr[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3550503500000000"
    )
        port map (
      I0 => \outr[3]_i_16_n_0\,
      I1 => \outr[3]_i_14_n_0\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[1]\,
      I4 => \outr[2]_i_4_n_0\,
      I5 => \outr[3]_i_27_n_0\,
      O => \outr[2]_i_2_n_0\
    );
\outr[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0000013D"
    )
        port map (
      I0 => \outr[3]_i_14_n_0\,
      I1 => \hc_reg_n_0_[0]\,
      I2 => \outr[2]_i_5_n_0\,
      I3 => \outr[3]_i_18_n_0\,
      I4 => \outr[3]_i_27_n_0\,
      I5 => \outr[3]_i_25_n_0\,
      O => \outr[2]_i_3_n_0\
    );
\outr[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000F0FADF0"
    )
        port map (
      I0 => \hc_reg_n_0_[5]\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[4]\,
      I3 => \hc_reg_n_0_[2]\,
      I4 => \hc_reg_n_0_[3]\,
      I5 => \outr[3]_i_56_n_0\,
      O => \outr[2]_i_4_n_0\
    );
\outr[2]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \hc_reg_n_0_[1]\,
      I1 => \outr[2]_i_4_n_0\,
      O => \outr[2]_i_5_n_0\
    );
\outr[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEEEA"
    )
        port map (
      I0 => vga_vs_INST_0_i_1_n_0,
      I1 => \hc_reg_n_0_[9]\,
      I2 => \hc_reg_n_0_[7]\,
      I3 => \hc_reg_n_0_[8]\,
      I4 => \vc_reg_n_0_[9]\,
      O => \outr[3]_i_1_n_0\
    );
\outr[3]_i_10\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"11111FF1"
    )
        port map (
      I0 => \outr[3]_i_35_n_0\,
      I1 => \outr[3]_i_36_n_0\,
      I2 => \outr[3]_i_37_n_0\,
      I3 => \outr[3]_i_38_n_0\,
      I4 => \outr[3]_i_39_n_0\,
      O => \outr[3]_i_10_n_0\
    );
\outr[3]_i_100\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00003757"
    )
        port map (
      I0 => \user_code_reg_n_0_[0]\,
      I1 => \outr[3]_i_55_n_0\,
      I2 => \outr[2]_i_4_n_0\,
      I3 => \user_code_reg_n_0_[1]\,
      I4 => \outr[3]_i_34_n_0\,
      O => \outr[3]_i_100_n_0\
    );
\outr[3]_i_101\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8AFF8A00"
    )
        port map (
      I0 => \outr[3]_i_40_n_0\,
      I1 => \outr[3]_i_88_n_0\,
      I2 => \outr[3]_i_81_n_0\,
      I3 => \mode_reg_n_0_[1]\,
      I4 => \outr[3]_i_36_n_0\,
      O => \outr[3]_i_101_n_0\
    );
\outr[3]_i_102\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"311F"
    )
        port map (
      I0 => \user_code_reg_n_0_[1]\,
      I1 => \user_code_reg_n_0_[0]\,
      I2 => \outr[3]_i_55_n_0\,
      I3 => \outr[2]_i_4_n_0\,
      O => \outr[3]_i_102_n_0\
    );
\outr[3]_i_103\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \hc_reg_n_0_[1]\,
      I1 => \hc_reg_n_0_[0]\,
      I2 => \hc_reg_n_0_[2]\,
      O => \outr[3]_i_103_n_0\
    );
\outr[3]_i_104\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \vc_reg_n_0_[9]\,
      I1 => \hc_reg_n_0_[9]\,
      O => \outr[3]_i_104_n_0\
    );
\outr[3]_i_105\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \vc_reg_n_0_[6]\,
      I1 => \vc_reg_n_0_[5]\,
      O => \outr[3]_i_105_n_0\
    );
\outr[3]_i_106\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAA9FFFF"
    )
        port map (
      I0 => \hc_reg_n_0_[3]\,
      I1 => \hc_reg_n_0_[2]\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[1]\,
      I4 => \hc_reg_n_0_[4]\,
      O => \outr[3]_i_106_n_0\
    );
\outr[3]_i_107\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => \hc_reg_n_0_[1]\,
      I1 => \hc_reg_n_0_[0]\,
      I2 => \hc_reg_n_0_[2]\,
      O => \outr[3]_i_107_n_0\
    );
\outr[3]_i_108\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3337373FC4C4C440"
    )
        port map (
      I0 => \hc_reg_n_0_[5]\,
      I1 => \hc_reg_n_0_[3]\,
      I2 => \hc_reg_n_0_[2]\,
      I3 => \hc_reg_n_0_[0]\,
      I4 => \hc_reg_n_0_[1]\,
      I5 => \hc_reg_n_0_[4]\,
      O => \outr[3]_i_108_n_0\
    );
\outr[3]_i_109\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAA80015"
    )
        port map (
      I0 => \hc_reg_n_0_[4]\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[2]\,
      I4 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_109_n_0\
    );
\outr[3]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \hc_reg_n_0_[1]\,
      I1 => \hc_reg_n_0_[0]\,
      I2 => \outr[3]_i_40_n_0\,
      O => \outr[3]_i_11_n_0\
    );
\outr[3]_i_110\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAA9555555555555"
    )
        port map (
      I0 => \hc_reg_n_0_[5]\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[2]\,
      I4 => \hc_reg_n_0_[4]\,
      I5 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_110_n_0\
    );
\outr[3]_i_111\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0001FFFF"
    )
        port map (
      I0 => \outr[3]_i_89_n_0\,
      I1 => \outr[3]_i_40_n_0\,
      I2 => \mode_reg_n_0_[1]\,
      I3 => \mode_reg_n_0_[0]\,
      I4 => \outr[3]_i_34_n_0\,
      O => \outr[3]_i_111_n_0\
    );
\outr[3]_i_112\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FAF0F0F2FAF2FA"
    )
        port map (
      I0 => \outr[3]_i_113_n_0\,
      I1 => \outr[3]_i_110_n_0\,
      I2 => \outr[3]_i_84_n_0\,
      I3 => \outr[3]_i_106_n_0\,
      I4 => \outr[3]_i_78_n_0\,
      I5 => \outr[3]_i_86_n_0\,
      O => \outr[3]_i_112_n_0\
    );
\outr[3]_i_113\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6A6A6A6A6A6A6AAA"
    )
        port map (
      I0 => \hc_reg_n_0_[6]\,
      I1 => \hc_reg_n_0_[5]\,
      I2 => \outr[3]_i_114_n_0\,
      I3 => \hc_reg_n_0_[2]\,
      I4 => \hc_reg_n_0_[0]\,
      I5 => \hc_reg_n_0_[1]\,
      O => \outr[3]_i_113_n_0\
    );
\outr[3]_i_114\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \hc_reg_n_0_[4]\,
      I1 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_114_n_0\
    );
\outr[3]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C03F56A9FC0303FC"
    )
        port map (
      I0 => \outr[3]_i_41_n_0\,
      I1 => \hc_reg_n_0_[0]\,
      I2 => \hc_reg_n_0_[1]\,
      I3 => \hc_reg_n_0_[2]\,
      I4 => \outr[3]_i_42_n_0\,
      I5 => \outr[3]_i_40_n_0\,
      O => \outr[3]_i_12_n_0\
    );
\outr[3]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0036366399990066"
    )
        port map (
      I0 => \outr[3]_i_42_n_0\,
      I1 => \hc_reg_n_0_[2]\,
      I2 => \outr[3]_i_41_n_0\,
      I3 => \hc_reg_n_0_[0]\,
      I4 => \hc_reg_n_0_[1]\,
      I5 => \outr[3]_i_40_n_0\,
      O => \outr[3]_i_13_n_0\
    );
\outr[3]_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \outr[3]_i_43_n_0\,
      I1 => \outr[3]_i_30_n_0\,
      I2 => \outr[3]_i_44_n_0\,
      I3 => sel(6),
      I4 => \outr[3]_i_45_n_0\,
      O => \outr[3]_i_14_n_0\
    );
\outr[3]_i_15\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"09"
    )
        port map (
      I0 => \outr[3]_i_40_n_0\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      O => \outr[3]_i_15_n_0\
    );
\outr[3]_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \outr[3]_i_46_n_0\,
      I1 => \outr[3]_i_30_n_0\,
      I2 => \outr[3]_i_47_n_0\,
      I3 => sel(6),
      I4 => \outr[3]_i_48_n_0\,
      O => \outr[3]_i_16_n_0\
    );
\outr[3]_i_17\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6F"
    )
        port map (
      I0 => \outr[3]_i_40_n_0\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      O => \outr[3]_i_17_n_0\
    );
\outr[3]_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \outr[3]_i_49_n_0\,
      I1 => \outr[3]_i_30_n_0\,
      I2 => \outr[3]_i_50_n_0\,
      I3 => sel(6),
      I4 => \outr[3]_i_51_n_0\,
      O => \outr[3]_i_18_n_0\
    );
\outr[3]_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9CFF3663999999FF"
    )
        port map (
      I0 => \outr[3]_i_42_n_0\,
      I1 => \hc_reg_n_0_[2]\,
      I2 => \outr[3]_i_41_n_0\,
      I3 => \hc_reg_n_0_[0]\,
      I4 => \hc_reg_n_0_[1]\,
      I5 => \outr[3]_i_40_n_0\,
      O => \outr[3]_i_19_n_0\
    );
\outr[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEAAAEFFFFAAAE"
    )
        port map (
      I0 => \mode_reg_n_0_[1]\,
      I1 => \outr[3]_i_3_n_0\,
      I2 => \outr[3]_i_4_n_0\,
      I3 => \outr[3]_i_5_n_0\,
      I4 => \outr[3]_i_6_n_0\,
      I5 => \outr[3]_i_7_n_0\,
      O => \outr[3]_i_2_n_0\
    );
\outr[3]_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \outr[3]_i_52_n_0\,
      I1 => \outr[3]_i_30_n_0\,
      I2 => \outr[3]_i_53_n_0\,
      I3 => sel(6),
      I4 => \outr[3]_i_54_n_0\,
      O => \outr[3]_i_20_n_0\
    );
\outr[3]_i_21\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"09999906"
    )
        port map (
      I0 => \hc_reg_n_0_[2]\,
      I1 => \outr[3]_i_55_n_0\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[1]\,
      I4 => \outr[2]_i_4_n_0\,
      O => \outr[3]_i_21_n_0\
    );
\outr[3]_i_22\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"110100EAEEFEFF54"
    )
        port map (
      I0 => \outr[3]_i_56_n_0\,
      I1 => \hc_reg_n_0_[5]\,
      I2 => \hc_reg_n_0_[4]\,
      I3 => \hc_reg_n_0_[1]\,
      I4 => \hc_reg_n_0_[2]\,
      I5 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_22_n_0\
    );
\outr[3]_i_23\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696009"
    )
        port map (
      I0 => \hc_reg_n_0_[2]\,
      I1 => \outr[3]_i_55_n_0\,
      I2 => \hc_reg_n_0_[1]\,
      I3 => \outr[2]_i_4_n_0\,
      I4 => \hc_reg_n_0_[0]\,
      O => \outr[3]_i_23_n_0\
    );
\outr[3]_i_24\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55D5DDDD55D55555"
    )
        port map (
      I0 => \outr[3]_i_23_n_0\,
      I1 => \outr[3]_i_26_n_0\,
      I2 => \outr[3]_i_43_n_0\,
      I3 => sel(6),
      I4 => \outr[3]_i_30_n_0\,
      I5 => \outr_reg[3]_i_57_n_0\,
      O => \outr[3]_i_24_n_0\
    );
\outr[3]_i_25\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFEF"
    )
        port map (
      I0 => \outr[3]_i_58_n_0\,
      I1 => \outr[3]_i_59_n_0\,
      I2 => \hc_reg_n_0_[8]\,
      I3 => \vc_reg_n_0_[9]\,
      I4 => \hc_reg_n_0_[9]\,
      I5 => \outr[3]_i_60_n_0\,
      O => \outr[3]_i_25_n_0\
    );
\outr[3]_i_26\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"90"
    )
        port map (
      I0 => \outr[2]_i_4_n_0\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      O => \outr[3]_i_26_n_0\
    );
\outr[3]_i_27\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F11E5AA5A45B0F"
    )
        port map (
      I0 => \outr[3]_i_56_n_0\,
      I1 => \hc_reg_n_0_[3]\,
      I2 => \hc_reg_n_0_[2]\,
      I3 => \hc_reg_n_0_[4]\,
      I4 => \hc_reg_n_0_[1]\,
      I5 => \hc_reg_n_0_[5]\,
      O => \outr[3]_i_27_n_0\
    );
\outr[3]_i_28\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \outr[3]_i_61_n_0\,
      I1 => \outr_reg[3]_i_57_n_0\,
      I2 => \outr[3]_i_62_n_0\,
      I3 => \outr[3]_i_63_n_0\,
      I4 => \outr[3]_i_30_n_0\,
      I5 => \outr_reg[3]_i_64_n_0\,
      O => \outr[3]_i_28_n_0\
    );
\outr[3]_i_29\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000003E7F7F7F"
    )
        port map (
      I0 => \outr[3]_i_65_n_0\,
      I1 => \outr[3]_i_66_n_0\,
      I2 => \outr[3]_i_67_n_0\,
      I3 => sel(4),
      I4 => sel(3),
      I5 => sel(5),
      O => \outr[3]_i_29_n_0\
    );
\outr[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3332333330303230"
    )
        port map (
      I0 => \outr[3]_i_8_n_0\,
      I1 => \outr[3]_i_9_n_0\,
      I2 => \outr[3]_i_10_n_0\,
      I3 => \outr[3]_i_11_n_0\,
      I4 => \hc_reg_n_0_[0]\,
      I5 => \outr[3]_i_12_n_0\,
      O => \outr[3]_i_3_n_0\
    );
\outr[3]_i_30\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40101400"
    )
        port map (
      I0 => \outr[3]_i_34_n_0\,
      I1 => \outr[2]_i_4_n_0\,
      I2 => \outr[3]_i_55_n_0\,
      I3 => \user_code_reg_n_0_[1]\,
      I4 => \user_code_reg_n_0_[0]\,
      O => \outr[3]_i_30_n_0\
    );
\outr[3]_i_31\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0010260707072753"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_65_n_0\,
      I4 => \outr[3]_i_66_n_0\,
      I5 => \outr[3]_i_67_n_0\,
      O => \outr[3]_i_31_n_0\
    );
\outr[3]_i_33\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FDFDFFF5FDFDE7"
    )
        port map (
      I0 => sel(5),
      I1 => sel(3),
      I2 => sel(4),
      I3 => \outr[3]_i_67_n_0\,
      I4 => \outr[3]_i_66_n_0\,
      I5 => \outr[3]_i_65_n_0\,
      O => \outr[3]_i_33_n_0\
    );
\outr[3]_i_34\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33200320"
    )
        port map (
      I0 => \outr[3]_i_73_n_0\,
      I1 => \outr[3]_i_74_n_0\,
      I2 => \hc_reg_n_0_[7]\,
      I3 => \hc_reg_n_0_[8]\,
      I4 => \outr[3]_i_75_n_0\,
      O => \outr[3]_i_34_n_0\
    );
\outr[3]_i_35\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEE66444455DDF"
    )
        port map (
      I0 => \outr[3]_i_42_n_0\,
      I1 => \outr[3]_i_40_n_0\,
      I2 => \hc_reg_n_0_[1]\,
      I3 => \hc_reg_n_0_[0]\,
      I4 => \hc_reg_n_0_[2]\,
      I5 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_35_n_0\
    );
\outr[3]_i_36\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"78FF78FFFF787878"
    )
        port map (
      I0 => \hc[8]_i_3_n_0\,
      I1 => \outr[3]_i_76_n_0\,
      I2 => \hc_reg_n_0_[7]\,
      I3 => \outr[3]_i_77_n_0\,
      I4 => \hc[8]_i_2_n_0\,
      I5 => \hc_reg_n_0_[6]\,
      O => \outr[3]_i_36_n_0\
    );
\outr[3]_i_37\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"007D7DFF"
    )
        port map (
      I0 => \outr[3]_i_36_n_0\,
      I1 => \outr[3]_i_42_n_0\,
      I2 => \outr[3]_i_40_n_0\,
      I3 => \outr[3]_i_41_n_0\,
      I4 => \outr[3]_i_78_n_0\,
      O => \outr[3]_i_37_n_0\
    );
\outr[3]_i_38\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C3E10F2D"
    )
        port map (
      I0 => \outr[3]_i_40_n_0\,
      I1 => \outr[3]_i_42_n_0\,
      I2 => \outr[3]_i_79_n_0\,
      I3 => \outr[3]_i_36_n_0\,
      I4 => \outr[3]_i_80_n_0\,
      O => \outr[3]_i_38_n_0\
    );
\outr[3]_i_39\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8AAA8A8A"
    )
        port map (
      I0 => \outr[3]_i_81_n_0\,
      I1 => \outr[3]_i_82_n_0\,
      I2 => \hc_reg_n_0_[5]\,
      I3 => \outr[3]_i_78_n_0\,
      I4 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_39_n_0\
    );
\outr[3]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8A888AAA"
    )
        port map (
      I0 => \outr[3]_i_13_n_0\,
      I1 => \outr[3]_i_10_n_0\,
      I2 => \outr[3]_i_14_n_0\,
      I3 => \outr[3]_i_15_n_0\,
      I4 => \outr[3]_i_16_n_0\,
      O => \outr[3]_i_4_n_0\
    );
\outr[3]_i_40\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000A8AAFFFF"
    )
        port map (
      I0 => \outr[3]_i_83_n_0\,
      I1 => \outr[3]_i_84_n_0\,
      I2 => \outr[3]_i_85_n_0\,
      I3 => \outr[3]_i_86_n_0\,
      I4 => \outr[3]_i_36_n_0\,
      I5 => \outr[3]_i_87_n_0\,
      O => \outr[3]_i_40_n_0\
    );
\outr[3]_i_41\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"09"
    )
        port map (
      I0 => \hc_reg_n_0_[1]\,
      I1 => \hc_reg_n_0_[0]\,
      I2 => \outr[3]_i_80_n_0\,
      O => \outr[3]_i_41_n_0\
    );
\outr[3]_i_42\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4F44"
    )
        port map (
      I0 => \outr[3]_i_88_n_0\,
      I1 => \outr[3]_i_81_n_0\,
      I2 => \outr[3]_i_89_n_0\,
      I3 => \outr[3]_i_36_n_0\,
      O => \outr[3]_i_42_n_0\
    );
\outr[3]_i_43\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000041400914"
    )
        port map (
      I0 => \outr[3]_i_65_n_0\,
      I1 => \outr[3]_i_66_n_0\,
      I2 => \outr[3]_i_67_n_0\,
      I3 => sel(3),
      I4 => sel(4),
      I5 => sel(5),
      O => \outr[3]_i_43_n_0\
    );
\outr[3]_i_44\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"007E7D585059587C"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_65_n_0\,
      I4 => \outr[3]_i_67_n_0\,
      I5 => \outr[3]_i_66_n_0\,
      O => \outr[3]_i_44_n_0\
    );
\outr[3]_i_45\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001F72800200037D"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_67_n_0\,
      I4 => \outr[3]_i_65_n_0\,
      I5 => \outr[3]_i_66_n_0\,
      O => \outr[3]_i_45_n_0\
    );
\outr[3]_i_46\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000041400908"
    )
        port map (
      I0 => \outr[3]_i_65_n_0\,
      I1 => \outr[3]_i_66_n_0\,
      I2 => \outr[3]_i_67_n_0\,
      I3 => sel(3),
      I4 => sel(4),
      I5 => sel(5),
      O => \outr[3]_i_46_n_0\
    );
\outr[3]_i_47\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0037002001000074"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_65_n_0\,
      I4 => \outr[3]_i_67_n_0\,
      I5 => \outr[3]_i_66_n_0\,
      O => \outr[3]_i_47_n_0\
    );
\outr[3]_i_48\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00701D020000807D"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_65_n_0\,
      I4 => \outr[3]_i_67_n_0\,
      I5 => \outr[3]_i_66_n_0\,
      O => \outr[3]_i_48_n_0\
    );
\outr[3]_i_49\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000022100494"
    )
        port map (
      I0 => \outr[3]_i_66_n_0\,
      I1 => \outr[3]_i_65_n_0\,
      I2 => sel(3),
      I3 => \outr[3]_i_67_n_0\,
      I4 => sel(4),
      I5 => sel(5),
      O => \outr[3]_i_49_n_0\
    );
\outr[3]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000002A2AAAA02A2"
    )
        port map (
      I0 => \outr[3]_i_10_n_0\,
      I1 => \outr[3]_i_14_n_0\,
      I2 => \outr[3]_i_17_n_0\,
      I3 => \outr[3]_i_18_n_0\,
      I4 => \outr[3]_i_19_n_0\,
      I5 => \outr[3]_i_20_n_0\,
      O => \outr[3]_i_5_n_0\
    );
\outr[3]_i_50\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0037040001200074"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_65_n_0\,
      I4 => \outr[3]_i_67_n_0\,
      I5 => \outr[3]_i_66_n_0\,
      O => \outr[3]_i_50_n_0\
    );
\outr[3]_i_51\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00709D020100007D"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_65_n_0\,
      I4 => \outr[3]_i_67_n_0\,
      I5 => \outr[3]_i_66_n_0\,
      O => \outr[3]_i_51_n_0\
    );
\outr[3]_i_52\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000022400141"
    )
        port map (
      I0 => \outr[3]_i_65_n_0\,
      I1 => \outr[3]_i_66_n_0\,
      I2 => \outr[3]_i_67_n_0\,
      I3 => sel(3),
      I4 => sel(4),
      I5 => sel(5),
      O => \outr[3]_i_52_n_0\
    );
\outr[3]_i_53\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0014260707032753"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_65_n_0\,
      I4 => \outr[3]_i_66_n_0\,
      I5 => \outr[3]_i_67_n_0\,
      O => \outr[3]_i_53_n_0\
    );
\outr[3]_i_54\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00E495EDE4EFE492"
    )
        port map (
      I0 => sel(5),
      I1 => sel(4),
      I2 => sel(3),
      I3 => \outr[3]_i_67_n_0\,
      I4 => \outr[3]_i_65_n_0\,
      I5 => \outr[3]_i_66_n_0\,
      O => \outr[3]_i_54_n_0\
    );
\outr[3]_i_55\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000015FFEE"
    )
        port map (
      I0 => \hc_reg_n_0_[3]\,
      I1 => \hc_reg_n_0_[2]\,
      I2 => \hc_reg_n_0_[1]\,
      I3 => \hc_reg_n_0_[4]\,
      I4 => \hc_reg_n_0_[5]\,
      I5 => \outr[3]_i_56_n_0\,
      O => \outr[3]_i_55_n_0\
    );
\outr[3]_i_56\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEAAAAAAAB"
    )
        port map (
      I0 => \hc_reg_n_0_[7]\,
      I1 => \hc_reg_n_0_[5]\,
      I2 => \hc_reg_n_0_[3]\,
      I3 => \hc_reg_n_0_[2]\,
      I4 => \hc_reg_n_0_[4]\,
      I5 => \hc_reg_n_0_[6]\,
      O => \outr[3]_i_56_n_0\
    );
\outr[3]_i_58\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0FFFFFFFFFFFFBB"
    )
        port map (
      I0 => \vc[6]_i_2_n_0\,
      I1 => \outr[3]_i_90_n_0\,
      I2 => \outr[3]_i_91_n_0\,
      I3 => \vc_reg_n_0_[4]\,
      I4 => \vc_reg_n_0_[5]\,
      I5 => \vc_reg_n_0_[6]\,
      O => \outr[3]_i_58_n_0\
    );
\outr[3]_i_59\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \hc_reg_n_0_[2]\,
      I1 => \hc_reg_n_0_[4]\,
      I2 => \hc_reg_n_0_[3]\,
      I3 => \hc_reg_n_0_[6]\,
      I4 => \hc_reg_n_0_[5]\,
      O => \outr[3]_i_59_n_0\
    );
\outr[3]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CFF2CFC2"
    )
        port map (
      I0 => \outr[3]_i_8_n_0\,
      I1 => \outr[3]_i_21_n_0\,
      I2 => \outr[3]_i_22_n_0\,
      I3 => \outr[3]_i_23_n_0\,
      I4 => \outr[3]_i_20_n_0\,
      O => \outr[3]_i_6_n_0\
    );
\outr[3]_i_60\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAAB"
    )
        port map (
      I0 => \hc_reg_n_0_[7]\,
      I1 => \hc_reg_n_0_[3]\,
      I2 => \hc_reg_n_0_[2]\,
      I3 => \hc_reg_n_0_[4]\,
      I4 => \hc_reg_n_0_[5]\,
      I5 => \hc_reg_n_0_[6]\,
      O => \outr[3]_i_60_n_0\
    );
\outr[3]_i_61\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004540"
    )
        port map (
      I0 => sel(5),
      I1 => \outr[3]_i_92_n_0\,
      I2 => sel(4),
      I3 => \outr[3]_i_93_n_0\,
      I4 => sel(6),
      O => \outr[3]_i_61_n_0\
    );
\outr[3]_i_62\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"14"
    )
        port map (
      I0 => \hc_reg_n_0_[0]\,
      I1 => \outr[2]_i_4_n_0\,
      I2 => \hc_reg_n_0_[1]\,
      O => \outr[3]_i_62_n_0\
    );
\outr[3]_i_63\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004540"
    )
        port map (
      I0 => sel(5),
      I1 => \outr[3]_i_92_n_0\,
      I2 => sel(4),
      I3 => \outr[3]_i_94_n_0\,
      I4 => sel(6),
      O => \outr[3]_i_63_n_0\
    );
\outr[3]_i_65\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"090F"
    )
        port map (
      I0 => \vc_reg_n_0_[2]\,
      I1 => \outr[3]_i_34_n_0\,
      I2 => \vc_reg_n_0_[1]\,
      I3 => \vc_reg_n_0_[3]\,
      O => \outr[3]_i_65_n_0\
    );
\outr[3]_i_66\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C314"
    )
        port map (
      I0 => \vc_reg_n_0_[3]\,
      I1 => \vc_reg_n_0_[2]\,
      I2 => \outr[3]_i_34_n_0\,
      I3 => \vc_reg_n_0_[1]\,
      O => \outr[3]_i_66_n_0\
    );
\outr[3]_i_67\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3264"
    )
        port map (
      I0 => \outr[3]_i_34_n_0\,
      I1 => \vc_reg_n_0_[3]\,
      I2 => \vc_reg_n_0_[1]\,
      I3 => \vc_reg_n_0_[2]\,
      O => \outr[3]_i_67_n_0\
    );
\outr[3]_i_68\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => \outr[3]_i_95_n_0\,
      I1 => \mode_reg_n_0_[0]\,
      I2 => \outr[3]_i_96_n_0\,
      I3 => \outr[3]_i_34_n_0\,
      I4 => \outr[3]_i_97_n_0\,
      O => sel(4)
    );
\outr[3]_i_69\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFE000000"
    )
        port map (
      I0 => \outr[3]_i_98_n_0\,
      I1 => \mode_reg_n_0_[1]\,
      I2 => \mode_reg_n_0_[0]\,
      I3 => \outr[3]_i_34_n_0\,
      I4 => \outr[3]_i_99_n_0\,
      I5 => \outr[3]_i_100_n_0\,
      O => sel(3)
    );
\outr[3]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F1F1F1F5F1F1FF"
    )
        port map (
      I0 => \outr[3]_i_24_n_0\,
      I1 => \outr[3]_i_16_n_0\,
      I2 => \outr[3]_i_25_n_0\,
      I3 => \outr[3]_i_26_n_0\,
      I4 => \outr[3]_i_27_n_0\,
      I5 => \outr[3]_i_28_n_0\,
      O => \outr[3]_i_7_n_0\
    );
\outr[3]_i_70\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F70FFFF7F700000"
    )
        port map (
      I0 => \outr[3]_i_88_n_0\,
      I1 => \outr[3]_i_39_n_0\,
      I2 => \mode_reg_n_0_[0]\,
      I3 => \outr[3]_i_101_n_0\,
      I4 => \outr[3]_i_34_n_0\,
      I5 => \outr[3]_i_102_n_0\,
      O => sel(5)
    );
\outr[3]_i_71\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"199F"
    )
        port map (
      I0 => \user_code_reg_n_0_[0]\,
      I1 => \user_code_reg_n_0_[1]\,
      I2 => \outr[2]_i_4_n_0\,
      I3 => \outr[3]_i_55_n_0\,
      O => \outr[3]_i_71_n_0\
    );
\outr[3]_i_72\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3333F0F0FF44B0B0"
    )
        port map (
      I0 => \outr[3]_i_40_n_0\,
      I1 => \outr[3]_i_42_n_0\,
      I2 => \outr[3]_i_36_n_0\,
      I3 => \outr[3]_i_89_n_0\,
      I4 => \mode_reg_n_0_[1]\,
      I5 => \mode_reg_n_0_[0]\,
      O => \outr[3]_i_72_n_0\
    );
\outr[3]_i_73\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \hc_reg_n_0_[6]\,
      I1 => \hc_reg_n_0_[5]\,
      I2 => \hc_reg_n_0_[4]\,
      I3 => \outr[3]_i_103_n_0\,
      I4 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_73_n_0\
    );
\outr[3]_i_74\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEFFEFFFFFFFFF"
    )
        port map (
      I0 => \vc_reg_n_0_[8]\,
      I1 => \outr[3]_i_104_n_0\,
      I2 => \vc_reg_n_0_[3]\,
      I3 => \outr[3]_i_105_n_0\,
      I4 => \vc_reg_n_0_[4]\,
      I5 => \vc_reg_n_0_[7]\,
      O => \outr[3]_i_74_n_0\
    );
\outr[3]_i_75\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \hc_reg_n_0_[6]\,
      I1 => \hc_reg_n_0_[5]\,
      I2 => \hc_reg_n_0_[4]\,
      I3 => \hc[8]_i_2_n_0\,
      I4 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_75_n_0\
    );
\outr[3]_i_76\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \hc_reg_n_0_[3]\,
      I1 => \hc_reg_n_0_[2]\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[1]\,
      O => \outr[3]_i_76_n_0\
    );
\outr[3]_i_77\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE00000000000000"
    )
        port map (
      I0 => \hc_reg_n_0_[1]\,
      I1 => \hc_reg_n_0_[0]\,
      I2 => \hc_reg_n_0_[2]\,
      I3 => \hc_reg_n_0_[4]\,
      I4 => \hc_reg_n_0_[3]\,
      I5 => \hc_reg_n_0_[5]\,
      O => \outr[3]_i_77_n_0\
    );
\outr[3]_i_78\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A9"
    )
        port map (
      I0 => \hc_reg_n_0_[2]\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      O => \outr[3]_i_78_n_0\
    );
\outr[3]_i_79\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5556"
    )
        port map (
      I0 => \hc_reg_n_0_[3]\,
      I1 => \hc_reg_n_0_[2]\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[1]\,
      O => \outr[3]_i_79_n_0\
    );
\outr[3]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \outr[3]_i_29_n_0\,
      I1 => \outr[3]_i_30_n_0\,
      I2 => \outr[3]_i_31_n_0\,
      I3 => sel(6),
      I4 => \outr[3]_i_33_n_0\,
      O => \outr[3]_i_8_n_0\
    );
\outr[3]_i_80\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00008808AAAAAAAA"
    )
        port map (
      I0 => \outr[3]_i_36_n_0\,
      I1 => \outr[3]_i_86_n_0\,
      I2 => \outr[3]_i_78_n_0\,
      I3 => \outr[3]_i_106_n_0\,
      I4 => \outr[3]_i_84_n_0\,
      I5 => \outr[3]_i_83_n_0\,
      O => \outr[3]_i_80_n_0\
    );
\outr[3]_i_81\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000045555555"
    )
        port map (
      I0 => \hc_reg_n_0_[7]\,
      I1 => \outr[3]_i_103_n_0\,
      I2 => \hc_reg_n_0_[4]\,
      I3 => \hc_reg_n_0_[3]\,
      I4 => \hc_reg_n_0_[5]\,
      I5 => \hc_reg_n_0_[6]\,
      O => \outr[3]_i_81_n_0\
    );
\outr[3]_i_82\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAA95555"
    )
        port map (
      I0 => \hc_reg_n_0_[4]\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[2]\,
      I4 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_82_n_0\
    );
\outr[3]_i_83\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE7EEEFEAAAAAAAA"
    )
        port map (
      I0 => \hc_reg_n_0_[7]\,
      I1 => \hc_reg_n_0_[5]\,
      I2 => \hc_reg_n_0_[4]\,
      I3 => \outr[3]_i_103_n_0\,
      I4 => \hc_reg_n_0_[3]\,
      I5 => \hc_reg_n_0_[6]\,
      O => \outr[3]_i_83_n_0\
    );
\outr[3]_i_84\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A6AAAAAAAAAAAAAA"
    )
        port map (
      I0 => \hc_reg_n_0_[7]\,
      I1 => \hc_reg_n_0_[3]\,
      I2 => \outr[3]_i_103_n_0\,
      I3 => \hc_reg_n_0_[4]\,
      I4 => \hc_reg_n_0_[5]\,
      I5 => \hc_reg_n_0_[6]\,
      O => \outr[3]_i_84_n_0\
    );
\outr[3]_i_85\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0002A800"
    )
        port map (
      I0 => \hc_reg_n_0_[4]\,
      I1 => \hc_reg_n_0_[1]\,
      I2 => \hc_reg_n_0_[0]\,
      I3 => \hc_reg_n_0_[2]\,
      I4 => \hc_reg_n_0_[3]\,
      O => \outr[3]_i_85_n_0\
    );
\outr[3]_i_86\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8088808808008808"
    )
        port map (
      I0 => \hc_reg_n_0_[5]\,
      I1 => \hc_reg_n_0_[6]\,
      I2 => \outr[3]_i_103_n_0\,
      I3 => \hc_reg_n_0_[3]\,
      I4 => \outr[3]_i_107_n_0\,
      I5 => \hc_reg_n_0_[4]\,
      O => \outr[3]_i_86_n_0\
    );
\outr[3]_i_87\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000090090909"
    )
        port map (
      I0 => \hc_reg_n_0_[6]\,
      I1 => \outr[3]_i_77_n_0\,
      I2 => \hc_reg_n_0_[7]\,
      I3 => \outr[3]_i_76_n_0\,
      I4 => \hc[8]_i_3_n_0\,
      I5 => \outr[3]_i_108_n_0\,
      O => \outr[3]_i_87_n_0\
    );
\outr[3]_i_88\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5A4A4A6AAAAAAAAA"
    )
        port map (
      I0 => \hc_reg_n_0_[5]\,
      I1 => \hc_reg_n_0_[2]\,
      I2 => \hc_reg_n_0_[3]\,
      I3 => \hc_reg_n_0_[1]\,
      I4 => \hc_reg_n_0_[0]\,
      I5 => \hc_reg_n_0_[4]\,
      O => \outr[3]_i_88_n_0\
    );
\outr[3]_i_89\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7878787878FF7878"
    )
        port map (
      I0 => \hc[8]_i_3_n_0\,
      I1 => \outr[3]_i_76_n_0\,
      I2 => \hc_reg_n_0_[7]\,
      I3 => \outr[3]_i_109_n_0\,
      I4 => \hc_reg_n_0_[6]\,
      I5 => \outr[3]_i_110_n_0\,
      O => \outr[3]_i_89_n_0\
    );
\outr[3]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"02FF"
    )
        port map (
      I0 => \vc_reg_n_0_[3]\,
      I1 => \vc_reg_n_0_[2]\,
      I2 => \vc_reg_n_0_[1]\,
      I3 => \outr[3]_i_34_n_0\,
      O => \outr[3]_i_9_n_0\
    );
\outr[3]_i_90\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \vc_reg_n_0_[8]\,
      I1 => \vc_reg_n_0_[7]\,
      O => \outr[3]_i_90_n_0\
    );
\outr[3]_i_91\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFFFFFF"
    )
        port map (
      I0 => \vc_reg_n_0_[7]\,
      I1 => \vc_reg_n_0_[8]\,
      I2 => \vc_reg_n_0_[1]\,
      I3 => \vc_reg_n_0_[3]\,
      I4 => \vc_reg_n_0_[2]\,
      O => \outr[3]_i_91_n_0\
    );
\outr[3]_i_92\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FF0000F4"
    )
        port map (
      I0 => \outr[3]_i_111_n_0\,
      I1 => \outr[3]_i_99_n_0\,
      I2 => \outr[3]_i_100_n_0\,
      I3 => \outr[3]_i_66_n_0\,
      I4 => \outr[3]_i_67_n_0\,
      I5 => \outr[3]_i_65_n_0\,
      O => \outr[3]_i_92_n_0\
    );
\outr[3]_i_93\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F40000000B0BF4"
    )
        port map (
      I0 => \outr[3]_i_111_n_0\,
      I1 => \outr[3]_i_99_n_0\,
      I2 => \outr[3]_i_100_n_0\,
      I3 => \outr[3]_i_67_n_0\,
      I4 => \outr[3]_i_66_n_0\,
      I5 => \outr[3]_i_65_n_0\,
      O => \outr[3]_i_93_n_0\
    );
\outr[3]_i_94\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5510000000CF5510"
    )
        port map (
      I0 => \outr[3]_i_67_n_0\,
      I1 => \outr[3]_i_111_n_0\,
      I2 => \outr[3]_i_99_n_0\,
      I3 => \outr[3]_i_100_n_0\,
      I4 => \outr[3]_i_65_n_0\,
      I5 => \outr[3]_i_66_n_0\,
      O => \outr[3]_i_94_n_0\
    );
\outr[3]_i_95\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F22DDDD"
    )
        port map (
      I0 => \outr[3]_i_81_n_0\,
      I1 => \outr[3]_i_108_n_0\,
      I2 => \outr[3]_i_42_n_0\,
      I3 => \outr[3]_i_40_n_0\,
      I4 => \mode_reg_n_0_[1]\,
      O => \outr[3]_i_95_n_0\
    );
\outr[3]_i_96\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EFE0EFEF"
    )
        port map (
      I0 => \outr[3]_i_89_n_0\,
      I1 => \outr[3]_i_40_n_0\,
      I2 => \mode_reg_n_0_[1]\,
      I3 => \outr[3]_i_112_n_0\,
      I4 => \outr[3]_i_42_n_0\,
      O => \outr[3]_i_96_n_0\
    );
\outr[3]_i_97\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ABD7"
    )
        port map (
      I0 => \user_code_reg_n_0_[0]\,
      I1 => \outr[2]_i_4_n_0\,
      I2 => \outr[3]_i_55_n_0\,
      I3 => \user_code_reg_n_0_[1]\,
      O => \outr[3]_i_97_n_0\
    );
\outr[3]_i_98\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \outr[3]_i_89_n_0\,
      I1 => \outr[3]_i_40_n_0\,
      O => \outr[3]_i_98_n_0\
    );
\outr[3]_i_99\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC3F3F3F4F7F4F4F"
    )
        port map (
      I0 => \outr[3]_i_89_n_0\,
      I1 => \outr[3]_i_36_n_0\,
      I2 => \mode_reg_n_0_[1]\,
      I3 => \outr[3]_i_42_n_0\,
      I4 => \outr[3]_i_40_n_0\,
      I5 => \mode_reg_n_0_[0]\,
      O => \outr[3]_i_99_n_0\
    );
\outr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => pixel_on,
      Q => vga_r(0),
      R => \outr[3]_i_1_n_0\
    );
\outr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => '1',
      D => \outr[3]_i_2_n_0\,
      Q => vga_r(1),
      R => \outr[3]_i_1_n_0\
    );
\outr_reg[3]_i_32\: unisim.vcomponents.MUXF7
     port map (
      I0 => \outr[3]_i_71_n_0\,
      I1 => \outr[3]_i_72_n_0\,
      O => sel(6),
      S => \outr[3]_i_34_n_0\
    );
\outr_reg[3]_i_57\: unisim.vcomponents.MUXF7
     port map (
      I0 => \outr[3]_i_45_n_0\,
      I1 => \outr[3]_i_44_n_0\,
      O => \outr_reg[3]_i_57_n_0\,
      S => sel(6)
    );
\outr_reg[3]_i_64\: unisim.vcomponents.MUXF7
     port map (
      I0 => \outr[3]_i_51_n_0\,
      I1 => \outr[3]_i_50_n_0\,
      O => \outr_reg[3]_i_64_n_0\,
      S => sel(6)
    );
pclk_d_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pclk,
      O => pclk_d_i_1_n_0
    );
pclk_d_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => pclk_d_i_1_n_0,
      Q => pclk,
      R => '0'
    );
\s_axi_rdata[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => \mode_reg_n_0_[0]\,
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(0),
      I3 => \user_code_reg_n_0_[0]\,
      O => s_axi_rdata(0)
    );
\s_axi_rdata[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => \mode_reg_n_0_[1]\,
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(0),
      I3 => \user_code_reg_n_0_[1]\,
      O => s_axi_rdata(1)
    );
\user_code[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBFF0800"
    )
        port map (
      I0 => s_axi_wdata(0),
      I1 => s_axi_wvalid,
      I2 => s_axi_awaddr(1),
      I3 => s_axi_awaddr(0),
      I4 => \user_code_reg_n_0_[0]\,
      O => \user_code[0]_i_1_n_0\
    );
\user_code[1]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst,
      O => \user_code[1]_i_1_n_0\
    );
\user_code[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBFF0800"
    )
        port map (
      I0 => s_axi_wdata(1),
      I1 => s_axi_wvalid,
      I2 => s_axi_awaddr(1),
      I3 => s_axi_awaddr(0),
      I4 => \user_code_reg_n_0_[1]\,
      O => \user_code[1]_i_2_n_0\
    );
\user_code_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \user_code[0]_i_1_n_0\,
      Q => \user_code_reg_n_0_[0]\,
      R => \user_code[1]_i_1_n_0\
    );
\user_code_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \user_code[1]_i_2_n_0\,
      Q => \user_code_reg_n_0_[1]\,
      R => \user_code[1]_i_1_n_0\
    );
\vc[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \vc_reg_n_0_[0]\,
      I1 => \vc[0]_i_2_n_0\,
      O => \vc[0]_i_1_n_0\
    );
\vc[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0002000000000000"
    )
        port map (
      I0 => \vc_reg_n_0_[2]\,
      I1 => \vc_reg_n_0_[1]\,
      I2 => \vc_reg_n_0_[8]\,
      I3 => \vc_reg_n_0_[7]\,
      I4 => \vc[9]_i_4_n_0\,
      I5 => \vc_reg_n_0_[9]\,
      O => \vc[0]_i_2_n_0\
    );
\vc[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \vc_reg_n_0_[1]\,
      I1 => \vc_reg_n_0_[0]\,
      O => \vc[1]_i_1_n_0\
    );
\vc[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"34C4"
    )
        port map (
      I0 => \vc[2]_i_2_n_0\,
      I1 => \vc_reg_n_0_[2]\,
      I2 => \vc_reg_n_0_[0]\,
      I3 => \vc_reg_n_0_[1]\,
      O => \vc[2]_i_1_n_0\
    );
\vc[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01000000"
    )
        port map (
      I0 => \vc_reg_n_0_[8]\,
      I1 => \vc_reg_n_0_[7]\,
      I2 => \vc_reg_n_0_[1]\,
      I3 => \vc[9]_i_4_n_0\,
      I4 => \vc_reg_n_0_[9]\,
      O => \vc[2]_i_2_n_0\
    );
\vc[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7878F0F07878F0B0"
    )
        port map (
      I0 => \vc_reg_n_0_[0]\,
      I1 => \vc_reg_n_0_[2]\,
      I2 => \vc_reg_n_0_[3]\,
      I3 => \vc[3]_i_2_n_0\,
      I4 => \vc_reg_n_0_[1]\,
      I5 => \vc[3]_i_3_n_0\,
      O => \vc[3]_i_1_n_0\
    );
\vc[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \vc_reg_n_0_[8]\,
      I1 => \vc_reg_n_0_[7]\,
      O => \vc[3]_i_2_n_0\
    );
\vc[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \vc_reg_n_0_[9]\,
      I1 => \vc[9]_i_4_n_0\,
      O => \vc[3]_i_3_n_0\
    );
\vc[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \vc_reg_n_0_[4]\,
      I1 => \vc_reg_n_0_[1]\,
      I2 => \vc_reg_n_0_[0]\,
      I3 => \vc_reg_n_0_[3]\,
      I4 => \vc_reg_n_0_[2]\,
      O => \vc[4]_i_1_n_0\
    );
\vc[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \vc_reg_n_0_[5]\,
      I1 => \vc_reg_n_0_[2]\,
      I2 => \vc_reg_n_0_[3]\,
      I3 => \vc_reg_n_0_[0]\,
      I4 => \vc_reg_n_0_[1]\,
      I5 => \vc_reg_n_0_[4]\,
      O => \vc[5]_i_1_n_0\
    );
\vc[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \vc_reg_n_0_[6]\,
      I1 => \vc_reg_n_0_[4]\,
      I2 => \vc_reg_n_0_[1]\,
      I3 => \vc_reg_n_0_[0]\,
      I4 => \vc[6]_i_2_n_0\,
      I5 => \vc_reg_n_0_[5]\,
      O => \vc[6]_i_1_n_0\
    );
\vc[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \vc_reg_n_0_[3]\,
      I1 => \vc_reg_n_0_[2]\,
      O => \vc[6]_i_2_n_0\
    );
\vc[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \vc_reg_n_0_[7]\,
      I1 => \vc[8]_i_2_n_0\,
      I2 => \vc_reg_n_0_[4]\,
      I3 => \vc_reg_n_0_[5]\,
      I4 => \vc_reg_n_0_[6]\,
      O => \vc[7]_i_1_n_0\
    );
\vc[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \vc_reg_n_0_[8]\,
      I1 => \vc_reg_n_0_[6]\,
      I2 => \vc_reg_n_0_[5]\,
      I3 => \vc_reg_n_0_[4]\,
      I4 => \vc[8]_i_2_n_0\,
      I5 => \vc_reg_n_0_[7]\,
      O => \vc[8]_i_1_n_0\
    );
\vc[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \vc_reg_n_0_[2]\,
      I1 => \vc_reg_n_0_[3]\,
      I2 => \vc_reg_n_0_[0]\,
      I3 => \vc_reg_n_0_[1]\,
      O => \vc[8]_i_2_n_0\
    );
\vc[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000100000"
    )
        port map (
      I0 => \hc[5]_i_2_n_0\,
      I1 => \hc_reg_n_0_[5]\,
      I2 => \hc_reg_n_0_[9]\,
      I3 => \hc_reg_n_0_[6]\,
      I4 => \hc_reg_n_0_[8]\,
      I5 => \hc_reg_n_0_[7]\,
      O => vc
    );
\vc[9]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFEF00"
    )
        port map (
      I0 => \vc_reg_n_0_[0]\,
      I1 => \vc[9]_i_3_n_0\,
      I2 => \vc[9]_i_4_n_0\,
      I3 => \vc_reg_n_0_[9]\,
      I4 => \vc[9]_i_5_n_0\,
      O => \vc[9]_i_2_n_0\
    );
\vc[9]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEFF"
    )
        port map (
      I0 => \vc_reg_n_0_[7]\,
      I1 => \vc_reg_n_0_[8]\,
      I2 => \vc_reg_n_0_[1]\,
      I3 => \vc_reg_n_0_[2]\,
      O => \vc[9]_i_3_n_0\
    );
\vc[9]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000000D0000"
    )
        port map (
      I0 => \vc_reg_n_0_[6]\,
      I1 => \vc_reg_n_0_[7]\,
      I2 => \vc_reg_n_0_[8]\,
      I3 => \vc_reg_n_0_[4]\,
      I4 => \vc_reg_n_0_[3]\,
      I5 => \vc_reg_n_0_[5]\,
      O => \vc[9]_i_4_n_0\
    );
\vc[9]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \vc_reg_n_0_[7]\,
      I1 => \vc_reg_n_0_[8]\,
      I2 => \vc[8]_i_2_n_0\,
      I3 => \vc_reg_n_0_[4]\,
      I4 => \vc_reg_n_0_[5]\,
      I5 => \vc_reg_n_0_[6]\,
      O => \vc[9]_i_5_n_0\
    );
\vc_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[0]_i_1_n_0\,
      Q => \vc_reg_n_0_[0]\,
      R => '0'
    );
\vc_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[1]_i_1_n_0\,
      Q => \vc_reg_n_0_[1]\,
      R => '0'
    );
\vc_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[2]_i_1_n_0\,
      Q => \vc_reg_n_0_[2]\,
      R => '0'
    );
\vc_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[3]_i_1_n_0\,
      Q => \vc_reg_n_0_[3]\,
      R => '0'
    );
\vc_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[4]_i_1_n_0\,
      Q => \vc_reg_n_0_[4]\,
      R => '0'
    );
\vc_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[5]_i_1_n_0\,
      Q => \vc_reg_n_0_[5]\,
      R => '0'
    );
\vc_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[6]_i_1_n_0\,
      Q => \vc_reg_n_0_[6]\,
      R => '0'
    );
\vc_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[7]_i_1_n_0\,
      Q => \vc_reg_n_0_[7]\,
      R => '0'
    );
\vc_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[8]_i_1_n_0\,
      Q => \vc_reg_n_0_[8]\,
      R => '0'
    );
\vc_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => pclk,
      CE => vc,
      D => \vc[9]_i_2_n_0\,
      Q => \vc_reg_n_0_[9]\,
      R => '0'
    );
vga_hs_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFDFDFDFDFDFDFFF"
    )
        port map (
      I0 => \hc_reg_n_0_[9]\,
      I1 => \hc_reg_n_0_[8]\,
      I2 => \hc_reg_n_0_[7]\,
      I3 => \hc_reg_n_0_[4]\,
      I4 => \hc_reg_n_0_[5]\,
      I5 => \hc_reg_n_0_[6]\,
      O => vga_hs
    );
vga_vs_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFF7FFFFFFFF"
    )
        port map (
      I0 => vga_vs_INST_0_i_1_n_0,
      I1 => \vc_reg_n_0_[1]\,
      I2 => \vc_reg_n_0_[9]\,
      I3 => \vc_reg_n_0_[2]\,
      I4 => \vc_reg_n_0_[4]\,
      I5 => \vc_reg_n_0_[3]\,
      O => vga_vs
    );
vga_vs_INST_0_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \vc_reg_n_0_[7]\,
      I1 => \vc_reg_n_0_[8]\,
      I2 => \vc_reg_n_0_[5]\,
      I3 => \vc_reg_n_0_[6]\,
      O => vga_vs_INST_0_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    vga_r : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_g : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_b : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vga_hs : out STD_LOGIC;
    vga_vs : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_vga_text_top_0_0,vga_text_top,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "vga_text_top,Vivado 2019.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^s_axi_rdata\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^vga_b\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^vga_g\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \^vga_r\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET rst, FREQ_HZ 50000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute X_INTERFACE_PARAMETER of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 s_axi ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 s_axi AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 s_axi BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 s_axi RREADY";
  attribute X_INTERFACE_PARAMETER of s_axi_rready : signal is "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 0, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 s_axi WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi WVALID";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi ARADDR";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi AWADDR";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi WDATA";
begin
  s_axi_arready <= \<const1>\;
  s_axi_awready <= \<const1>\;
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_bvalid <= \<const1>\;
  s_axi_rdata(31) <= \<const0>\;
  s_axi_rdata(30) <= \<const0>\;
  s_axi_rdata(29) <= \<const0>\;
  s_axi_rdata(28) <= \<const0>\;
  s_axi_rdata(27) <= \<const0>\;
  s_axi_rdata(26) <= \<const0>\;
  s_axi_rdata(25) <= \<const0>\;
  s_axi_rdata(24) <= \<const0>\;
  s_axi_rdata(23) <= \<const0>\;
  s_axi_rdata(22) <= \<const0>\;
  s_axi_rdata(21) <= \<const0>\;
  s_axi_rdata(20) <= \<const0>\;
  s_axi_rdata(19) <= \<const0>\;
  s_axi_rdata(18) <= \<const0>\;
  s_axi_rdata(17) <= \<const0>\;
  s_axi_rdata(16) <= \<const0>\;
  s_axi_rdata(15) <= \<const0>\;
  s_axi_rdata(14) <= \<const0>\;
  s_axi_rdata(13) <= \<const0>\;
  s_axi_rdata(12) <= \<const0>\;
  s_axi_rdata(11) <= \<const0>\;
  s_axi_rdata(10) <= \<const0>\;
  s_axi_rdata(9) <= \<const0>\;
  s_axi_rdata(8) <= \<const0>\;
  s_axi_rdata(7) <= \<const0>\;
  s_axi_rdata(6) <= \<const0>\;
  s_axi_rdata(5) <= \<const0>\;
  s_axi_rdata(4) <= \<const0>\;
  s_axi_rdata(3) <= \<const0>\;
  s_axi_rdata(2) <= \<const0>\;
  s_axi_rdata(1 downto 0) <= \^s_axi_rdata\(1 downto 0);
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
  s_axi_rvalid <= \<const1>\;
  s_axi_wready <= \<const1>\;
  vga_b(3 downto 2) <= \^vga_b\(1 downto 0);
  vga_b(1 downto 0) <= \^vga_b\(1 downto 0);
  vga_g(3 downto 1) <= \^vga_g\(3 downto 1);
  vga_g(0) <= \^vga_r\(0);
  vga_r(3 downto 2) <= \^vga_r\(1 downto 0);
  vga_r(1 downto 0) <= \^vga_r\(1 downto 0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_text_top
     port map (
      clk => clk,
      rst => rst,
      s_axi_araddr(1 downto 0) => s_axi_araddr(3 downto 2),
      s_axi_awaddr(1 downto 0) => s_axi_awaddr(3 downto 2),
      s_axi_rdata(1 downto 0) => \^s_axi_rdata\(1 downto 0),
      s_axi_wdata(1 downto 0) => s_axi_wdata(1 downto 0),
      s_axi_wvalid => s_axi_wvalid,
      vga_b(1 downto 0) => \^vga_b\(1 downto 0),
      vga_g(2 downto 0) => \^vga_g\(3 downto 1),
      vga_hs => vga_hs,
      vga_r(1 downto 0) => \^vga_r\(1 downto 0),
      vga_vs => vga_vs
    );
end STRUCTURE;
