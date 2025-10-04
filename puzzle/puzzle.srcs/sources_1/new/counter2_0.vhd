----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/22/2024 06:37:31 PM
-- Design Name: 
-- Module Name: counter2_0 - Behavioral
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
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity counter2_0 is
  PORT (
    clock : IN  std_logic;                    
    reset : IN  std_logic;
    en  : IN std_logic;                
    q: OUT std_logic_vector(3 downto 0));
end counter2_0;

architecture Behavioral of counter2_0 is
signal count: std_logic_vector(3 downto 0) := (others => '0');
BEGIN

process(clock)
begin
	if rising_edge(clock) then
		if en = '1' then
		    if reset = '1' or count = "0010" then
			     count <= (others => '0');
            else
                count <= count + 1;
        
		    end if;
        elsif en = '0' then
            if reset = '1' then 
                count <= (others => '0');
            else
                count <= count;
            end if;    
		end if;
	end if;
q <= count;
end process;

end Behavioral;
