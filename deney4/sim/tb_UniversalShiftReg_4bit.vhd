library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_UniversalShiftReg_4bit is
end tb_UniversalShiftReg_4bit;

architecture Behavioral of tb_UniversalShiftReg_4bit is

    component UniversalShiftReg_4bit
        Port (
            Clock : in  STD_LOGIC;
            Reset : in  STD_LOGIC;
            S     : in  STD_LOGIC_VECTOR(1 downto 0);
            SIR   : in  STD_LOGIC;
            SIL   : in  STD_LOGIC;
            I     : in  STD_LOGIC_VECTOR(3 downto 0);
            Q     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal Clock : STD_LOGIC := '0';
    signal Reset : STD_LOGIC := '0';
    signal S     : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal SIR   : STD_LOGIC := '0';
    signal SIL   : STD_LOGIC := '0';
    signal I     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal Q     : STD_LOGIC_VECTOR(3 downto 0);

    constant CLK_PERIOD : time := 10 ns;

begin

    
    UUT: UniversalShiftReg_4bit
        port map (
            Clock => Clock,
            Reset => Reset,
            S     => S,
            SIR   => SIR,
            SIL   => SIL,
            I     => I,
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
        S     <= "00";
        wait for CLK_PERIOD;
        Reset <= '0';
        S     <= "11";
        I     <= "1010";
        wait for CLK_PERIOD;
        S <= "00";
        I <= "1111";
        wait for CLK_PERIOD;

        S   <= "01";
        SIR <= '1';
        wait for 2 * CLK_PERIOD;
 
        SIR <= '0';
        wait for CLK_PERIOD;
 
        S   <= "10";
        SIL <= '0';
        wait for 2 * CLK_PERIOD;
   
        SIL <= '1';
        wait for CLK_PERIOD;
  
        S <= "00";
        wait for CLK_PERIOD;
   
        Reset <= '1';
        wait for 2 * CLK_PERIOD;

        wait;
    end process;

end Behavioral;