
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sum1bit is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           cin : in STD_LOGIC;
           s : out STD_LOGIC;
           cout : out STD_LOGIC);
end sum1bit;

architecture Behavioral of sum1bit is

begin
   cout <= (a and b) or (cin and b) or (cin and a) ; 
   s <= a xor b xor cin;

end Behavioral;
