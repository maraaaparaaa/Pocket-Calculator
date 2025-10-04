
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;

entity reg_mem is
  Port ( 
           A: in std_logic_vector(7 downto 0);
           LD: in std_logic;
           Q: out std_logic_vector(7 downto 0);
           clk: in std_logic
        );
end reg_mem;

architecture Behavioral of reg_mem is

begin

    process(clk)
    begin
        if rising_edge(clk) then  
            if LD = '1' then Q<=A;
            end if;
       end if;
    end process;

end Behavioral;
