library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity VendingMachine is
    Port (
        Clock : in  STD_LOGIC;
        Reset : in  STD_LOGIC;
        C     : in  STD_LOGIC; 
        W     : in  STD_LOGIC; 
        B     : in  STD_LOGIC; 
        WD    : out STD_LOGIC; 
        BD    : out STD_LOGIC; 
        CD    : out STD_LOGIC  
    );
end VendingMachine;

architecture Structural of VendingMachine is


    component JKFlipFlop
        Port (
            J     : in  STD_LOGIC;
            K     : in  STD_LOGIC;
            Reset : in  STD_LOGIC;
            Clock : in  STD_LOGIC;
            Q     : out STD_LOGIC;
            Qn    : out STD_LOGIC
        );
    end component;

    signal Q1, Q0   : STD_LOGIC;
    signal Q1n, Q0n : STD_LOGIC;
    signal J1, K1   : STD_LOGIC;
    signal J0, K0   : STD_LOGIC;

begin


    J1 <= Q0 and C;
    K1 <= W or (Q0 and B);

    J0 <= C;
    K0 <= W or (Q1 and B) or (Q1n and C);


    FF1: JKFlipFlop port map (J => J1, K => K1, Reset => Reset, Clock => Clock, Q => Q1, Qn => Q1n);
    FF0: JKFlipFlop port map (J => J0, K => K0, Reset => Reset, Clock => Clock, Q => Q0, Qn => Q0n);


    WD <= W and (Q1 or Q0);
    BD <= B and Q1 and Q0;
    CD <= (W and Q1) or (C and Q1 and Q0);

end Structural;