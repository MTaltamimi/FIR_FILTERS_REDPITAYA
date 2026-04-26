----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/07/2024 05:40:23 PM
-- Design Name: 
-- Module Name: mux - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux is
    Port (
        fir_1 : in std_logic_vector(15 downto 0);
        fir_2 : in std_logic_vector(15 downto 0);
        out_1 : out std_logic_vector(15 downto 0);
        out_2 : out std_logic_vector(15 downto 0);
        sel   : in  std_logic_vector(31 downto 0)
    );
end mux;

architecture Behavioral of mux is 
begin
    process(sel, fir_1, fir_2)
    begin
        if sel = "0000000000000000000000000000000" then  
            out_1 <= fir_1;
            out_2 <= (others => '0');  
        else  
            out_1 <= fir_2;
            out_2 <= (others => '0');  
        end if;
    end process;
end Behavioral;

