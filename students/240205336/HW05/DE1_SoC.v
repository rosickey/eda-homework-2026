library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity DE1_SoC is
port (
    CLOCK_50 : in std_logic;
    SW       : in std_logic_vector(9 downto 0);
    KEY_N    : in std_logic_vector(3 downto 0);
    LEDR     : out std_logic_vector(9 downto 0);
    HEX0_N   : out std_logic_vector(6 downto 0);
    HEX1_N   : out std_logic_vector(6 downto 0);
    HEX2_N   : out std_logic_vector(6 downto 0);
    HEX3_N   : out std_logic_vector(6 downto 0);
    HEX4_N   : out std_logic_vector(6 downto 0);
    HEX5_N   : out std_logic_vector(6 downto 0)
);
end entity;

architecture rtl of DE1_SoC is
    component clk_gen
        port (
            sys_clk  : in  std_logic;
            sys_rst_n: in  std_logic;
            slow_clk : out std_logic
        );
    end component;

    component cd4511
        port (
            bcd_in  : in  std_logic_vector(3 downto 0);
            seg_out : out std_logic_vector(6 downto 0)
        );
    end component;

    signal slow_clk : std_logic;
    signal count    : unsigned(3 downto 0) := (others => '0');

begin
    u_clk_gen : clk_gen
        port map (
            sys_clk   => CLOCK_50,
            sys_rst_n => KEY_N(0),
            slow_clk  => slow_clk
        );

    u_cd4511 : cd4511
        port map (
            bcd_in  => std_logic_vector(count),
            seg_out => HEX0_N
        );

    process(slow_clk, KEY_N(0))
    begin
        if KEY_N(0) = '0' then
            count <= (others => '0');
        elsif rising_edge(slow_clk) then
            if count = 9 then
                count <= (others => '0');
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    LEDR(3 downto 0) <= std_logic_vector(count);
    LEDR(9 downto 4) <= SW(9 downto 4);

    HEX1_N <= (others => '1');
    HEX2_N <= (others => '1');
    HEX3_N <= (others => '1');
    HEX4_N <= (others => '1');
    HEX5_N <= (others => '1');

end architecture;