----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/22/2024 02:23:58 PM
-- Design Name: 
-- Module Name: mem_mul_div - Behavioral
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

entity mem_mul_div is
    Port (
            res_alg : in std_logic_vector(15 downto 0);
            LD : in std_logic;
            clk : in std_logic;
            Output : out std_logic_vector(15 downto 0)
     );
end mem_mul_div;

architecture Behavioral of mem_mul_div is

begin

    process(clk)
    begin
        if rising_edge(clk) then 
            if LD = '1' then 
                Output <= res_alg;
            end if;
        end if;
    end process;

end Behavioral;
