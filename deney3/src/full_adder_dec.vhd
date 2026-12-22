library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity full_adder_dec is
    Port ( 
        X    : in  STD_LOGIC; 
        Y    : in  STD_LOGIC; 
        Cin  : in  STD_LOGIC; 
        Sum  : out STD_LOGIC; 
        Cout : out STD_LOGIC  
    );
end full_adder_dec;

architecture Structural of full_adder_dec is   
    component decoder_3to8
        Port ( 
            A : in  STD_LOGIC_VECTOR (2 downto 0);
            D : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;
    
    signal dec_in  : STD_LOGIC_VECTOR (2 downto 0);
    signal dec_out : STD_LOGIC_VECTOR (7 downto 0);

begin    
    dec_in <= X & Y & Cin; 
    U1: decoder_3to8 port map (
        A => dec_in,
        D => dec_out
    );    
    Sum  <= dec_out(1) or dec_out(2) or dec_out(4) or dec_out(7);
    Cout <= dec_out(3) or dec_out(5) or dec_out(6) or dec_out(7);

end Structural;