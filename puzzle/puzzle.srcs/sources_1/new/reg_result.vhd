----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/13/2024 06:32:12 PM
-- Design Name: 
-- Module Name: Reg_result - Behavioral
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
use ieee.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity reg_result is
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
end reg_result;

architecture Behavioral of reg_result is

begin

 process(clk)
 begin
 
    if rising_edge(clk) then
        
        if clear = '1' then rezultat <= "0000000000000000"; 
                            cat <= (others => '0');
        end if;
        
        if LD = '1' then 
            if semn = '1' then 
            semn_out <= "1010";
            else semn_out <= "1111";
            end if;
            
            case operatie is
            
                when "00" => 
                    for i in 8 downto 0 loop
                        rezultat(i) <= sum(i);
                    end loop ;
                    for i in 9 to 15 loop
                        rezultat(i) <= '0';
                    end loop;   
                                         
                 when "01" =>   
                    for i in 7 downto 0 loop
                        rezultat(i) <= dif(i);
                    end loop ;
                    for i in 8 to 15 loop
                        rezultat(i) <= '0';
                    end loop; 
                    
                 when "10" =>
                     for i in 15 downto 0 loop
                        rezultat(i) <= mul(i);
                     end loop ;
                     
                 when "11" =>
                     for i in 7 downto 0 loop
                         rezultat(i) <= div(i);
                     end loop ; 
                    for i in 15 downto 8 loop
                         rezultat(i) <= '0';
                         cat(i-8) <= div(i);
                         cat(i) <= '0';
                     end loop;                              
                     
                 when others => rezultat <= "0000000000000000";                        
            end case;
        end if;
    end if;
 end process;

end Behavioral;
