library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_adder_subtractor_3bit is
end tb_adder_subtractor_3bit;

architecture Behavioral of tb_adder_subtractor_3bit is

    component adder_subtractor_3bit
        Port ( A0, A1, A2 : in  STD_LOGIC;
               B0, B1, B2 : in  STD_LOGIC;
               Sel        : in  STD_LOGIC;
               S0, S1, S2 : out STD_LOGIC;
               Cout       : out STD_LOGIC);
    end component;

    signal A0, A1, A2, B0, B1, B2, Sel : STD_LOGIC := '0';
    signal S0, S1, S2, Cout            : STD_LOGIC;

begin

    -- Sırasıyla (A0, A1, A2, B0, B1, B2, Sel, S0, S1, S2, Cout) kısa Port Map:
    uut: adder_subtractor_3bit port map (A0, A1, A2, B0, B1, B2, Sel, S0, S1, S2, Cout);

    stim_proc: process
    begin
        -- 1. Durum (Toplama): 2 + 3 = 5  (A=010, B=011, Sel=0 -> S=101, Cout=0)
        Sel <= '0'; A2<='0'; A1<='1'; A0<='0';  B2<='0'; B1<='1'; B0<='1';
        wait for 10 ns;

        -- 2. Durum (Toplama - Taşmalı): 5 + 4 = 9 (A=101, B=100, Sel=0 -> S=001, Cout=1)
        Sel <= '0'; A2<='1'; A1<='0'; A0<='1';  B2<='1'; B1<='0'; B0<='0';
        wait for 10 ns;

        -- 3. Durum (Çıkarma): 6 - 2 = 4 (A=110, B=010, Sel=1 -> S=100, Cout=1)
        Sel <= '1'; A2<='1'; A1<='1'; A0<='0';  B2<='0'; B1<='1'; B0<='0';
        wait for 10 ns;

        -- 4. Durum (Çıkarma - Sıfır): 5 - 5 = 0 (A=101, B=101, Sel=1 -> S=000, Cout=1)
        Sel <= '1'; A2<='1'; A1<='0'; A0<='1';  B2<='1'; B1<='0'; B0<='1';
        wait for 10 ns;

        -- 5. Durum (Çıkarma - Negatif): 3 - 5 = -2 (A=011, B=101, Sel=1 -> S=110, Cout=0)
        Sel <= '1'; A2<='0'; A1<='1'; A0<='1';  B2<='1'; B1<='0'; B0<='1';
        wait for 10 ns;

        wait;
    end process;

end Behavioral;