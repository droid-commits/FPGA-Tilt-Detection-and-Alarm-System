library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity servo is
    Port (
        CLK : in  STD_LOGIC;   
        reset : in  STD_LOGIC;
        tilt : in  STD_LOGIC;   
        pulse3 : in  STD_LOGIC;   
        servo : out STD_LOGIC    
    );
end servo;

architecture Behavioral of servo is

    constant P : integer := 2000000;

    constant PULSE_0   : integer := 100000;
    constant PULSE_180 : integer := 200000;

    signal co : integer range 0 to P := 0;
    signal pulse_width : integer := PULSE_0;

    signal pulse3_latched : std_logic := '0';

begin


process(clk, reset)
begin
    if reset = '1' then
        pulse3_latched <= '0';
    elsif rising_edge(clk) then
        if pulse3 = '1' then
            pulse3_latched <= '1';
        elsif tilt = '0' then
            pulse3_latched <= '0'; 
        end if;
    end if;
end process;


process(clk, reset)
begin
    if reset = '1' then
        co <= 0;
        servo <= '0';
        pulse_width <= PULSE_0;

    elsif rising_edge(clk) then


        if (tilt = '1' and pulse3_latched = '1') then
            pulse_width <= PULSE_180;
        else
            pulse_width <= PULSE_0;
        end if;

        if co < P then
            co <= co + 1;
        else
            co <= 0;
        end if;

        if co < pulse_width then
            servo <= '1';
        else
            servo <= '0';
        end if;

    end if;
end process;

end Behavioral;
