library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ent is
  port (clk, rst, we : in std_logic;
        sel : in std_logic_vector (1 downto 0);
        a, b : in unsigned (3 downto 0);
        o, m : out unsigned (3 downto 0);
        q : out unsigned (3 downto 0));
end ent;

architecture behav of ent is
  type mem_t is array (0 to 15) of unsigned (3 downto 0);
  signal mem : mem_t;
  signal cnt : unsigned (3 downto 0) := x"0";
  signal sum : unsigned (3 downto 0);
  signal nxt : unsigned (3 downto 0);
begin
  sum <= a + b;

  process (all)
  begin
    case sel is
      when "00" => nxt <= sum;
      when "01" => nxt <= a and b;
      when others => nxt <= cnt - 1;
    end case;
  end process;

  process (clk)
  begin
    if rising_edge (clk) then
      if rst = '1' then
        cnt <= x"0";
      elsif a > b then
        cnt <= nxt;
      end if;
      if we = '1' then
        mem (to_integer (a)) <= b;
      end if;
    end if;
  end process;

  m <= mem (to_integer (b));
  q <= cnt;
  o <= a nand cnt;
end behav;
