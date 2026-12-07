# Bancul de registre generale

**Requested files:** `registers.v`, `registers_test.v`  
**Type of work:** Individual work

---

Implementați modulul `registers`, care reprezintă bancul celor 8 registre generale (RA, RB, RC, IS, XA, XB, BA, BB), pornind de la declarația din `registers.v`.

## Comportament

- `addr` selectează registrul folosit pentru citire și scriere: 0 = RA, 1 = RB, 2 = RC, 3 = IS, 4 = XA, 5 = XB, 6 = BA, 7 = BB (prima și ultima coloană din al doilea tabel din cheat-sheet).
- Scriere: la frontul crescător al lui `clk`, dacă `we` = 1, registrul selectat de `addr` memorează valoarea de la `in`.
- Citire: `out` este valoarea registrului selectat de `addr` când `oe` = 1 și 0 când `oe` = 0 (combinațional).
- `disp_addr` și `disp_out` sunt folosite pentru afișare/debugging: `disp_out` este în orice moment valoarea registrului selectat de `disp_addr`. Nu depinde de `oe` și este asincron (efectul lui `disp_addr` este imediat, nu se așteaptă frontul de ceas).
- Lățimea registrelor este dată de parametrul `width` (implicit 16); numărul de registre de `depth` (8), iar lățimea adresei de `addr_width` (3).

**Evaluare:** după ce toate cele 8 registre au fost scrise o dată, se verifică `out` și `disp_out` înainte de front, după o schimbare a lui `disp_addr` și după front, timp de 80 de cicluri, pentru `width` = 16 și `width` = 20. Valorile de dinainte de prima scriere nu se verifică.

> **Hint-uri**
>
> - Pentru declararea array-urilor multidimensionale revedeți laboratorul 3: `reg [width-1:0] regs [depth-1:0];`.
> - `disp_out` se obține cu un `assign`, fără `oe`.

## Instrucțiuni

Editați `registers.v` (și, dacă doriți, `registers_test.v`). Apăsați **„Run”** pentru a simula cu `registers_test.v` și **„Evaluate”** pentru a fi notat.

## Requested files

- `registers.v`
- `registers_test.v`
