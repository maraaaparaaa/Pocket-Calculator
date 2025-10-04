----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/20/2024 12:41:39 PM
-- Design Name: 
-- Module Name: freq_div - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity freq_div1Mhz is
    port(
    clk100: in STD_LOGIC;
    clk1: out STD_LOGIC);
end freq_div1Mhz;

architecture Behavioral of freq_div1Mhz is

begin
process(clk100)
variable counter: STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
begin
    if clk100'EVENT and clk100 = '1' then
            counter := counter + 1; 
    end if;
   clk1 <= counter(15);
end process;
end Behavioral;