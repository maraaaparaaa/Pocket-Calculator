
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity display is
  Port (in0: in STD_LOGIC_VECTOR(3 downto 0); 
        in1: in STD_LOGIC_VECTOR(3 downto 0); 
        in2: in STD_LOGIC_VECTOR(3 downto 0); 
        in3: in STD_LOGIC_VECTOR(3 downto 0); 
        in4: in STD_LOGIC_VECTOR(3 downto 0); 
        in5: in STD_LOGIC_VECTOR(3 downto 0);
        in6: in STD_LOGIC_VECTOR(3 downto 0);  
        in7: in STD_LOGIC_VECTOR(3 downto 0); 
        clk100: in STD_LOGIC;
        Ncatod: out STD_LOGIC_VECTOR(6 downto 0);
        Nanod: out STD_LOGIC_VECTOR(7 downto 0));
end display;

architecture Behavioral of display is

component frecv_div_disp is
    port(
    clk100: in STD_LOGIC;
    clk0: out STD_LOGIC_VECTOR(2 downto 0));
end component;

component mux4bit is
  Port (input0: in STD_LOGIC_VECTOR(3 downto 0);
        input1: in STD_LOGIC_VECTOR(3 downto 0);
        input2: in STD_LOGIC_VECTOR(3 downto 0);
        input3: in STD_LOGIC_VECTOR(3 downto 0);
        input4: in STD_LOGIC_VECTOR(3 downto 0);
        input5: in STD_LOGIC_VECTOR(3 downto 0);
        input6: in STD_LOGIC_VECTOR(3 downto 0);
        input7: in STD_LOGIC_VECTOR(3 downto 0);
        sel: in STD_LOGIC_VECTOR(2 downto 0);
        output: out STD_LOGIC_VECTOR(3 downto 0));
end component;

component mux8bit is
  Port (input0: in STD_LOGIC_VECTOR(7 downto 0);
        input1: in STD_LOGIC_VECTOR(7 downto 0);
        input2: in STD_LOGIC_VECTOR(7 downto 0);
        input3: in STD_LOGIC_VECTOR(7 downto 0);
        input4: in STD_LOGIC_VECTOR(7 downto 0);
        input5: in STD_LOGIC_VECTOR(7 downto 0);
        input6: in STD_LOGIC_VECTOR(7 downto 0);
        input7: in STD_LOGIC_VECTOR(7 downto 0);
        sel: in STD_LOGIC_VECTOR(2 downto 0);
        output: out STD_LOGIC_VECTOR(7 downto 0));
end component;

component segdec is
Port ( input : in STD_LOGIC_VECTOR(3 downto 0);
        segment : out STD_LOGIC_VECTOR(6 downto 0));
end component;

signal sel: STD_LOGIC_VECTOR(2 downto 0);
signal indec: STD_LOGIC_VECTOR(3 downto 0);

begin
fq: frecv_div_disp port map(clk100 => clk100, clk0 => sel);
m4: mux4bit port map(input0 => in0, input1 => in1, input2 => in2, input3 => in3, input4 => in4, input5 => in5, input6 => in6,
 input7 => in7, sel => sel, output => indec);
sd: segdec port map(input => indec, segment => Ncatod);
m8: mux8bit port map(input0 => "11111110", input1 => "11111101", input2 => "11111011", input3 => "11110111", input4 => "11101111", input5 => "11011111",
 input6 => "10111111", input7 => "01111111", sel => sel, output => Nanod);
end Behavioral;
