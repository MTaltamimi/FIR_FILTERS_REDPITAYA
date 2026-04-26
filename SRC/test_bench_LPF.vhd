----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 31.01.2024 15:53:30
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
use ieee.numeric_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity test_bench is
end test_bench;

architecture Behavioral of test_bench is
component red_pit_f is 
    PORT (
        data_in : IN integer range -2**13 to (2**13)-1;
       clk: IN std_logic;
        data_out : OUT integer range -2**13 to (2**13)-1);
        end component;

signal h:std_logic;
signal it , ot : integer range -2**13 to (2**13)-1;
constant PERIOD : time := 20 ns;
   begin
   fir_t : red_pit_f PORT MAP(it,h,ot);
   
   clk_process : process
   begin 
   h <='0';
   wait for PERIOD/2;
   h <= '1';
   wait for PERIOD/2;
   end process;
   
   stim_proc: process
   begin
   it <= 100;
   wait for 100 ns;
   it<= 50;
   wait for  100 ns;
  it <= -100;
  wait for 100 ns; 
  end process;


end Behavioral;
