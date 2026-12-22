library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RippleCounter_4bit is
    Port (
        Clock : in  STD_LOGIC;
        Reset : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0) -- Counter outputs
    );
end RippleCounter_4bit;

architecture Structural of RippleCounter_4bit is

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

    signal Q_int  : STD_LOGIC_VECTOR(3 downto 0); 
    signal Qn_int : STD_LOGIC_VECTOR(2 downto 0); 

begin


    JKFF0: JKFlipFlop port map (J => '1', K => '1', Reset => Reset, Clock => Clock,     Q => Q_int(0), Qn => Qn_int(0));
    JKFF1: JKFlipFlop port map (J => '1', K => '1', Reset => Reset, Clock => Qn_int(0), Q => Q_int(1), Qn => Qn_int(1));
    JKFF2: JKFlipFlop port map (J => '1', K => '1', Reset => Reset, Clock => Qn_int(1), Q => Q_int(2), Qn => Qn_int(2));
    JKFF3: JKFlipFlop port map (J => '1', K => '1', Reset => Reset, Clock => Qn_int(2), Q => Q_int(3), Qn => open);

    Q <= Q_int;

end Structural;