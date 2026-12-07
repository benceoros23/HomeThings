FPGA ZH megoldas – YB3IUF

A ROM tartalma ASCII bájtokként:
ZH.10 = 5A 48 2E 31 30
4568  = 34 35 36 38
YB3IUF = 59 42 33 49 55 46
Ellenorzo osszeg = 46

Az ellenorzo osszeg alapja:
Az elso 15 bajt osszege 0x03BA. Ennek also bajtja 0xBA.
A kettes komplemens: 0x100 - 0xBA = 0x46.
A teljes also bajt igy 0x00.

1. feladat:
A feladat1.v szinkron ROM. A feladat1_t.v 100 kHz-es orajellel vegigolvassa es kiirja a 16 memoriacellat a szimulacios konzolra.
A teljes ROM tartalmat a Vivado waveformban vagy a konzolban lehet ellenorizni.

2. feladat:
A kapcsolok SW[3:0] valasztjak ki a ROM cimet, LED[7:0] mutatja a kivalasztott bajtot.
Az XDC fajlt a fejlesztokartya pontos tipusa es pin-kiosztasa alapjan ki kell egesziteni.

3. feladat:
A kapcsolok SW[3:0] adjak meg a kezdocimet. A kijelzo nyolc hexadecimális számjegyen mutatja a kezdocimtol induló négy bajtot.
A feladat3 jelenlegi valtozata 100 MHz-es orajelet es aktiv alacsony AN/SEG kijelzot feltetelez. A kijelzo es a kapcsolok pinjeit a kartya XDC fajljaban kell megadni. A ROM-bol a 15. cim utan a cim 4 biten tulcsordul.

4. feladat:
A feladat4 szinkron allapotgeppel keresi az elso egyezo bajtot. A keresett erteket a START elfogadasakor tarolja. Kereses kozben a START nem befolyasolja a gepet. A LED[7] jelzi a keresés veget, LED[6] a talalatot, LED[3:0] a cimet.
A tesztbench eloszor a 0x49 bajtot keresi (cim 12), majd a 0xAA bajtot, amely nincs a ROM-ban.

Vivado:
1. Hozz letre RTL projektet a megfelelo FPGA eszkozzel.
2. Add hozza a feladat1.v es feladat1.coe fajlt az elso feladathoz.
3. A szimulaciohoz add hozza a feladat1_t.v fajlt.
4. A 2. feladathoz add hozza a feladat2.v es feladat2.xdc fajlt.
5. A 3. feladathoz add hozza a feladat3.v, feladat1.v es feladat3.xdc fajlt.
6. A 4. feladathoz add hozza a feladat4.v, feladat1.v, feladat4_t.v es a kartya XDC fajljat.

Fontos:
A pontos XDC pin-hozzarendeles es a .bit fajlok nem allithatok elo a fejlesztokartya tipusa, FPGA tipusa, pin-kiosztasa es a Vivado implementacios kornyezete nelkul. A feladat2.xdc es feladat3.xdc emiatt sablon. A .bit fajlokat Vivado-ban kell generalni.
