library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Testbench for BCD-to-7-Segment Decoder
entity tb_bcd_to_7seg is
end tb_bcd_to_7seg;

architecture Behavioral of tb_bcd_to_7seg is

    component bcd_to_7seg
        Port ( 
            D   : in  STD_LOGIC;
            C   : in  STD_LOGIC;
            B   : in  STD_LOGIC;
            A   : in  STD_LOGIC;
            seg : out STD_LOGIC_VECTOR (6 downto 0)
        );
    end component;

    signal test_vec : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal seg      : STD_LOGIC_VECTOR (6 downto 0);

begin
    UUT: bcd_to_7seg port map (
        D   => test_vec(3),
        C   => test_vec(2),
        B   => test_vec(1),
        A   => test_vec(0),
        seg => seg
    );
    stim_proc: process
    begin
        for i in 0 to 15 loop
            test_vec <= std_logic_vector(to_unsigned(i, 4));
            wait for 20 ns;
        end loop;
        wait;
    end process;

end Behavioral;