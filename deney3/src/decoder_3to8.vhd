library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity decoder_3to8 is
    Port ( 
        A : in  STD_LOGIC_VECTOR (2 downto 0); 
        D : out STD_LOGIC_VECTOR (7 downto 0)  
    );
end decoder_3to8;

architecture Behavioral of decoder_3to8 is
begin
    
    D(0) <= (not A(2)) and (not A(1)) and (not A(0)); 
    D(1) <= (not A(2)) and (not A(1)) and      A(0);  
    D(2) <= (not A(2)) and      A(1)  and (not A(0)); 
    D(3) <= (not A(2)) and      A(1)  and      A(0);  
    D(4) <=      A(2)  and (not A(1)) and (not A(0)); 
    D(5) <=      A(2)  and (not A(1)) and      A(0);  
    D(6) <=      A(2)  and      A(1)  and (not A(0)); 
    D(7) <=      A(2)  and      A(1)  and      A(0);  
end Behavioral;