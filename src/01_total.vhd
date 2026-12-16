library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_system is
    Port (
        CLK : in  std_logic;
        reset : in  std_logic;
        tilt : in  std_logic;

        led: out std_logic;
        buz : out std_logic;

        an : out std_logic_vector(3 downto 0);
        ledss : out std_logic_vector(6 downto 0);
        
        lcd_en : out std_logic;
        lcd_rs: out std_logic;
        lcd_data: out std_logic_vector (3 downto 0);
        
        servo : out std_logic
    );
end top_system;

architecture Behavioral of top_system is

    signal tick_1hz : std_logic;
    signal done_sig: std_logic;
    signal tilt_f : std_logic;

begin
tilt_f <= not tilt;
U1: entity work.clock_divider
port map (
    CLK => CLK,
    reset => reset,
    tick => tick_1hz
);

U2: entity work.counter_3s
port map (
    CLK => CLK,
    reset => reset,
    en => tick_1hz,
    tilt => tilt_f,
    done => done_sig
);

U3: entity work.FSM
port map (
    CLK => CLK,
    reset => reset,
    tilt => tilt_f,
    pulse2 => done_sig,
    led => led,
    buz => buz
);

U4: entity work.seven_segment_driver
port map (
    CLK => CLK,
    reset => reset,
    pulse => done_sig,
    an => an,
    ledss => ledss
);

U5 : entity work.lcd
    port map (
        clk => CLK,       
        reset => reset,
        tilt => tilt_f,  
        lcd_rs => lcd_rs,    
        lcd_en => lcd_en ,    
        lcd_data => lcd_data  
    );


U6 : entity work.servo
    port map (
        clk => CLK,       
        reset => reset,
        tilt => tilt_f,  
        servo => servo,
        pulse3 => done_sig
         );
    

end Behavioral;     
