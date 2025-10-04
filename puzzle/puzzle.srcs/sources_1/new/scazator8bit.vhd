
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity scazator8biti is
  Port ( A,B : in std_logic_vector( 7 downto 0);
         D : out std_logic_vector( 7 downto 0);
         Bin: in std_logic;
         Bout: out std_logic
         );
end scazator8biti;

architecture Behavioral of scazator8biti is

signal bo: std_logic_vector(8 downto 0) := (others=>'0'); 
signal X,Y : std_logic_vector(7 downto 0) := (others => '0');

component scazator1bit is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           Bin : in STD_LOGIC;
           Bout : out STD_LOGIC;
           D : out STD_LOGIC);
end component;

begin

    bo(0)<= Bin;
	Bout<=bo(8);
	
	process(A,B)
	begin
	if A<B then 
	   X<=B;
	   Y<=A;
	else X<=A;
	     Y<=B;
	end if;
	
	end process;
	
	et: for i in 0 to 7 generate 
	f: scazator1bit port map (X(i),Y(i),bo(i),bo(i+1), D(i));
	end generate et;

end Behavioral;
