library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Divider_Top is
    Port (
        Clock  : in  STD_LOGIC;
        Init   : in  STD_LOGIC;                 
        Enable : in  STD_LOGIC;                   
        A      : in  STD_LOGIC_VECTOR(2 downto 0); 
        B      : in  STD_LOGIC_VECTOR(2 downto 0); 
        Q      : out STD_LOGIC_VECTOR(2 downto 0); 
        R      : out STD_LOGIC_VECTOR(2 downto 0)  
    );
end Divider_Top;

architecture Structural of Divider_Top is

    component Subtractor_4bit
        Port (
            A    : in  STD_LOGIC_VECTOR(3 downto 0);
            B    : in  STD_LOGIC_VECTOR(3 downto 0);
            Diff : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component Register_4bit
        Port (
            Clock : in  STD_LOGIC;
            Load  : in  STD_LOGIC;
            D     : in  STD_LOGIC_VECTOR(3 downto 0);
            Q     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component Comparator_4bit
        Port (
            A  : in  STD_LOGIC_VECTOR(3 downto 0);
            B  : in  STD_LOGIC_VECTOR(3 downto 0);
            GE : out STD_LOGIC
        );
    end component;

    component Counter_4bit
        Port (
            Clock  : in  STD_LOGIC;
            Clear  : in  STD_LOGIC;
            Enable : in  STD_LOGIC;
            Q      : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal A_ext    : STD_LOGIC_VECTOR(3 downto 0);
    signal B_ext    : STD_LOGIC_VECTOR(3 downto 0);
    signal R_curr   : STD_LOGIC_VECTOR(3 downto 0); 
    signal R_next   : STD_LOGIC_VECTOR(3 downto 0); 
    signal R_mux    : STD_LOGIC_VECTOR(3 downto 0);
    signal Q_curr   : STD_LOGIC_VECTOR(3 downto 0);
    signal R_ge_B   : STD_LOGIC;
    signal step_en  : STD_LOGIC;
    signal reg_load : STD_LOGIC;

begin

   
    A_ext <= '0' & A;
    B_ext <= '0' & B;

    
    step_en  <= Enable and (not Init) and R_ge_B;
    reg_load <= Init or step_en;

    
    R_mux <= A_ext when Init = '1' else R_next;

 
    U_SUB: Subtractor_4bit
        port map (A => R_curr, B => B_ext, Diff => R_next);

    U_CMP: Comparator_4bit
        port map (A => R_curr, B => B_ext, GE => R_ge_B);

    U_REG: Register_4bit
        port map (Clock => Clock, Load => reg_load, D => R_mux, Q => R_curr);

    U_CNT: Counter_4bit
        port map (Clock => Clock, Clear => Init, Enable => step_en, Q => Q_curr);

   
    Q <= Q_curr(2 downto 0);
    R <= R_curr(2 downto 0);

end Structural;