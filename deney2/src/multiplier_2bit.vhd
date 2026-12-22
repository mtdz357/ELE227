library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity multiplier_2bit is
    Port ( A0, A1         : in  STD_LOGIC;
           B0, B1         : in  STD_LOGIC;
           P0, P1, P2, P3 : out STD_LOGIC);
end multiplier_2bit;

architecture Structural of multiplier_2bit is

    component full_adder
        Port ( A, B, Cin : in STD_LOGIC; Sum, Cout : out STD_LOGIC );
    end component;
    signal p_a1b0, p_a0b1, p_a1b1, c1 : STD_LOGIC;

begin
    
    P0     <= A0 and B0;
    p_a1b0 <= A1 and B0;
    p_a0b1 <= A0 and B1;
    p_a1b1 <= A1 and B1;

    
    FA1: full_adder port map (p_a1b0, p_a0b1, '0', P1, c1);
    FA2: full_adder port map (p_a1b1, c1,     '0', P2, P3);

end Structural;