library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clk_gen is
    port (
        sys_clk  : in  std_logic;
        sys_rst_n: in  std_logic;
        slow_clk : out std_logic
    );
end entity;

architecture rtl of clk_gen is
    signal cnt : unsigned(25 downto 0) := (others => '0');
    signal clk_div : std_logic := '0';
begin
    process(sys_clk, sys_rst_n)
    begin
        if sys_rst_n = '0' then
            cnt <= (others => '0');
            clk_div <= '0';
        elsif rising_edge(sys_clk) then
            if cnt = 24999999 then
                cnt <= (others => '0');
                clk_div <= not clk_div;
            else
                cnt <= cnt + 1;
            end if;
        end if;
    end process;
    slow_clk <= clk_div;
end architecture;