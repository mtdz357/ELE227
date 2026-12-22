library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity add3_module is
    Port ( 
        A : in  STD_LOGIC_VECTOR (3 downto 0); 
        S : out STD_LOGIC_VECTOR (3 downto 0) 
    );
end add3_module;

architecture Behavioral of add3_module is
begin
    
    S(3) <= A(3) or (A(2) and A(1)) or (A(2) and A(0));
    
    S(2) <= (A(3) and A(0)) or (A(2) and (not A(1)) and (not A(0)));
    
    S(1) <= (A(3) and (not A(0))) or ((not A(2)) and A(1)) or (A(1) and A(0));
    
    S(0) <= (A(3) and (not A(0))) or ((not A(3)) and (not A(2)) and A(0)) or 
            (A(2) and A(1) and (not A(0)));
end Behavioral;