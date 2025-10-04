----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/20/2024 11:54:17 PM
-- Design Name: 
-- Module Name: comp8bit - Behavioral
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

entity comp8bit is
    Port ( A : in STD_LOGIC_vector(7 downto 0);
       B : in STD_LOGIC_vector(7 downto 0);
       less : out STD_LOGIC;
       equal : out STD_LOGIC;
       greater : out STD_LOGIC);
end comp8bit;

architecture Behavioral of comp8bit is

begin

    less <= '1' when A<B else '0';
    equal <= '1' when A=B else '0';
    greater <='1' when A>B else '0';

end Behavioral;
