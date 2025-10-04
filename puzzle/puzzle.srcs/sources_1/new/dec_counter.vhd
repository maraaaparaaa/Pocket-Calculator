
LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
USE ieee.std_logic_unsigned.all;

entity dec_counter IS
  PORT (
    clock : IN  std_logic;                    
    reset : IN  std_logic;
    en  : IN std_logic;                
    q: OUT std_logic_vector(3 downto 0));
 end dec_counter;

architecture TypeArchitecture of dec_counter is
signal count: std_logic_vector(3 downto 0) := (others => '0');
BEGIN

process(clock)
begin
	if rising_edge(clock) then
		if en = '1' then
		    if reset = '1' or count = "1001" then
			     count <= (others => '0');
            else
                count <= count + 1;
        
		    end if;
        elsif en = '0' then
            if reset = '1' then 
                count <= (others => '0');
            else
                count <= count;
            end if;    
		end if;
	end if;
q <= count;
end process;
end TypeArchitecture;
