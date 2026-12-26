library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity src_attribute is
  port (clk : in std_logic;
        q : out unsigned (3 downto 0));
end src_attribute;

architecture rtl of src_attribute is
  signal r : unsigned (3 downto 0) := (others => '0');

  attribute keep : boolean;
  attribute keep of r : signal is true;

  --  Same name as an attribute of yosys.
  attribute src : string;
  attribute src of r : signal is "my_file.x:12.5";
begin
  process (clk)
  begin
    if rising_edge (clk) then
      r <= r + 1;
    end if;
  end process;

  q <= r;
end rtl;
