library ieee;
use ieee.std_logic_1164.all;
entity DE1_SoC is
port(CLOCK_50:in std_logic;SW:in std_logic_vector(9 downto 0);LEDR:out std_logic_vector(7 downto 0));
end entity;
architecture rtl of DE1_SoC is
component cd4017 port(clk,reset,inhibit:in std_logic;carry_out:out std_logic;q:out std_logic_vector(9 downto 0));end component;
signal q_sig:std_logic_vector(9 downto 0);signal co_sig:std_logic;
begin
u1:cd4017 port map(clk=>CLOCK_50,reset=>SW(0),inhibit=>SW(1),carry_out=>co_sig,q=>q_sig);
LEDR<=q_sig(7 downto 0);
end architecture;
