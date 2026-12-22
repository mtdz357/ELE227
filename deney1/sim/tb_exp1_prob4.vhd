library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_exp1_prob4 is
-- Test bench entity'si boş olur.
end tb_exp1_prob4;

architecture Behavioral of tb_exp1_prob4 is
    component exp1_prob4
        Port ( x : in  STD_LOGIC;
               y : in  STD_LOGIC;
               z : in  STD_LOGIC;
               A : out STD_LOGIC;
               B : out STD_LOGIC;
               C : out STD_LOGIC);
    end component;

    signal x_tb, y_tb, z_tb : STD_LOGIC := '0';
    signal A_tb, B_tb, C_tb : STD_LOGIC;

begin
    uut: exp1_prob4 port map (
        x => x_tb,
        y => y_tb,
        z => z_tb,
        A => A_tb,
        B => B_tb,
        C => C_tb
    );

    stim_proc: process
    begin
        
        x_tb <= '0'; y_tb <= '0'; z_tb <= '0';
        wait for 10 ns;

        
        x_tb <= '0'; y_tb <= '1'; z_tb <= '1';
        wait for 10 ns;

        
        x_tb <= '1'; y_tb <= '0'; z_tb <= '0';
        wait for 10 ns;

        
        x_tb <= '1'; y_tb <= '1'; z_tb <= '1';
        wait for 10 ns;

        wait;
    end process;
end Behavioral;