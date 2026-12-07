## A fejlesztokartya pontos tipusa es a kartyakiosztas alapjan kell kitolteni.
## Szükséges portok: clk, SW[3:0], AN[7:0], SEG[6:0], DP.
## A legtöbb gyakorló kártyán a 7 szegmenses kijelző aktív alacsony,
## de ezt a kártya dokumentációjában ellenőrizni kell.
## set_property PACKAGE_PIN <PIN> [get_ports {clk}]
## set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
## create_clock -period 10.000 [get_ports clk]
