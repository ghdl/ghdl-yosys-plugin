library ieee;
use ieee.std_logic_1164.all;

entity pad_cell is
  port (io : inout std_logic;
        q  : out std_logic);
end entity;

architecture rtl of pad_cell is
begin
  q <= io;
end architecture;

library ieee;
use ieee.std_logic_1164.all;

entity inout_only is
  port (q : out std_logic);
end entity;

architecture rtl of inout_only is
  component pad_cell is
    port (io : inout std_logic;
          q  : out std_logic);
  end component;

  --  Nothing but the inout port of the cell drives this signal.
  signal pad : std_logic;
begin
  c : pad_cell port map (io => pad, q => q);
end architecture;
