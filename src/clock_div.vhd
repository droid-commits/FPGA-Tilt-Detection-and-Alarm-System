library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_divider is
    Port (
        CLK : in std_logic;
        reset : in std_logic;
        tick : out std_logic
    );
end clock_divider;

architecture Behavioral of clock_divider is
    signal counter : unsigned(26 downto 0) := (others => '0');
begin

process(CLK, reset)
begin
    if reset = '1' then
        counter <= (others => '0');
        tick <= '0';
    elsif rising_edge(CLK) then
        if counter = 99999999 then
            counter <= (others => '0');
            tick <= '1';
        else
            counter <= counter + 1;
            tick <= '0';
        end if;
    end if;
end process;

end Behavioral;
