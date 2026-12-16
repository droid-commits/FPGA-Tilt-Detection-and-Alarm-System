library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity counter_3s is
    Port (
        CLK : in std_logic;
        reset : in std_logic;
        en : in std_logic;
        tilt : in std_logic;
        done : out std_logic
    );
end counter_3s;

architecture Behavioral of counter_3s is

    signal c   : unsigned(1 downto 0) := (others => '0');
    signal done_r  : std_logic := '0';

begin

done <= done_r;

process(CLK, reset)
begin
    if reset = '1' then
        c <= (others => '0');
        done_r <= '0';

    elsif rising_edge(CLK) then

        done_r <= '0';

        if tilt = '0' then
            c <= (others => '0');

        elsif en = '1' then

            if c = 2 then
                done_r <= '1';
                c <= (others => '0');
            else
                c <= c + 1;
            end if;

        end if;

    end if;
end process;

end Behavioral;
