--Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2019.2 (lin64) Build 2708876 Wed Nov  6 21:39:14 MST 2019
--Date        : Wed Feb  7 14:22:29 2024
--Host        : L215B-10 running 64-bit Debian GNU/Linux 12 (bookworm)
--Command     : generate_target design_BPF.bd
--Design      : design_BPF
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_BPF is
  port (
    aclk : in STD_LOGIC;
    m_axis_data_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axis_data_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_BPF : entity is "design_BPF,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_BPF,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_BPF : entity is "design_BPF.hwdef";
end design_BPF;

architecture STRUCTURE of design_BPF is
  component design_BPF_fir_compiler_0_0 is
  port (
    aclk : in STD_LOGIC;
    s_axis_data_tvalid : in STD_LOGIC;
    s_axis_data_tready : out STD_LOGIC;
    s_axis_data_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_data_tvalid : out STD_LOGIC;
    m_axis_data_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 )
  );
  end component design_BPF_fir_compiler_0_0;
  component design_BPF_xlconstant_0_0 is
  port (
    dout : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component design_BPF_xlconstant_0_0;
  signal aclk_1 : STD_LOGIC;
  signal fir_compiler_0_m_axis_data_tdata : STD_LOGIC_VECTOR ( 23 downto 0 );
  signal s_axis_data_tdata_1 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal xlconstant_0_dout : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_fir_compiler_BPF_m_axis_data_tvalid_UNCONNECTED : STD_LOGIC;
  signal NLW_fir_compiler_BPF_s_axis_data_tready_UNCONNECTED : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME CLK.ACLK, CLK_DOMAIN design_BPF_aclk, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000";
begin
  aclk_1 <= aclk;
  m_axis_data_tdata(23 downto 0) <= fir_compiler_0_m_axis_data_tdata(23 downto 0);
  s_axis_data_tdata_1(15 downto 0) <= s_axis_data_tdata(15 downto 0);
fir_compiler_BPF: component design_BPF_fir_compiler_0_0
     port map (
      aclk => aclk_1,
      m_axis_data_tdata(23 downto 0) => fir_compiler_0_m_axis_data_tdata(23 downto 0),
      m_axis_data_tvalid => NLW_fir_compiler_BPF_m_axis_data_tvalid_UNCONNECTED,
      s_axis_data_tdata(15 downto 0) => s_axis_data_tdata_1(15 downto 0),
      s_axis_data_tready => NLW_fir_compiler_BPF_s_axis_data_tready_UNCONNECTED,
      s_axis_data_tvalid => xlconstant_0_dout(0)
    );
xlconstant_0: component design_BPF_xlconstant_0_0
     port map (
      dout(0) => xlconstant_0_dout(0)
    );
end STRUCTURE;
