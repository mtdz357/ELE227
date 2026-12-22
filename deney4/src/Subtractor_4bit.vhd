library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Subtractor_4bit is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        Diff : out STD_LOGIC_VECTOR(3 downto 0)
    );
end Subtractor_4bit;

architecture Behavioral of Subtractor_4bit is
begin
    
    Diff <= std_logic_vector(unsigned(A) - unsigned(B));
end Behavioral;