library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_SquareROM_3bit is
end tb_SquareROM_3bit;

architecture Behavioral of tb_SquareROM_3bit is

    component SquareROM_3bit
        Port (
            X : in  STD_LOGIC_VECTOR(2 downto 0);
            Y : out STD_LOGIC_VECTOR(5 downto 0)
        );
    end component;

    signal X : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Y : STD_LOGIC_VECTOR(5 downto 0);

begin

    UUT: SquareROM_3bit
        port map (
            X => X,
            Y => Y
        );

    stim_proc: process
    begin
       
        X <= "000"; wait for 20 ns;
        X <= "001"; wait for 20 ns; 
        X <= "010"; wait for 20 ns; 
        X <= "011"; wait for 20 ns; 
        X <= "100"; wait for 20 ns; 
        X <= "101"; wait for 20 ns; 
        X <= "110"; wait for 20 ns; 
        X <= "111"; wait for 20 ns; 

        wait;
    end process;

end Behavioral;