----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/07/2024 01:58:01 PM
-- Design Name: 
-- Module Name: test_bench - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity test_bench is
--  Port ( );
end test_bench;

architecture Behavioral of test_bench is

component design_BPF_wrapper is 
    Port (
            s_axis_data_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
            m_axis_data_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 );
             aclk : in STD_LOGIC);
             end component;
             
  signal clk : std_logic;
  signal data_in :std_logic_vector(15 downto 0);
  signal data_out : std_logic_vector(23 downto 0);
    CONSTANT PERIOD : time:=80 ns;
    
    begin 
    BPF : design_BPF_wrapper PORT MAP(data_in, data_out, clk);
    
    clk_process: process 
    begin
    clk <='0';
    wait for PERIOD/2;
    clk <= '1';
    wait for PERIOD/2;
    end process;
    
    stim_proc : process
    begin 
    data_in <=  std_logic_vector(TO_SIGNED(1000,16));
    wait for 1200 ns ;
    data_in <=  std_logic_vector(TO_SIGNED(75,16));
    wait for 1200 ns;
    end process;

end Behavioral;
