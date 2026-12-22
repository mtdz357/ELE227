library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator_2bit is
    Port ( 
        A : in  STD_LOGIC_VECTOR (1 downto 0);
        B : in  STD_LOGIC_VECTOR (1 downto 0); 
        G : out STD_LOGIC;                     
        E : out STD_LOGIC;                     
        L : out STD_LOGIC                      
    );
end comparator_2bit;

architecture Structural of comparator_2bit is

    component decoder_2to4
        Port ( 
            X : in  STD_LOGIC_VECTOR (1 downto 0);
            Y : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;
    signal dec_a : STD_LOGIC_VECTOR (3 downto 0); 
    signal dec_b : STD_LOGIC_VECTOR (3 downto 0); 
    signal g_int : STD_LOGIC;                     
    signal e_int : STD_LOGIC;                     

begin
    DEC_A_UNIT: decoder_2to4 port map (
        X => A,
        Y => dec_a
    );

    DEC_B_UNIT: decoder_2to4 port map (
        X => B,
        Y => dec_b
    );

    e_int <= (dec_a(0) and dec_b(0)) or 
             (dec_a(1) and dec_b(1)) or 
             (dec_a(2) and dec_b(2)) or 
             (dec_a(3) and dec_b(3));

    g_int <= (dec_a(3) and (not dec_b(3))) or 
             (dec_a(2) and (dec_b(0) or dec_b(1))) or 
             (dec_a(1) and dec_b(0));

    E <= e_int;
    G <= g_int;
    L <= g_int nor e_int;

end Structural;