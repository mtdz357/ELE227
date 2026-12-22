library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Divider_Top is
end tb_Divider_Top;

architecture Behavioral of tb_Divider_Top is

    component Divider_Top
        Port (
            Clock  : in  STD_LOGIC;
            Init   : in  STD_LOGIC;
            Enable : in  STD_LOGIC;
            A      : in  STD_LOGIC_VECTOR(2 downto 0);
            B      : in  STD_LOGIC_VECTOR(2 downto 0);
            Q      : out STD_LOGIC_VECTOR(2 downto 0);
            R      : out STD_LOGIC_VECTOR(2 downto 0)
        );
    end component;

    signal Clock  : STD_LOGIC := '0';
    signal Init   : STD_LOGIC := '0';
    signal Enable : STD_LOGIC := '0';
    signal A      : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal B      : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Q      : STD_LOGIC_VECTOR(2 downto 0);
    signal R      : STD_LOGIC_VECTOR(2 downto 0);

    constant CLK_PERIOD : time := 10 ns;

begin

    UUT: Divider_Top
        port map (
            Clock  => Clock,
            Init   => Init,
            Enable => Enable,
            A      => A,
            B      => B,
            Q      => Q,
            R      => R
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
        
        A <= "111"; B <= "010";
        Init <= '1'; Enable <= '0';
        wait for CLK_PERIOD;
        Init <= '0'; Enable <= '1';
        wait for 5 * CLK_PERIOD;

        
        A <= "110"; B <= "011";
        Init <= '1'; Enable <= '0';
        wait for CLK_PERIOD;
        Init <= '0'; Enable <= '1';
        wait for 4 * CLK_PERIOD;

        
        A <= "101"; B <= "111";
        Init <= '1'; Enable <= '0';
        wait for CLK_PERIOD;
        Init <= '0'; Enable <= '1';
        wait for 3 * CLK_PERIOD;

       
        A <= "111"; B <= "001";
        Init <= '1'; Enable <= '0';
        wait for CLK_PERIOD;
        Init <= '0'; Enable <= '1';
        wait for 9 * CLK_PERIOD;

        wait;
    end process;

end Behavioral;