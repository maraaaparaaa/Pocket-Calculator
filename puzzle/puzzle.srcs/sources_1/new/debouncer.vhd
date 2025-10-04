----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.04.2024 13:11:13
-- Design Name: 
-- Module Name: debouncer - Behavioral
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

entity debouncer is
    Port ( clk100 : in STD_LOGIC;
            btn : in STD_LOGIC; 
           en : in STD_LOGIC;
           btn_db : out STD_LOGIC);
end debouncer;

architecture Behavioral of debouncer is
component d_flipflop is
    Port ( clk100 : in STD_LOGIC;
           en : in STD_LOGIC;
           d : in STD_LOGIC;
           q : out STD_LOGIC);
end component;

component freq_div_1hz is
    port(
    clk100: in STD_LOGIC;
    clk1: out STD_LOGIC);
end component;
signal s1, s2, s3, s4: STD_LOGIC;
begin
 fd: freq_div_1hz port map(clk100 => clk100, clk1 => s1);
 d1: d_flipflop port map(clk100 => clk100, en => s1, d => btn, q => s2);
 d2: d_flipflop port map(clk100 => clk100, en => '1', d => s2, q => s3);
 d3: d_flipflop port map(clk100 => clk100, en => '1', d => s3, q => s4);
btn_db <= s2 and s3 and s4;
end Behavioral;
