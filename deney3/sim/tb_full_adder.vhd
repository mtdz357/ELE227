library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench for Full Adder with 3-to-8 Decoder
entity tb_full_adder is
end tb_full_adder;

architecture Behavioral of tb_full_adder is

    -- Component declaration for Unit Under Test (UUT)
    component full_adder_dec
        Port ( 
            X    : in  STD_LOGIC;
            Y    : in  STD_LOGIC;
            Cin  : in  STD_LOGIC;
            Sum  : out STD_LOGIC;
            Cout : out STD_LOGIC
        );
    end component;

    -- Input signals initialized to '0'
    signal X    : STD_LOGIC := '0';
    signal Y    : STD_LOGIC := '0';
    signal Cin  : STD_LOGIC := '0';

    -- Output signals
    signal Sum  : STD_LOGIC;
    signal Cout : STD_LOGIC;

begin
  
    UUT: full_adder_dec port map (
        X    => X,
        Y    => Y,
        Cin  => Cin,
        Sum  => Sum,
        Cout => Cout
    );   
    stim_proc: process
    begin
        X <= '0'; Y <= '0'; Cin <= '0'; wait for 20 ns; -- 0+0+0 = 0, Cout=0
        X <= '0'; Y <= '0'; Cin <= '1'; wait for 20 ns; -- 0+0+1 = 1, Cout=0
        X <= '0'; Y <= '1'; Cin <= '0'; wait for 20 ns; -- 0+1+0 = 1, Cout=0
        X <= '0'; Y <= '1'; Cin <= '1'; wait for 20 ns; -- 0+1+1 = 0, Cout=1
        X <= '1'; Y <= '0'; Cin <= '0'; wait for 20 ns; -- 1+0+0 = 1, Cout=0
        X <= '1'; Y <= '0'; Cin <= '1'; wait for 20 ns; -- 1+0+1 = 0, Cout=1
        X <= '1'; Y <= '1'; Cin <= '0'; wait for 20 ns; -- 1+1+0 = 0, Cout=1
        X <= '1'; Y <= '1'; Cin <= '1'; wait for 20 ns; -- 1+1+1 = 1, Cout=1
        wait; 
    end process;

end Behavioral;