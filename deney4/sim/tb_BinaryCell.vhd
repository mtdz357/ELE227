library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_BinaryCell is
end tb_BinaryCell;

architecture Behavioral of tb_BinaryCell is

    component BinaryCell
        Port (
            Input      : in  STD_LOGIC;
            Select_in  : in  STD_LOGIC;
            Read_Write : in  STD_LOGIC;
            Output     : out STD_LOGIC
        );
    end component;

    signal Input      : STD_LOGIC := '0';
    signal Select_in  : STD_LOGIC := '0';
    signal Read_Write : STD_LOGIC := '0';
    signal Output     : STD_LOGIC;

begin

    UUT: BinaryCell
        port map (
            Input      => Input,
            Select_in  => Select_in,
            Read_Write => Read_Write,
            Output     => Output
        );

    stim_proc: process
    begin
        Input <= '0'; Select_in <= '1'; Read_Write <= '0';
        wait for 20 ns;

        Input <= '1'; Select_in <= '0'; Read_Write <= '0';
        wait for 20 ns;

        Input <= '1'; Select_in <= '1'; Read_Write <= '1';
        wait for 20 ns;

        Input <= '1'; Select_in <= '1'; Read_Write <= '0';
        wait for 20 ns;

        Input <= '1'; Select_in <= '1'; Read_Write <= '1';
        wait for 20 ns;

        Input <= '0'; Select_in <= '0'; Read_Write <= '0';
        wait for 20 ns;

        Input <= '1'; Select_in <= '1'; Read_Write <= '1';
        wait for 20 ns;

        wait;
    end process;

end Behavioral;