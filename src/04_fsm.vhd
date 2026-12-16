library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FSM is
    Port (
        CLK: in std_logic;
        reset: in std_logic;
        tilt : in std_logic;
        pulse2 : in std_logic;
        led : out std_logic;
        buz : out std_logic
    );
end FSM;

architecture Behavioral of FSM is

    type state_type is (NORMAL, CHECKING, ALERT);
    signal state : state_type := NORMAL;

    signal pulse2_latched : std_logic := '0';

begin

process(CLK, reset)
begin
    if reset = '1' then
        pulse2_latched <= '0';
    elsif rising_edge(CLK) then
        if pulse2 = '1' then
            pulse2_latched <= '1';
        elsif state = NORMAL then
            pulse2_latched <= '0';
        end if;
    end if;
end process;


process(CLK, reset)
begin
    if reset = '1' then
        state <= NORMAL;

    elsif rising_edge(CLK) then
        case state is

            when NORMAL =>
                led <= '0';
                buz <= '0';
                if tilt = '1' then
                    state <= CHECKING;
                end if;

            when CHECKING =>
                led <= '0';
                buz <= '0';

                if tilt = '0' then
                    state <= NORMAL;

                elsif pulse2_latched = '1' then
                    state <= ALERT;
                end if;

            when ALERT =>
                led <= '1';
                buz <= '1';

                if tilt = '0' then
                    state <= NORMAL;
                end if;

        end case;
    end if;
end process;

end Behavioral;
