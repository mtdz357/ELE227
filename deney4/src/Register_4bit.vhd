library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Register_4bit is
    Port (
        Clock : in  STD_LOGIC;
        Load  : in  STD_LOGIC;
        D     : in  STD_LOGIC_VECTOR(3 downto 0);
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end Register_4bit;

architecture Behavioral of Register_4bit is
    signal reg_val : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
begin
    process (Clock)
    begin
        if Clock'event and Clock = '1' then
            if Load = '1' then
                reg_val <= D;
            end if;
        end if;
    end process;

    Q <= reg_val;
end Behavioral;