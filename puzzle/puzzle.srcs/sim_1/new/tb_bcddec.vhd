----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/21/2024 10:32:07 AM
-- Design Name: 
-- Module Name: tb_bcddec - Behavioral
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

entity tb_bcddec is
--  Port ( );
end tb_bcddec;

architecture Behavioral of tb_bcddec is

component create_number is
 Port ( sute, zeci, unitati : in std_logic_vector(3 downto 0);
        nr_bcd : out std_logic_vector(7 downto 0)
         );
end component;

signal tb_nr_bcd : std_logic_vector(7 downto 0);
signal  tb_sute , tb_zeci, tb_unitati : std_logic_vector(3 downto 0);

begin

uus: create_number port map(tb_sute , tb_zeci, tb_unitati, tb_nr_bcd);

process
begin

tb_sute <= "0001";
tb_zeci <= "0101";
tb_unitati <= "0011";
wait for 10 ns ;
--tb_nr_bcd <= "11111101";
wait;

end process;

end Behavioral;
