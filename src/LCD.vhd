library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity lcd is
    Port (
        clk : in  STD_LOGIC;  
        reset : in  STD_LOGIC;
        tilt : in  STD_LOGIC;
        lcd_rs : out STD_LOGIC;
        lcd_en : out STD_LOGIC;
        lcd_data : out STD_LOGIC_VECTOR(3 downto 0)
    );
end lcd;

architecture Behavioral of lcd is


    type state_type is (
        POWER_UP, 
        INIT1, INIT2, INIT3, 
        FUNC_SET, 
        DISP_ON_H,  DISP_ON_L,
        CLEAR_H,    CLEAR_L,
        ENTRY_H,    ENTRY_L,
        WRITE_H,    WRITE_L,
        IDLE
    );

    signal state : state_type := POWER_UP;
    

    signal timer    : unsigned(17 downto 0) := (others => '0');
    signal lcd_tick : std_logic := '0';
    
begin


    process(clk)
    begin
        if rising_edge(clk) then
            timer <= timer + 1;
            if timer = 0 then
                lcd_tick <= '1';
            else
                lcd_tick <= '0';
            end if;
        end if;
    end process;


    process(clk, reset)
    begin
        if reset = '1' then
            state <= POWER_UP;
            lcd_en <= '0';
            lcd_rs <= '0';
        elsif rising_edge(clk) then
            
            if lcd_tick = '1' then
                case state is
                    
                    when POWER_UP =>
                        state <= INIT1;


                    when INIT1 =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0011"; 
                        lcd_en <= '1';
                        state <= INIT2;
                    
                    when INIT2 =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0011"; 
                        lcd_en <= '1';
                        state <= INIT3;

                    when INIT3 =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0011"; 
                        lcd_en <= '1';
                        state <= FUNC_SET;


                    when FUNC_SET =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0010"; 
                        lcd_en <= '1';
                        state <= DISP_ON_H;


                    when DISP_ON_H =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0000"; 
                        lcd_en <= '1';
                        state <= DISP_ON_L;
                        
                    when DISP_ON_L =>
                        lcd_rs <= '0'; 
                        lcd_data <= "1100"; 
                        lcd_en <= '1';
                        state <= CLEAR_H;

 
                    when CLEAR_H =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0000"; 
                        lcd_en <= '1';
                        state <= CLEAR_L;
                        
                    when CLEAR_L =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0001"; 
                        lcd_en <= '1';
                        state <= ENTRY_H;


                    when ENTRY_H =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0000"; 
                        lcd_en <= '1';
                        state <= ENTRY_L;
                        
                    when ENTRY_L =>
                        lcd_rs <= '0'; 
                        lcd_data <= "0110"; 
                        lcd_en <= '1';
                        state <= WRITE_H;


                    when WRITE_H =>
                        lcd_rs <= '1'; 
                        lcd_data <= "0100"; 
                        lcd_en <= '1';
                        state <= WRITE_L;
                        
                    when WRITE_L =>
                        lcd_rs <= '1';
                        if tilt = '1' then
                            lcd_data <= "0101";
                        else
                            lcd_data <= "0100"; 
                        end if;
                        lcd_en <= '1';
                        state <= IDLE;

                    when IDLE =>
                        lcd_en <= '0';
                        state <= WRITE_H;

                    when others => state <= IDLE;
                end case;
            else
                lcd_en <= '0';
            end if;
        end if;
    end process;

end Behavioral;
