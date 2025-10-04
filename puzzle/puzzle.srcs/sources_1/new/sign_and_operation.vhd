----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/21/2024 12:01:33 AM
-- Design Name: 
-- Module Name: sign_and_operation - Behavioral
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

entity sign_and_operation is
  Port (
      greater_than : in std_logic;
      equal: in std_logic;
      semn1 : in std_logic;
      semn2 : in std_logic;
      sum, sub, div, mul: in std_logic;
      semn_final: out std_logic; -- 0 daca e pozitiv, 1 daca e negativ
      operatie : out std_logic_vector(1 downto 0) -- 00 add, 01 sub, 10 mul, 11 div
       );
end sign_and_operation;

architecture Behavioral of sign_and_operation is
signal sn : std_logic := '0';
signal op : std_logic_vector(1 downto 0) := (others => '0');

begin

    process(semn1, semn2, sum, sub, mul, div)
    begin
    
    if sum = '1' then 
    
        if semn1 = '0' and semn2 = '0' then 
            sn <= '0'; op <= "00";
        elsif  semn1 = '1' and semn2 = '0' and greater_than = '1' then
            sn <= '1'; op <= "01";
        elsif  semn1 = '0' and semn2 = '1' and greater_than = '1' then
            sn <= '0'; op <= "01";
        elsif  semn1 = '0' and semn2 = '1' and greater_than = '0' and equal = '0' then
            sn <= '1'; op <= "01";
        elsif  semn1 = '1' and semn2 = '0' and greater_than = '0' and equal = '0' then 
            sn <= '0'; op <= "01";
        elsif  semn1 = '1' and semn2 = '1' then
            sn <= '1' ; op <="00";
        else sn <= '0'; op <="01";
        end if;
        
    elsif sub = '1' then 
        if semn1 = '0' and semn2 = '0' and greater_than = '1' then 
            sn <= '0'; op <= "01";
        elsif semn1 = '0' and semn2 = '0' and greater_than = '0' and equal = '0' then 
            sn <= '1'; op <= "01";    
        elsif  semn1 = '1' and semn2 = '0' then
            sn <= '1'; op <= "00";
        elsif  semn1 = '0' and semn2 = '1' then
            sn <= '1'; op <= "00";
        elsif  semn1 = '1' and semn2 = '1' and greater_than  = '1' then
            sn <= '1' ; op <="01";
        elsif  semn1 = '1' and semn2 = '1' and greater_than  = '0' then
            sn <= '0' ; op <="01";
        else sn <= '0' ; op <= "01";
        end if;     
        
    elsif div = '1' then 
            op <= "11";
        if semn1 = '0' and semn2 = '0' then sn <= '0' ; 
        elsif semn1 = '1' and semn2 = '1' then sn <= '0';
        else sn <= '1';
        end if;  
       
    elsif mul = '1' then 
            op <= "10";
        if semn1 = '0' and semn2 = '0' then sn <= '0' ; 
        elsif semn1 = '1' and semn2 = '1' then sn <= '0';
        else sn <= '1';
        end if;  
    
    else sn <= '0';
    end if;
    end process;
    
   operatie <= op;
   semn_final <= sn;

end Behavioral;