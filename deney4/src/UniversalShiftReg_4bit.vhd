library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity UniversalShiftReg_4bit is
    Port (
        Clock : in  STD_LOGIC;
        Reset : in  STD_LOGIC;
        S     : in  STD_LOGIC_VECTOR(1 downto 0); 
        SIR   : in  STD_LOGIC;                    
        SIL   : in  STD_LOGIC;                    
        I     : in  STD_LOGIC_VECTOR(3 downto 0); 
        Q     : out STD_LOGIC_VECTOR(3 downto 0) 
    );
end UniversalShiftReg_4bit;

architecture Structural of UniversalShiftReg_4bit is

   
    component TFlipFlop
        Port (
            T     : in  STD_LOGIC;
            Reset : in  STD_LOGIC;
            Clock : in  STD_LOGIC;
            Q     : out STD_LOGIC;
            Qn    : out STD_LOGIC
        );
    end component;

    signal Q_int : STD_LOGIC_VECTOR(3 downto 0);
    signal T_in  : STD_LOGIC_VECTOR(3 downto 0); 

begin

    -- Next-state toggle logic for each bit using basic logic gates
    T_in(3) <= ((not S(1)) and S(0) and (SIR xor Q_int(3))) or
               (S(1) and (not S(0)) and (Q_int(2) xor Q_int(3))) or
               (S(1) and S(0) and (I(3) xor Q_int(3)));

    T_in(2) <= ((not S(1)) and S(0) and (Q_int(3) xor Q_int(2))) or
               (S(1) and (not S(0)) and (Q_int(1) xor Q_int(2))) or
               (S(1) and S(0) and (I(2) xor Q_int(2)));

    T_in(1) <= ((not S(1)) and S(0) and (Q_int(2) xor Q_int(1))) or
               (S(1) and (not S(0)) and (Q_int(0) xor Q_int(1))) or
               (S(1) and S(0) and (I(1) xor Q_int(1)));

    T_in(0) <= ((not S(1)) and S(0) and (Q_int(1) xor Q_int(0))) or
               (S(1) and (not S(0)) and (SIL xor Q_int(0))) or
               (S(1) and S(0) and (I(0) xor Q_int(0)));

    
    TFF3: TFlipFlop port map (T => T_in(3), Reset => Reset, Clock => Clock, Q => Q_int(3), Qn => open);
    TFF2: TFlipFlop port map (T => T_in(2), Reset => Reset, Clock => Clock, Q => Q_int(2), Qn => open);
    TFF1: TFlipFlop port map (T => T_in(1), Reset => Reset, Clock => Clock, Q => Q_int(1), Qn => open);
    TFF0: TFlipFlop port map (T => T_in(0), Reset => Reset, Clock => Clock, Q => Q_int(0), Qn => open);

    Q <= Q_int;

end Structural;