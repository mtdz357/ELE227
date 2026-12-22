library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_to_7seg is
    Port ( 
        D   : in  STD_LOGIC;                     
        C   : in  STD_LOGIC;
        B   : in  STD_LOGIC;
        A   : in  STD_LOGIC;                     
        seg : out STD_LOGIC_VECTOR (6 downto 0)  
    );
end bcd_to_7seg;

architecture Behavioral of bcd_to_7seg is
begin
    seg(6) <= ((not D) and (not C) and (not B) and (not A)) or
              ((not D) and (not C) and B) or
              ((not D) and C and A) or
              (D and (not C) and (not B));
              
    seg(5) <= ((not D) and (not C)) or
              ((not D) and (not B) and (not A)) or
              ((not D) and B and A) or
              (D and (not C) and (not B));

    seg(4) <= ((not D) and (not C) and (not B)) or
              ((not D) and (not C) and A) or
              ((not D) and C) or
              (D and (not C) and (not B));

    seg(3) <= ((not D) and (not C) and (not B) and (not A)) or
              ((not D) and (not C) and B) or
              ((not D) and C and (not B) and A) or
              ((not D) and C and B and (not A)) or
              (D and (not C) and (not B));

    seg(2) <= ((not D) and (not C) and (not B) and (not A)) or
              ((not D) and B and (not A)) or
              (D and (not C) and (not B) and (not A));

    seg(1) <= ((not D) and (not C) and (not B) and (not A)) or
              ((not D) and C and (not B)) or
              ((not D) and C and (not A)) or
              (D and (not C) and (not B));

    seg(0) <= ((not D) and (not C) and B) or
              ((not D) and C and (not B)) or
              ((not D) and C and (not A)) or
              (D and (not C) and (not B));

end Behavioral;