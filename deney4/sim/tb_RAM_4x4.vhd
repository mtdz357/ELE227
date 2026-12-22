library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_RAM_4x4 is
end tb_RAM_4x4;

architecture Behavioral of tb_RAM_4x4 is

    component RAM_4x4
        Port (
            MemEnable  : in  STD_LOGIC;
            Read_Write : in  STD_LOGIC;
            Addr       : in  STD_LOGIC_VECTOR(1 downto 0);
            DataIn     : in  STD_LOGIC_VECTOR(3 downto 0);
            DataOut    : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal MemEnable  : STD_LOGIC := '0';
    signal Read_Write : STD_LOGIC := '0';
    signal Addr       : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal DataIn     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal DataOut    : STD_LOGIC_VECTOR(3 downto 0);

begin

    UUT: RAM_4x4
        port map (
            MemEnable  => MemEnable,
            Read_Write => Read_Write,
            Addr       => Addr,
            DataIn     => DataIn,
            DataOut    => DataOut
        );

    stim_proc: process
    begin
        -- Enable memory and perform 4 WRITE operations (Read_Write = '0')
        MemEnable  <= '1';
        Read_Write <= '0';

        -- Write '1' (0001) to address 0
        Addr <= "00"; DataIn <= "0001"; wait for 20 ns;
        -- Write '9' (1001) to address 1
        Addr <= "01"; DataIn <= "1001"; wait for 20 ns;
        -- Write '0' (0000) to address 2
        Addr <= "10"; DataIn <= "0000"; wait for 20 ns;
        -- Write '2' (0010) to address 3
        Addr <= "11"; DataIn <= "0010"; wait for 20 ns;

        -- Switch to READ mode (Read_Write = '1')
        Read_Write <= '1';
        DataIn     <= "0000";

        -- Read addresses in order: 3, 2, 0, 1 (repeated 3 times)
        for i in 1 to 3 loop
            Addr <= "11"; wait for 20 ns; -- Expect 2 (0010)
            Addr <= "10"; wait for 20 ns; -- Expect 0 (0000)
            Addr <= "00"; wait for 20 ns; -- Expect 1 (0001)
            Addr <= "01"; wait for 20 ns; -- Expect 9 (1001)
        end loop;

        wait;
    end process;

end Behavioral;