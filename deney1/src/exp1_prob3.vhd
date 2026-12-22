library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity exp1_prob3 is
    Port ( A, B, C : in STD_LOGIC; F : out STD_LOGIC );
end exp1_prob3;

architecture Behavioral of exp1_prob3 is
begin
    F <= (not A and B and not C) or (not A and B and C) or
         (A and not B and not C) or (A and B and C);
end Behavioral;
