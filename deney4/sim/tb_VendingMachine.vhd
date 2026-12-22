library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_VendingMachine is
end tb_VendingMachine;

architecture Behavioral of tb_VendingMachine is

    component VendingMachine
        Port (
            Clock : in  STD_LOGIC;
            Reset : in  STD_LOGIC;
            C     : in  STD_LOGIC;
            W     : in  STD_LOGIC;
            B     : in  STD_LOGIC;
            WD    : out STD_LOGIC;
            BD    : out STD_LOGIC;
            CD    : out STD_LOGIC
        );
    end component;

    signal Clock : STD_LOGIC := '0';
    signal Reset : STD_LOGIC := '0';
    signal C     : STD_LOGIC := '0';
    signal W     : STD_LOGIC := '0';
    signal B     : STD_LOGIC := '0';
    signal WD    : STD_LOGIC;
    signal BD    : STD_LOGIC;
    signal CD    : STD_LOGIC;

    constant CLK_PERIOD : time := 10 ns;

begin

    UUT: VendingMachine
        port map (
            Clock => Clock,
            Reset => Reset,
            C     => C,
            W     => W,
            B     => B,
            WD    => WD,
            BD    => BD,
            CD    => CD
        );

    -- Clock generation (rising edges at 5, 15, 25, ... ns)
    clk_proc: process
    begin
        Clock <= '0';
        wait for CLK_PERIOD / 2;
        Clock <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    stim_proc: process
    begin
     
        Reset <= '1'; C <= '0'; W <= '0'; B <= '0';
        wait for CLK_PERIOD;
        Reset <= '0';

 
        C <= '1'; wait for CLK_PERIOD;
        C <= '0'; W <= '1'; wait for CLK_PERIOD;
        W <= '0';

      
        C <= '1'; wait for 2 * CLK_PERIOD;
        C <= '0'; W <= '1'; wait for CLK_PERIOD;
        W <= '0';

        
        C <= '1'; wait for 4 * CLK_PERIOD;
        C <= '0'; B <= '1'; wait for CLK_PERIOD;
        B <= '0';

      
        wait for 2 * CLK_PERIOD;

        wait;
    end process;

end Behavioral;