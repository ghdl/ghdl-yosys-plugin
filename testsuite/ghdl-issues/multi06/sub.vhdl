library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity calc is
  generic (
    width : positive;
    inc : natural;
    dec : natural
  );
  port (
    a : in std_logic_vector(width - 1 downto 0);
    y : out std_logic_vector(width - 1 downto 0)
  );
end entity calc;

architecture rtl of calc is
  signal r : unsigned(width - 1 downto 0);
begin
  r <= unsigned(a) + inc - dec;
  y <= std_logic_vector(r);
end architecture rtl;
