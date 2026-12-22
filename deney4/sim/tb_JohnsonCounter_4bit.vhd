library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_JohnsonCounter_4bit is
end tb_JohnsonCounter_4bit;

architecture Behavioral of tb_JohnsonCounter_4bit is

    component JohnsonCounter_4bit
        Port (
            Clock : in  STD_LOGIC;
            Reset : in  STD_LOGIC;
            Q     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal Clock : STD_LOGIC := '0';
    signal Reset : STD_LOGIC := '0';
    signal Q     : STD_LOGIC_VECTOR(3 downto 0);

    constant CLK_PERIOD : time := 10 ns;

begin

    
    UUT: JohnsonCounter_4bit
        port map (
            Clock => Clock,
            Reset => Reset,
            Q     => Q
        );

    
    clk_proc: process
    begin
        Clock <= '0';
        wait for CLK_PERIOD / 2;
        Clock <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    
    stim_proc: process
    begin
        
        Reset <= '1';
        wait for CLK_PERIOD;

       
        Reset <= '0';
        wait for 10 * CLK_PERIOD;

        
        Reset <= '1';
        wait for 2 * CLK_PERIOD;

        wait;
    end process;

end Behavioral;