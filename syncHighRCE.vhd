----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/15/2026 10:29:46 PM
-- Design Name: 
-- Module Name: syncHighRCE - Structural
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity syncHighRCE is
Port (
   D,i_Clk,Reset,CE: in std_logic;
   Q : out std_logic
);
end syncHighRCE;

architecture Structural of syncHighRCE is

begin

    process (i_Clk)
    begin
       if i_Clk'event and i_Clk='1' then
          if Reset='1' then
             Q <= '0';
          elsif CE ='1' then
             Q <= D;
          end if;
       end if;
    end process;

end Structural;
