library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_half_adder is
end tb_half_adder;

architecture Behavioral of tb_half_adder is

    component half_adder
        Port ( 
            A     : in  STD_LOGIC;
            B     : in  STD_LOGIC;
            Sum   : out STD_LOGIC;
            Carry : out STD_LOGIC
        );
    end component;

    signal A_tb     : STD_LOGIC := '0';
    signal B_tb     : STD_LOGIC := '0';
    signal Sum_tb   : STD_LOGIC;
    signal Carry_tb : STD_LOGIC;

begin

    uut: half_adder Port Map (
        A     => A_tb,
        B     => B_tb,
        Sum   => Sum_tb,
        Carry => Carry_tb
    );

    stim_proc: process
    begin
        A_tb <= '0'; B_tb <= '0'; wait for 10 ns;
        A_tb <= '0'; B_tb <= '1'; wait for 10 ns;
        A_tb <= '1'; B_tb <= '0'; wait for 10 ns;
        A_tb <= '1'; B_tb <= '1'; wait for 10 ns;
        wait;
    end process;

end Behavioral;