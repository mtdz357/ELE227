library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity decoder_2to4 is
    Port ( 
        X : in  STD_LOGIC_VECTOR (1 downto 0); 
        Y : out STD_LOGIC_VECTOR (3 downto 0) 
    );
end decoder_2to4;

architecture Behavioral of decoder_2to4 is
begin
    
    Y(0) <= (not X(1)) and (not X(0)); 
    Y(1) <= (not X(1)) and      X(0);  
    Y(2) <=      X(1)  and (not X(0)); 
    Y(3) <=      X(1)  and      X(0);  
end Behavioral;