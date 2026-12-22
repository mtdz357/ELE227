library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RAM_4x4 is
    Port (
        MemEnable  : in  STD_LOGIC;                    
        Read_Write : in  STD_LOGIC;                    
        Addr       : in  STD_LOGIC_VECTOR(1 downto 0);
        DataIn     : in  STD_LOGIC_VECTOR(3 downto 0);
        DataOut    : out STD_LOGIC_VECTOR(3 downto 0)  
    );
end RAM_4x4;

architecture Structural of RAM_4x4 is

    component Decoder_2to4
        Port (
            En : in  STD_LOGIC;
            A  : in  STD_LOGIC_VECTOR(1 downto 0);
            Y  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component BinaryCell
        Port (
            Input      : in  STD_LOGIC;
            Select_in  : in  STD_LOGIC;
            Read_Write : in  STD_LOGIC;
            Output     : out STD_LOGIC
        );
    end component;

    signal WordSel : STD_LOGIC_VECTOR(3 downto 0);

    
    type row_array is array (0 to 3) of STD_LOGIC_VECTOR(3 downto 0);
    signal cell_out : row_array;

begin

    DEC: Decoder_2to4
        port map (
            En => MemEnable,
            A  => Addr,
            Y  => WordSel
        );

    GEN_WORDS: for w in 0 to 3 generate
        GEN_BITS: for b in 0 to 3 generate
            BC: BinaryCell
                port map (
                    Input      => DataIn(b),
                    Select_in  => WordSel(w),
                    Read_Write => Read_Write,
                    Output     => cell_out(w)(b)
                );
        end generate;
    end generate;


    GEN_OUT: for b in 0 to 3 generate
        DataOut(b) <= cell_out(0)(b) or cell_out(1)(b) or cell_out(2)(b) or cell_out(3)(b);
    end generate;

end Structural;