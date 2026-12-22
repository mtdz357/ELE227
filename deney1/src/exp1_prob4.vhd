library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity exp1_prob4 is
    Port ( x, y, z : in STD_LOGIC; A, B, C : out STD_LOGIC );
end exp1_prob4;

architecture Behavioral of exp1_prob4 is
begin
    A <= (x and y) or (x and z) or (y and z);
    B <= x xor y xor z;
    C <= not z;
end Behavioral;
