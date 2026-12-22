library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity BinaryCell is
    Port (
        Input      : in  STD_LOGIC; 
        Select_in  : in  STD_LOGIC; 
        Read_Write : in  STD_LOGIC; 
        Output     : out STD_LOGIC  
    );
end BinaryCell;

architecture Behavioral of BinaryCell is
    signal S, R    : STD_LOGIC;
    signal rw_n    : STD_LOGIC;
    signal in_n    : STD_LOGIC;
    signal Q_latch : STD_LOGIC := '0';
begin

    rw_n <= not Read_Write;
    in_n <= not Input;

    
    S <= Select_in and rw_n and Input;
    R <= Select_in and rw_n and in_n;

   
    process (S, R, Select_in)
    begin
        if Select_in = '1' then
            if (S = '1' and R = '0') then
                Q_latch <= '1';
            elsif (S = '0' and R = '1') then
                Q_latch <= '0';
            end if;
        end if;
    end process;

    
    Output <= Select_in and Read_Write and Q_latch;

end Behavioral;