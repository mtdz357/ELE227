library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bin6_to_bcd is
    Port ( 
        B    : in  STD_LOGIC_VECTOR (5 downto 0); 
        Tens : out STD_LOGIC_VECTOR (3 downto 0); 
        Ones : out STD_LOGIC_VECTOR (3 downto 0)  
    );
end bin6_to_bcd;

architecture Structural of bin6_to_bcd is

    component add3_module
        Port ( 
            A : in  STD_LOGIC_VECTOR (3 downto 0);
            S : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

    signal in1, out1 : STD_LOGIC_VECTOR (3 downto 0);
    signal in2, out2 : STD_LOGIC_VECTOR (3 downto 0);
    signal in3, out3 : STD_LOGIC_VECTOR (3 downto 0);

begin
    in1 <= '0' & B(5) & B(4) & B(3);
    U1: add3_module port map (A => in1, S => out1);

    in2 <= out1(2) & out1(1) & out1(0) & B(2);
    U2: add3_module port map (A => in2, S => out2);

    in3 <= out2(2) & out2(1) & out2(0) & B(1);
    U3: add3_module port map (A => in3, S => out3);

    Tens <= '0' & out1(3) & out2(3) & out3(3);      
    Ones <= out3(2) & out3(1) & out3(0) & B(0);     

end Structural;