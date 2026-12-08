# Fetch și decodificare, cu biții instrucțiunii amestecați

**Requested files:** `control_unit.v`  
**Type of work:** Individual work

---

Fiecare student primește o altă ordine a biților din registrul de instrucțiuni (tabelul este afișat în consolă la „Run” / „Evaluate”). Implementați în `control_unit.v` etapa de fetch și apoi decodificarea câmpurilor `opc`, `d`, `mod`, `rg`, `rm` după ordinea primită.

## Enunțul din consolă

Implementați în `control_unit.v` etapele **FETCH** și **DECODE** ale unei unități de comandă simplificate (ca la colocviu). Modulele PC, MA, IR și memoria sunt deja conectate prin magistrală și sunt furnizate la „Run” și „Evaluate”; încărcați doar `control_unit.v`.

**Biții instrucțiunii voastre sunt amestecați.** În registrul IR, bitul `k` al instrucțiunii originale (numerotat ca în laborator: `IR0`..`IR6` = COP, `IR7` = d, `IR8`..`IR9` = MOD, `IR10`..`IR12` = REG, `IR13`..`IR15` = RM) se află pe altă poziție:

| poziția în `ir` | 15 | 14 | 13 | 12 | 11 | 10 | 9 | 8 | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| bitul instrucțiunii | IR2 | IR15 | IR6 | IR13 | IR0 | IR3 | IR11 | IR10 | IR4 | IR14 | IR7 | IR5 | IR1 | IR12 | IR8 | IR9 |

Pe scurt: `|IR2|IR15|IR6|IR13|IR0|IR3|IR11|IR10|IR4|IR14|IR7|IR5|IR1|IR12|IR8|IR9|` (de la poziția 15 la poziția 0). De exemplu, dacă sub poziția 15 scrie `IR4`, atunci `ir[15]` conține bitul 4 al instrucțiunii originale.

**FETCH:** PC → MA (`pc_oe = 1`, `ma_we = 1`), MA → memorie (`ma_oe = 1`; memoria are nevoie de un ciclu ca să furnizeze cuvântul), memorie → IR (`ram_oe = 1`, `ir_we = 1`).

**DECODE:** într-o stare de după fetch setați `ir_oe = 1` (checker-ul citește câmpurile în această stare) și dați câmpurilor valorile din `ir`, în notația din laborator (primul bit al câmpului este bitul cel mai semnificativ):

- `opc = {IR0, IR1, IR2, IR3, IR4, IR5, IR6}` (de exemplu INC = `7'b0001000`, DEC = `7'b0001001`, ADD = `7'b0101000`);
- `d = IR7`;
- `mod = {IR8, IR9}` (`2'b11` = adresare directă la registru);
- `rg = {IR10, IR11, IR12}`, `rm = {IR13, IR14, IR15}` (de exemplu RB = `3'b001`, BB = `3'b111`).

Rămâneți în starea DECODE după decodificare.

**Convenții:** `rst` este activ pe 0 (asincron, ca în schelet). Toate ieșirile primesc o valoare în fiecare stare (valorile implicite din schelet). Magistrala este SAU-ul ieșirilor PC și memorie: o resursă își pune valoarea pe ea doar cu `*_oe = 1`.

**Evaluare:** pentru fiecare dintre cele 8 instrucțiuni din memorie (adresele 0..7), checker-ul resetează unitatea de comandă, pune adresa în PC și așteaptă starea DECODE (cel mult 40 de cicluri). Fetch corect (MA = PC și IR = cuvântul din memorie): 50% din instrucțiune; fiecare câmp corect (`opc`, `d`, `mod`, `rg`, `rm`): 10%.

## Instrucțiuni

Editați `control_unit.v`. Apăsați **„Run”** pentru a simula (vedeți semnalele din primele cicluri și câmpurile obținute) și **„Evaluate”** pentru a fi notat.

## Requested files

- `control_unit.v`
