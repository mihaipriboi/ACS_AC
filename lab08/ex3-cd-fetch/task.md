# Etapa de fetch în unitatea de comandă

**Requested files:** `uc.v`  
**Type of work:** Individual work

---

Implementați în unitatea de comandă (`uc.v`) etapa de fetch a execuției unei instrucțiuni: aducerea cuvântului de la adresa din CP în registrul de instrucțiuni RI. Restul calculatorului didactic (registrele, bancul de registre, UAL, memoria, magistrala) este deja implementat și este furnizat la „Run” și „Evaluate”; încărcați doar `uc.v`.

## Ce trebuie să facă unitatea de comandă

- CP → AM: conținutul lui CP este pus pe magistrală (`cp_oe` = 1) și scris în AM (`am_we` = 1).
- AM → memorie: adresa din AM este trimisă memoriei (`am_oe` = 1). Memoria are nevoie de un ciclu de ceas ca să furnizeze cuvântul.
- memorie → RI: cuvântul citit este pus pe magistrală (`ram_oe` = 1) și scris în RI (`ri_we` = 1).
- După fetch, unitatea de comandă reia etapa de fetch (în acest laborator nu se execută instrucțiunea și nu se modifică CP).

**Implementare:** unitatea de comandă este un automat de stări, ca în laboratorul 5: un registru de stare actualizat la frontul crescător al lui `clk` (cu `rst` activ pe 1, sincron, care aduce automatul în starea inițială) și un bloc `always @(*)` care, pentru starea curentă, dă valori tuturor ieșirilor (0 pentru semnalele neutilizate) și alege starea următoare. Ieșirea `disp_state` este starea curentă (folosită doar pentru afișare).

**Evaluare:** se fac 12 fetch-uri. După fiecare scriere în RI, checker-ul pune altă adresă în CP (0, 1, 2, 3ff, 155, ...), deci fiecare fetch trebuie să citească adresa curentă din CP. Se verifică faptul că RI primește cuvântul corect și că nu se modifică nimic altceva (registre generale, T1, T2, IND, CP, memorie). Fiecare fetch trebuie să se termine în cel mult 50 de cicluri.

> **Hint-uri**
>
> - Un semnal `*_oe` pune valoarea unei resurse pe magistrală; un semnal `*_we` scrie valoarea de pe magistrală în resursă la frontul de ceas. Pe magistrală trebuie să fie activă o singură sursă la un moment dat.
> - Citiți secțiunile „Resursele calculatorului didactic” și „Unitatea de comandă” din laborator.
> - La „Run” vedeți semnalele active în primele cicluri ale simulării voastre și, pentru fiecare fetch, cuvântul așteptat în RI.

## Instrucțiuni

Editați `uc.v`. Apăsați **„Run”** pentru a simula calculatorul și **„Evaluate”** pentru a fi notat.

## Requested files

- `uc.v`
