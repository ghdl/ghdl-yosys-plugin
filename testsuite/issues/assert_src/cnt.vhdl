library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cnt is
  port (clk, en : in std_logic;
        q : out unsigned(3 downto 0));
end cnt;

architecture rtl of cnt is
  signal c : unsigned(3 downto 0) := (others => '0');
begin
  process (clk)
  begin
    if rising_edge(clk) then
      if en = '1' then
        c <= c + 1;
      end if;
      a_seq : assert c /= 15;
    end if;
  end process;
  q <= c;
end rtl;
