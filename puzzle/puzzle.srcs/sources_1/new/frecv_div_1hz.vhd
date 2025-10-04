
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity freq_div_1hz is
    port(
    clk100: in STD_LOGIC;
    clk1: out STD_LOGIC);
end freq_div_1hz;

architecture Behavioral of freq_div_1hz is
signal counter: integer := 0;
signal temp : std_logic := '0';
begin
process(clk100)

begin
    if clk100'EVENT and clk100 = '1' then
            counter <= counter + 1;
    if (counter = 50000000-1) then
            temp <= not temp;
    counter <= 0;
    end if;
    end if;
   clk1 <= temp;
end process;
end Behavioral;
