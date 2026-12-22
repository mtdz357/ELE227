library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Decoder_2to4 is
    Port (
        En : in  STD_LOGIC;                    -- Memory enable input
        A  : in  STD_LOGIC_VECTOR(1 downto 0); -- 2-bit address input
        Y  : out STD_LOGIC_VECTOR(3 downto 0)  -- One-hot word select outputs
    );
end Decoder_2to4;

architecture Behavioral of Decoder_2to4 is
begin
    -- Basic logic gate implementation of 2-to-4 decoder with enable
    Y(0) <= En and (not A(1)) and (not A(0));
    Y(1) <= En and (not A(1)) and A(0);
    Y(2) <= En and A(1)       and (not A(0));
    Y(3) <= En and A(1)       and A(0);
end Behavioral;