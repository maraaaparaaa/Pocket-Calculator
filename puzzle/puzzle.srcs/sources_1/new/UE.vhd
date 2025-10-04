
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity UE is
  Port (clk : in std_logic;
        reset, cancel : in std_logic;
        en : in std_logic_vector(2 downto 0);
        button_in : in std_logic;
        sign1, sign2, sum, sub, mul, div : in std_logic;
        Nanod : out std_logic_vector(7 downto 0);
        Ncatod : out std_logic_vector(6 downto 0);
        --st_0, st_1, st_2, st_3, st_4, wait_release : out std_logic;
        Error : out std_logic
         );
end UE;

architecture Behavioral of UE is

component UC is
  Port (clk, reset, cancel : in std_logic;
        LDX, LDY, LDres, LDmemMul, LDmemdiv : out std_logic;
        ENmul, ENdiv : out std_logic;
        Done_mul : in std_logic;
        Done_div : in std_logic;
        mul, div : in std_logic;
        reset_counters : out std_logic;
        Y : in std_logic_vector(7 downto 0);
        Error : out std_logic;
        button_out : in std_logic);
end component;

component dec_counter is
  PORT (
    clock : in std_logic;                    
    reset : in std_logic;
    en : in std_logic;                
    q: out std_logic_vector(3 downto 0));
END component;

component counter2_0 is
  PORT (
    clock : IN  std_logic;                    
    reset : IN  std_logic;
    en  : IN std_logic;                
    q: OUT std_logic_vector(3 downto 0));
end component;

component display is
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
end component;

component debouncer is
    Port ( clk100 : in STD_LOGIC;
            btn : in STD_LOGIC; 
           en : in STD_LOGIC;
           btn_db : out STD_LOGIC);
end component;

component freq_div_1hz is
    port(
    clk100: in STD_LOGIC;
    clk1: out STD_LOGIC);
end component;

component mux_in is
  Port (sel : in std_logic_vector(3 downto 0);
        output : out integer);
end component;

component reg_mem is
  Port ( 
           A: in std_logic_vector(7 downto 0);
           LD: in std_logic;
           Q: out std_logic_vector(7 downto 0);
           clk: in std_logic
        );
end component;

component create_number is
 Port ( sute, zeci, unitati : in std_logic_vector(3 downto 0);
        nr_bcd : out std_logic_vector(7 downto 0)
         );
end component;

component sum8bit is
  PORT (
   	a,b : in std_logic_vector (7 downto 0);
   	s : out std_logic_vector (7 downto 0);
   	cin: in std_logic;
   	cout: out std_logic
    );
end component;

component bcd_to_dec is
  Port ( nr_bcd : in std_logic_vector(15 downto 0);
         sute , zeci, unitati : out std_logic_vector(3 downto 0)
         );
end component;

component comp8bit is
    Port ( A : in STD_LOGIC_vector(7 downto 0);
       B : in STD_LOGIC_vector(7 downto 0);
       less : out STD_LOGIC;
       equal : out STD_LOGIC;
       greater : out STD_LOGIC);
end component;

component sign_and_operation is
  Port (
      greater_than : in std_logic;
      equal: in std_logic;
      semn1 : in std_logic;
      semn2 : in std_logic;
      sum, sub, div, mul: in std_logic;
      semn_final: out std_logic; -- 0 daca e pozitiv, 1 daca e negativ
      operatie : out std_logic_vector(1 downto 0) -- 00 add, 01 sub, 10 mul, 11 div
       );
end component;

component scazator8biti is
  Port ( A,B : in std_logic_vector( 7 downto 0);
         D : out std_logic_vector( 7 downto 0);
         Bin: in std_logic;
         Bout: out std_logic
         );
end component;

component MultTop is
    port ( Multiplier: in std_logic_vector(7 downto 0);
           Multiplicand: in std_logic_vector(7 downto 0);
           Product: out std_logic_vector(15 downto 0);
           Start: in std_logic;
           Clk: in std_logic;
           Done: out std_logic);
end component;

component mem_mul_div is
    Port (
            res_alg : in std_logic_vector(15 downto 0);
            LD : in std_logic;
            clk : in std_logic;
            Output : out std_logic_vector(15 downto 0)
     );
end component;

component Divider is
     Port (clk, reset : in STD_LOGIC;
 	       start : in STD_LOGIC;
 	       m : in  STD_LOGIC_VECTOR (15 downto 0);     -- Input for dividend
           n : in  STD_LOGIC_VECTOR (7 downto 0);    -- Input for divisor 
           quotient : out  STD_LOGIC_VECTOR (7 downto 0);    -- Output for quotient
           remainder : out  STD_LOGIC_VECTOR (7 downto 0);    -- Output for remainder
	       ready, ovfl : out STD_LOGIC);    -- Indicates end of algorithm and overflow condition
end component;

