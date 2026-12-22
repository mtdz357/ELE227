library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Decoder_3to8 is
    Port (
        X : in  STD_LOGIC_VECTOR(2 downto 0); -- 3-bit input
        M : out STD_LOGIC_VECTOR(7 downto 0)  -- 8 minterm outputs (m0..m7)
    );
end Decoder_3to8;

architecture Behavioral of Decoder_3to8 is
begin
    -- Basic logic gate implementation of a 3-to-8 decoder
    M(0) <= (not X(2)) and (not X(1)) and (not X(0));
    M(1) <= (not X(2)) and (not X(1)) and X(0);
    M(2) <= (not X(2)) and X(1)       and (not X(0));
    M(3) <= (not X(2)) and X(1)       and X(0);
    M(4) <= X(2)       and (not X(1)) and (not X(0));
    M(5) <= X(2)       and (not X(1)) and X(0);
    M(6) <= X(2)       and X(1)       and (not X(0));
    M(7) <= X(2)       and X(1)       and X(0);
end Behavioral;