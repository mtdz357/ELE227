library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SquareROM_3bit is
    Port (
        X : in  STD_LOGIC_VECTOR(2 downto 0);
        Y : out STD_LOGIC_VECTOR(5 downto 0)  
    );
end SquareROM_3bit;
architecture Structural of SquareROM_3bit is
    component Decoder_3to8
        Port (
            X : in  STD_LOGIC_VECTOR(2 downto 0);
            M : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;
    signal M : STD_LOGIC_VECTOR(7 downto 0); 
begin
    DEC: Decoder_3to8
        port map (
            X => X,
            M => M
        );
    Y(5) <= M(6) or M(7);
    Y(4) <= M(4) or M(5) or M(7);
    Y(3) <= M(3) or M(5);
    Y(2) <= M(2) or M(6);
    Y(1) <= '0';        
    Y(0) <= X(0);       

end Structural;