component reg_result is
    Port ( 
           clk: in std_logic;
           LD : in std_logic;
           clear: in std_logic;
           sum : in std_logic_vector(8 downto 0);
           dif : in std_logic_vector(7 downto 0);
           mul : in std_logic_vector(15 downto 0);
           div : in std_logic_vector(15 downto 0);
           semn : in STD_LOGIC;
           operatie : in STD_LOGIC_VECTOR (1 downto 0);
           rezultat : out STD_LOGIC_VECTOR (15 downto 0);
           cat : out std_logic_vector(15 downto 0);
           semn_out : out std_logic_vector(3 downto 0)
           );
end component;


signal in1, in2, in3, in7, sut, zec, unit: std_logic_vector(3 downto 0);
signal buttonC, clk1 : std_logic;

signal nr_bcd, X, Y, suma, diferenta, cat, rest : std_logic_vector(7 downto 0) := (others => '0');

signal LDX, LDY, cout, bout, LDresult, ENmul, Done_mul, LDmul, LDdiv, Done_div, ENdiv, ovfl: std_logic := '0';

signal less_than, equal, greater_than , sign: std_logic;
signal operation : std_logic_vector(1 downto 0) ;

signal sign_out: std_logic_vector(3 downto 0) := "1111";
signal sumout : std_logic_vector(8 downto 0);
signal produs, prodout, division, divout, cat_out, div_in : std_logic_vector(15 downto 0);
signal result : std_logic_vector(15 downto 0);

signal sutc, zecc, unitc : std_logic_vector(3 downto 0) := (others => '0');

signal reset_count: std_logic := '0';

signal TESTcat : std_logic_vector(15 downto 0);

begin

fd: freq_div_1hz port map(clk100 => clk, clk1 => clk1);
c1: dec_counter port map(clock => clk1, reset => reset_count, en => en(0), q => in1);
c2: dec_counter port map(clock => clk1, reset => reset_count, en => en(1), q => in2);
c3: counter2_0 port map(clock => clk1, reset => reset_count, en => en(2), q => in3);

d: debouncer port map(clk100 => clk, btn => button_in, en => '1', btn_db => buttonC);

bcd: create_number port map ( sute => in3, zeci => in2, unitati => in1 , nr_bcd => nr_bcd);

nrx: reg_mem port map( A => nr_bcd, LD => LDX, Q => X, clk => clk); 
nry: reg_mem port map( A => nr_bcd, LD => LDY, Q => Y, clk => clk); 

s: sum8bit port map( a => X, b => Y, s => suma, cin=>'0', cout => cout);
    sumout <= cout & suma;
    
dd: scazator8biti port map ( A => X, B => Y, D => diferenta, Bin => '0', Bout => bout);

prod: MultTop port map (Multiplier => X , Multiplicand => Y , Product => produs, Start => ENmul , Clk => clk , Done => Done_mul );

divi: Divider port map(clk => clk, reset => reset, start => ENdiv, m => div_in, n => Y, quotient => cat, remainder => rest, ready => Done_div, ovfl => ovfl);
      division <= cat & rest;
      div_in <= "00000000" & X;
      --TESTcat <= "00000000" & cat;

memmul: mem_mul_div port map ( res_alg => produs, LD => LDmul, clk => clk, Output => prodout );
memdiv: mem_mul_div port map ( res_alg => division, LD => LDdiv, clk => clk , Output => divout);

cmp: comp8bit port map ( A => X , B => Y, less => less_than, equal => equal , greater => greater_than);
op: sign_and_operation port map ( greater_than => greater_than, equal => equal, semn1 => sign1, semn2 => sign2, sum => sum, sub => sub, div => div, mul => mul, semn_final=> sign , operatie => operation);

res: reg_result port map ( clk => clk, LD => LDresult , clear => reset, sum => sumout , dif => diferenta , mul => prodout, div => divout , semn => sign, operatie => operation, rezultat => result, cat => cat_out, semn_out => sign_out ) ;

outnr: bcd_to_dec port map(nr_bcd => result, sute => sut, zeci=> zec, unitati => unit);

outdiv: bcd_to_dec port map(nr_bcd => cat_out , sute => sutc, zeci=> zecc, unitati => unitc);

c: UC port map(clk => clk, reset => reset, cancel => cancel , LDX => LDX, LDY => LDY ,LDres => LDresult, LDmemMul => LDmul, 
                LDmemdiv => LDdiv, ENmul => ENmul, ENdiv => ENdiv, Done_mul => Done_mul , Done_div => Done_div, mul => mul, 
                div => div, reset_counters => reset_count , Y => Y,
                button_out => buttonC, Error => Error);

di: display port map(in0 => in1, in1 => in2, in2 => in3, in3 => "1111", in4 => unit, in5 => zec, in6 => sut, in7 => sign_out, clk100 => clk, Ncatod => Ncatod, Nanod => Nanod);
end Behavioral;





