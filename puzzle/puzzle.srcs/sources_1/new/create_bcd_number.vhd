----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/18/2024 04:47:24 PM
-- Design Name: 
-- Module Name: create_number - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity create_number is
 Port ( sute, zeci, unitati : in std_logic_vector(3 downto 0);
        nr_bcd : out std_logic_vector(7 downto 0)
         );
end create_number;

architecture Behavioral of create_number is

signal sute_dec, zeci_dec, unitati_dec, nr_dec : integer := 0;

begin

     sute_dec <= to_integer(unsigned(sute));
     zeci_dec <= to_integer(unsigned(zeci));
     unitati_dec <= to_integer(unsigned(unitati));
     
     nr_dec <= sute_dec * 100 + zeci_dec * 10 + unitati_dec;
     nr_bcd <= std_logic_vector(to_unsigned(nr_dec,8));

end Behavioral;
