library ieee;
use ieee.std_logic_1164.all;

entity open_pad is
  port (enable : in std_logic;
        value  : in std_logic_vector (1 downto 0);
        sense  : out std_logic_vector (1 downto 0);
        pad    : inout std_logic_vector (1 downto 0));
end;

architecture behav of open_pad is
begin
  pad <= value when enable = '1' else "ZZ";
  sense <= not pad;
end;

library ieee;
use ieee.std_logic_1164.all;

entity open_top is
  port (enable : in std_logic;
        value  : in std_logic_vector (1 downto 0);
        first  : out std_logic_vector (1 downto 0);
        second : out std_logic_vector (1 downto 0));
end;

architecture behav of open_top is
begin
  --  The port is not connected, but the entity reads back what it drives.
  one : entity work.open_pad
    port map (enable => '1', value => value, sense => first, pad => open);

  --  Each instance has its own wire.
  two : entity work.open_pad
    port map (enable => enable, value => value, sense => second,
              pad => open);
end;
