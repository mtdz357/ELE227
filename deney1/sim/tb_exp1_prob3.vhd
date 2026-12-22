library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_exp1_prob3 is
end tb_exp1_prob3;

architecture Behavioral of tb_exp1_prob3 is
    component exp1_prob3
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               C : in  STD_LOGIC;
               F : out STD_LOGIC);
    end component;

    signal A_tb, B_tb, C_tb : STD_LOGIC := '0';
    signal F_tb             : STD_LOGIC;

begin
    uut: exp1_prob3 port map (
        A => A_tb,
        B => B_tb,
        C => C_tb,
        F => F_tb
    );

    stim_proc: process
    begin
        
        A_tb <= '0'; B_tb <= '1'; C_tb <= '0';
        wait for 10 ns;

        
        A_tb <= '0'; B_tb <= '0'; C_tb <= '0';
        wait for 10 ns;

        
        A_tb <= '1'; B_tb <= '0'; C_tb <= '0';
        wait for 10 ns;

        wait;
    end process;
end Behavioral;