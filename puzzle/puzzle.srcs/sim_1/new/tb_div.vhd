----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/22/2024 05:38:23 PM
-- Design Name: 
-- Module Name: tb_div - Behavioral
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

entity tb_div is
--  Port ( );
end tb_div;

architecture Behavioral of tb_div is

 component Divider is
     Port (clk, reset : in STD_LOGIC;
 	       start : in STD_LOGIC;
 	       m : in  STD_LOGIC_VECTOR (15 downto 0);     -- Input for dividend
           n : in  STD_LOGIC_VECTOR (7 downto 0);    -- Input for divisor 
           quotient : out  STD_LOGIC_VECTOR (7 downto 0);    -- Output for quotient
           remainder : out  STD_LOGIC_VECTOR (7 downto 0);    -- Output for remainder
	       ready, ovfl : out STD_LOGIC);    -- Indicates end of algorithm and overflow condition
 end component;

signal tbclk, tbreset : STD_LOGIC := '0';
signal tbstart : STD_LOGIC;
signal tbX : std_logic_vector(15 downto 0);
signal tbn ,tbquotient ,tbremainder :  STD_LOGIC_VECTOR (7 downto 0);    -- Output for remainder
signal tbready, tbovfl : std_logic;

begin

uus:  divider port map ( tbclk, tbreset, tbstart, tbx, tbn, tbquotient, tbremainder, tbready, tbovfl);

tbclk<= not tbclk after 10 ns;

process
begin
tbx <= "0000000000001010";
tbn <= "00000010";
tbstart <= '1';
wait ;
end process;
end Behavioral;
