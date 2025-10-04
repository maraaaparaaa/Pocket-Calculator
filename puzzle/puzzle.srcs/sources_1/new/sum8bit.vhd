library ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity sum8bit IS
  PORT (
   	a,b : in std_logic_vector (7 downto 0);
   	s : out std_logic_vector (7 downto 0);
   	cin: in std_logic;
   	cout: out std_logic
    );
end sum8bit;

architecture TypeArchitecture of sum8bit is

signal co: std_logic_vector(8 downto 0) := (others=>'0');

component sum1bit is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           cin : in STD_LOGIC;
           s : out STD_LOGIC;
           cout : out STD_LOGIC);
end component;

begin
	co(0)<= cin;
	cout<=co(8);
	
	eth: for i in 0 to 7 generate 
	f: sum1bit port map (a => a(i), b => b(i),cin => co(i), s => s(i), cout => co(i+1));
	end generate eth;

end TypeArchitecture;