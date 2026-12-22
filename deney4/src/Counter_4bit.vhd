library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Counter_4bit is
    Port (
        Clock  : in  STD_LOGIC;
        Clear  : in  STD_LOGIC;
        Enable : in  STD_LOGIC;
        Q      : out STD_LOGIC_VECTOR(3 downto 0)
    );
end Counter_4bit;

architecture Behavioral of Counter_4bit is
    signal cnt : unsigned(3 downto 0) := (others => '0');
begin
    process (Clock)
    begin
        if Clock'event and Clock = '1' then
            if Clear = '1' then
                cnt <= (others => '0');
            elsif Enable = '1' then
                cnt <= cnt + 1;
            end if;
        end if;
    end process;

    Q <= std_logic_vector(cnt);
end Behavioral;