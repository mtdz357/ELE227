library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_multiplier_2bit is
end tb_multiplier_2bit;

architecture Behavioral of tb_multiplier_2bit is

    component multiplier_2bit
        Port ( A0, A1         : in  STD_LOGIC;
               B0, B1         : in  STD_LOGIC;
               P0, P1, P2, P3 : out STD_LOGIC);
    end component;

    signal A0, A1, B0, B1 : STD_LOGIC := '0';
    signal P0, P1, P2, P3 : STD_LOGIC;

begin

    uut: multiplier_2bit port map (A0, A1, B0, B1, P0, P1, P2, P3);

    stim_proc: process
    begin
        
        A1<='0'; A0<='0';  B1<='1'; B0<='0';
        wait for 10 ns;

        
        A1<='0'; A0<='1';  B1<='1'; B0<='1';
        wait for 10 ns;

        
        A1<='1'; A0<='0';  B1<='1'; B0<='0';
        wait for 10 ns;

        
        A1<='1'; A0<='0';  B1<='1'; B0<='1';
        wait for 10 ns;

        
        A1<='1'; A0<='1';  B1<='1'; B0<='1';
        wait for 10 ns;

        wait;
    end process;

end Behavioral;