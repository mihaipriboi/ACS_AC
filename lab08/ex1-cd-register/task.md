# Registrul calculatorului didactic

**Requested files:** `register.v`, `register_test.v`  
**Type of work:** Individual work

---

Implementați modulul `register` pornind de la declarația din `register.v`. Toate registrele calculatorului didactic (CP, AM, RI, T1, T2, IND, AIE) sunt instanțe ale acestui modul.

## Comportament

- `rst` (activ pe 1) este sincron: la frontul crescător al lui `clk`, dacă `rst` = 1, valoarea memorată devine 0.
- `we` (write enable): la frontul crescător al lui `clk`, dacă `rst` = 0 și `we` = 1, registrul memorează valoarea de la intrarea `in`.
- `oe` (output enable): `out` este valoarea memorată când `oe` = 1 și 0 când `oe` = 0 (combinațional, fără să aștepte ceasul). Așa se evită conflictele pe magistrală: un singur registru își pune valoarea pe ea.
- `disp_out` este tot timpul egal cu valoarea memorată (nu depinde de `oe`); este folosit doar pentru afișare.
- Lățimea este dată de parametrul `width` (implicit 16). Modulul trebuie să funcționeze pentru orice valoare a lui `width`.

**Evaluare:** se verifică `out` și `disp_out` înainte și după fiecare front de ceas, pentru `width` = 16 și `width` = 20, timp de 70 de cicluri (cu `rst`, `we`, `oe` și `in` aleatoare).

> **Hint-uri**
>
> - Revedeți laboratorul 5 (registre, `always @(posedge clk)`).
> - Pentru `out` folosiți operatorul condițional: `assign out = oe ? ... : 0;`.

## Instrucțiuni

Editați `register.v` (și, dacă doriți, `register_test.v`). Apăsați **„Run”** pentru a simula cu `register_test.v` și **„Evaluate”** pentru a fi notat.

## Requested files

- `register.v`
- `register_test.v`
