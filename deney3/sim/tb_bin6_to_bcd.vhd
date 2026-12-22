library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Testbench for 6-Bit Binary to 2-Digit BCD Converter
entity tb_bin6_to_bcd is
end tb_bin6_to_bcd;

architecture Behavioral of tb_bin6_to_bcd is

    component bin6_to_bcd
        Port ( 
            B    : in  STD_LOGIC_VECTOR (5 downto 0);
            Tens : out STD_LOGIC_VECTOR (3 downto 0);
            Ones : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

    signal B    : STD_LOGIC_VECTOR (5 downto 0) := (others => '0');
    signal Tens : STD_LOGIC_VECTOR (3 downto 0);
    signal Ones : STD_LOGIC_VECTOR (3 downto 0);

begin
    UUT: bin6_to_bcd port map (
        B    => B,
        Tens => Tens,
        Ones => Ones
    );
    stim_proc: process
    begin
        for i in 0 to 63 loop
            B <= std_logic_vector(to_unsigned(i, 6));
            wait for 10 ns;
        end loop;
        wait;
    end process;

end Behavioral;