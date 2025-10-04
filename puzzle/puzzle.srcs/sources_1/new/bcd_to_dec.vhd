----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/20/2024 01:19:13 PM
-- Design Name: 
-- Module Name: bcd_to_dec - Behavioral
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

entity bcd_to_dec is
  Port ( nr_bcd : in std_logic_vector(15 downto 0);
         sute , zeci, unitati : out std_logic_vector(3 downto 0)
         );
end bcd_to_dec;

architecture Behavioral of bcd_to_dec is

signal nr_dec, sute_dec, zeci_dec, unitati_dec : integer;

begin

    nr_dec <= to_integer(unsigned(nr_bcd));
    
    unitati_dec <= nr_dec mod 10;
    zeci_dec <= (nr_dec / 10) mod 10;
    sute_dec <= (nr_dec /100) mod 10;
    
    sute <= std_logic_vector(to_unsigned(sute_dec,4));
    zeci <= std_logic_vector(to_unsigned(zeci_dec,4)); 
    unitati <= std_logic_vector(to_unsigned(unitati_dec,4));   

end Behavioral;
