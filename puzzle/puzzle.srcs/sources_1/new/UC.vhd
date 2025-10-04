----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/20/2024 11:05:22 PM
-- Design Name: 
-- Module Name: UC - Behavioral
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

entity UC is
  Port (clk, reset, cancel : in std_logic;
        LDX, LDY, LDres, LDmemMul, LDmemdiv: out std_logic;
        ENmul,ENdiv : out std_logic;
        Done_mul : in std_logic;
        Done_div : in std_logic;
        mul, div : in std_logic;
        reset_counters : out std_logic;
        Y : in std_logic_vector(7 downto 0);
        Error: out std_logic;
        button_out : in std_logic
      --  st_0, st_1, st_2, st_3, st_4, wait_release : out std_logic
      );
end UC;

architecture Behavioral of UC is

type states is (st0, st1, st2, st3, st4, st5, waitrelease, waitrelease2, waitrelease3, st6, st7,waitfordonemul,waitfordonediv, errstate);

signal state, nxstate : states := st0;

begin


process(clk)
begin
    if rising_edge(clk) then 
    if reset = '1' then state <= st0;
    elsif cancel = '1' then
        if state = st2 then state <= st1;
        else state <= waitrelease;
        end if;
    else
        state <= nxstate;
    end if;
    end if;
end process;


process(state,reset,cancel)

begin
    ldy <= '0'; ldx <='0'; LDres<= '0'; ENmul <= '0'; endiv<='0';  reset_counters <= '0';
   -- st_0 <= '0'; st_1<= '0'; st_2 <= '0'; st_3 <= '0'; st_4 <= '0';wait_release <= '0'; 
   Error <= '0';
    
    case state is
    when st0 => if reset = '1' then 
                    reset_counters <= '1';
                    nxstate <= st0;
                else nxstate <= st1;
                end if;

    when st1 => if button_out = '1' then 
                    LDX <= '1';
                    nxstate <= waitrelease;
                else nxstate <= st1;
                end if;

    when waitrelease => if button_out = '1' then 
                            nxstate <= waitrelease;
                        elsif button_out = '0' then nxstate <= st2;
                        else nxstate <= waitrelease;
                        end if;

    when st2 => if button_out = '1' then 
                  nxstate <= waitrelease2;
                  LDY <= '1';  
               else nxstate <= st2;
               end if; 
    
    when waitrelease2 =>  if button_out = '1' then 
                           nxstate <= waitrelease2;
                          elsif button_out = '0' then nxstate <= st3;
                          else nxstate <= waitrelease2;
                          end if;
                          
    when st3 => if mul = '1' then 
                    ENmul <= '1' ; nxstate <= waitfordonemul;
                elsif div = '1' then 
                    if Y = "00000000" then 
                       nxstate <= errstate;
                    else
                    ENdiv <= '1' ; nxstate <= waitfordonediv;
                    end if;
                else nxstate <= st6;
                end if;  
    
    when errstate => if reset = '1' then nxstate <= st0;
                     else Error <= '1' ; nxstate <= errstate;
                     end if;                
    
    when waitfordonemul => if Done_mul <= '0' then nxstate <= st4;
                            else nxstate <= waitfordonemul;
                            end if;
   
    when st4 => if Done_mul = '1' then 
                    LDmemMul <= '1'; nxstate <= st6;
                else nxstate <= st4;
                end if;
   
    when waitfordonediv => if Done_div <= '0' then nxstate <= st5;
                            else nxstate <= waitfordonediv;
                          end if;
                          
    when st5 => if Done_div <= '1' then 
                    LDmemdiv <= '1'; nxstate <= st6;
                else nxstate <= st5;
                end if;
                
    when st6 => if button_out = '1' then 
                ldres <= '1'; 
                nxstate <= waitrelease3; 
                else nxstate <= st6;
                end if;
    
    when waitrelease3 => if button_out = '1' then 
                         nxstate <= waitrelease3;
                         elsif button_out = '0' then nxstate <= st0;
                         else nxstate <= waitrelease3;
                         end if;
    
    when others => nxstate <= st0;
   end case;

end process;

end Behavioral;

