library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
entity FIR_LPF is
  Port (
  i_clk : in std_logic;
o_done : out std_logic
);
end FIR_LPF;

architecture rtl of FIR_LPF is

signal r_Done : std_logic :='0';
signal r_var_copy1 : integer range 0 to 5 :=0;
signal r_var_copy2 : integer range 0 to 5 :=0;

begin
process (i_clk) 
variable v_count : integer range 0 to 5 :=0;
begin 
if rising_edge(i_clk) then
v_count := v_count+1;

r_var_copy1 <= v_count;
if v_count =5 then
	r_Done <= '1';
	v_count :=0;
else 
	r_Done <='0';
end if;

r_var_copy2 <= v_count;
end if;
end process;
o_done <= r_Done;
end rtl;