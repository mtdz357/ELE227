library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_full_adder is
end tb_full_adder;

architecture Behavioral of tb_full_adder is

    component full_adder
        Port ( 
            A    : in  STD_LOGIC;
            B    : in  STD_LOGIC;
            Cin  : in  STD_LOGIC;
            Sum  : out STD_LOGIC;
            Cout : out STD_LOGIC
        );
    end component;

    
    signal A_tb    : STD_LOGIC := '0';
    signal B_tb    : STD_LOGIC := '0';
    signal Cin_tb  : STD_LOGIC := '0';

    
    signal Sum_tb  : STD_LOGIC;
    signal Cout_tb : STD_LOGIC;

begin

    uut: full_adder Port Map (
        A    => A_tb,
        B    => B_tb,
        Cin  => Cin_tb,
        Sum  => Sum_tb,
        Cout => Cout_tb
    );

    
    stim_proc: process
    begin
        A_tb <= '0'; B_tb <= '0'; Cin_tb <= '0'; wait for 10 ns; 
        A_tb <= '0'; B_tb <= '0'; Cin_tb <= '1'; wait for 10 ns; 
        A_tb <= '0'; B_tb <= '1'; Cin_tb <= '0'; wait for 10 ns; 
        A_tb <= '0'; B_tb <= '1'; Cin_tb <= '1'; wait for 10 ns; 
        A_tb <= '1'; B_tb <= '0'; Cin_tb <= '0'; wait for 10 ns; 
        A_tb <= '1'; B_tb <= '0'; Cin_tb <= '1'; wait for 10 ns; 
        A_tb <= '1'; B_tb <= '1'; Cin_tb <= '0'; wait for 10 ns; 
        A_tb <= '1'; B_tb <= '1'; Cin_tb <= '1'; wait for 10 ns; 
        
        wait;
    end process;

end Behavioral;