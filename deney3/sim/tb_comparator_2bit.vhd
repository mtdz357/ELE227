library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Testbench for 2-Bit Magnitude Comparator
entity tb_comparator_2bit is
end tb_comparator_2bit;

architecture Behavioral of tb_comparator_2bit is

    -- Component declaration for Unit Under Test (UUT)
    component comparator_2bit
        Port ( 
            A : in  STD_LOGIC_VECTOR (1 downto 0);
            B : in  STD_LOGIC_VECTOR (1 downto 0);
            G : out STD_LOGIC;
            E : out STD_LOGIC;
            L : out STD_LOGIC
        );
    end component;

    signal A : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal B : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal G : STD_LOGIC;
    signal E : STD_LOGIC;
    signal L : STD_LOGIC;

begin

    UUT: comparator_2bit port map (
        A => A,
        B => B,
        G => G,
        E => E,
        L => L
    );
    stim_proc: process
    begin
        for i in 0 to 3 loop
            for j in 0 to 3 loop
                A <= std_logic_vector(to_unsigned(i, 2));
                B <= std_logic_vector(to_unsigned(j, 2));
                wait for 20 ns;
            end loop;
        end loop;
        wait; 
    end process;

end Behavioral;