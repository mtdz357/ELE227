library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_subtractor_3bit is
    Port ( A0, A1, A2 : in  STD_LOGIC;
           B0, B1, B2 : in  STD_LOGIC;
           Sel        : in  STD_LOGIC;
           S0, S1, S2 : out STD_LOGIC;
           Cout       : out STD_LOGIC);
end adder_subtractor_3bit;

architecture Structural of adder_subtractor_3bit is

    component full_adder
        Port ( A, B, Cin : in STD_LOGIC; Sum, Cout : out STD_LOGIC );
    end component;

    signal c1, c2, bx0, bx1, bx2 : STD_LOGIC;

begin
    
    bx0 <= B0 xor Sel;
    bx1 <= B1 xor Sel;
    bx2 <= B2 xor Sel;

    
    FA0: full_adder port map (A0, bx0, Sel, S0, c1);
    FA1: full_adder port map (A1, bx1, c1,  S1, c2);
    FA2: full_adder port map (A2, bx2, c2,  S2, Cout);

end Structural;