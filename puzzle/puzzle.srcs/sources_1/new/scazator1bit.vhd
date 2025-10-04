----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/21/2024 08:34:16 AM
-- Design Name: 
-- Module Name: scazator8bit - Behavioral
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

entity scazator1bit is
    Port ( A : in STD_LOGIC;
       B : in STD_LOGIC;
       Bin : in STD_LOGIC;
       Bout : out STD_LOGIC;
       D : out STD_LOGIC);
end scazator1bit;

architecture Behavioral of scazator1bit is

begin

    D <= A xor B xor Bin;
    Bout <= ((not A) and B) or ((not A and Bin)) or (B and Bin); 

end Behavioral;
