library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity seven_segment_driver is
    Port (
        CLK : in std_logic;
        reset : in std_logic;
        pulse : in std_logic;

        an : out std_logic_vector(3 downto 0);
        ledss : out std_logic_vector(6 downto 0)
    );
end seven_segment_driver;

architecture Behavioral of seven_segment_driver is

signal d0, d1, d2, d3 : unsigned(3 downto 0) := (others => '0');

signal refresh : unsigned(16 downto 0) := (others => '0');
signal sel     : std_logic_vector(1 downto 0);
signal digit   : unsigned(3 downto 0);

begin

process(CLK, reset)
begin
    if reset = '1' then
        d0 <= (others => '0');
        d1 <= (others => '0');
        d2 <= (others => '0');
        d3 <= (others => '0');

    elsif rising_edge(CLK) then

        if pulse = '1' then

            if d0 = 9 then
                d0 <= (others => '0');

                if d1 = 9 then
                    d1 <= (others => '0');

                    if d2 = 9 then
                        d2 <= (others => '0');

                        if d3 = 9 then
                            d3 <= (others => '0');
                        else
                            d3 <= d3 + 1;
                        end if;

                    else
                        d2 <= d2 + 1;
                    end if;

                else
                    d1 <= d1 + 1;
                end if;

            else
                d0 <= d0 + 1;
            end if;

        end if;

    end if;
end process;

process(CLK)
begin
    if rising_edge(CLK) then
        refresh <= refresh + 1;
    end if;
end process;

sel <= std_logic_vector(refresh(16 downto 15));

process(sel, d0, d1, d2, d3)
begin
    case sel is
        when "00" => an <= "1110"; digit <= d0;
        when "01" => an <= "1101"; digit <= d1;
        when "10" => an <= "1011"; digit <= d2;
        when others => an <= "0111"; digit <= d3;
    end case;
end process;

process(digit)
begin
    case digit is
        when "0000" => ledss <= "1000000";
        when "0001" => ledss <= "1111001";
        when "0010" => ledss <= "0100100";
        when "0011" => ledss <= "0110000";
        when "0100" => ledss <= "0011001";
        when "0101" => ledss <= "0010010";
        when "0110" => ledss <= "0000010";
        when "0111" => ledss <= "1111000";
        when "1000" => ledss <= "0000000";
        when "1001" => ledss <= "0010000";
        when others => ledss <= "1111111";
    end case;
end process;

end Behavioral;
