# Testbench care prinde erorile

**Requested files:** `testbench.v`  
**Type of work:** Individual work

---

Fiecare student primește un alt modul Verilog (descriere și cod în consola de la „Run” / „Evaluate”). Trebuie să scrieți în `testbench.v` un testbench care verifică modulul și afișează `PASS` dacă este corect, respectiv `FAIL` dacă găsește o diferență.

**Notare:** testbench-ul vostru este rulat pe modulul corect (trebuie să afișeze `PASS`: 20%) și pe mai multe variante cu erori ascunse (5–6; trebuie să afișeze `FAIL` pentru fiecare: 80%).

## Enunțul din consolă

Scrieți în `testbench.v` un testbench (modulul `testbench`) pentru modulul `design82` de mai jos. Modulul este furnizat automat la „Run” și „Evaluate”: **nu** îl copiați în fișier.

**Descriere:** Sumator/scăzător pe 6 biți, construit dintr-un lanț de sumatoare complete (full adder), cu generate: dacă `sub` = 0, `res` = `p` + `q`; dacă `sub` = 1, `res` = `p` - `q` (`q` se neagă bit cu bit, iar `sub` intră ca transport de intrare). `cout` este transportul de ieșire al lanțului (la scădere, 1 înseamnă fără împrumut). `v` = 1 la depășire cu semn: `p` și operandul efectiv al doilea (`q` negat dacă `sub` = 1) au același semn, iar rezultatul `res` are semn diferit. `zero` = 1 dacă `res` este 0.

**Porturi:** `p` [5:0], `q` [5:0], `sub` (1 bit) -> `res` [5:0], `cout` (1 bit), `v` (1 bit), `zero` (1 bit)

Implementarea corectă (referința):

```verilog
module design82_fa(
    input a,
    input b,
    input cin,
    output s,
    output cout
);
    assign s = a ^ b ^ cin;
    assign cout = (a & b) | (cin & (a ^ b));
endmodule

module design82_add(
    input [5:0] a,
    input [5:0] b,
    input cin,
    output [5:0] s,
    output cout
);
    wire [6:0] c;
    genvar i;
    assign c[0] = cin;
    generate
        for (i = 0; i < 6; i = i + 1) begin : stage
            design82_fa fa(.a(a[i]), .b(b[i]), .cin(c[i]), .s(s[i]), .cout(c[i+1]));
        end
    endgenerate
    assign cout = c[6];
endmodule

module design82(
    input [5:0] p,
    input [5:0] q,
    input sub,
    output [5:0] res,
    output cout,
    output v,
    output zero
);
    wire [5:0] bx;
    wire cy;
    assign bx = q ^ {6{sub}};
    design82_add adder(.a(p), .b(bx), .cin(sub), .s(res), .cout(cy));
    assign cout = cy;
    assign v = (p[5] == bx[5]) && (res[5] != p[5]);
    assign zero = (res == 0);
endmodule
```

**Schelet de pornire** (copiați-l în `testbench.v` și completați; ieșirile modulului sunt deja conectate):

```verilog
module testbench;
    reg [5:0] p;
    reg [5:0] q;
    reg sub;
    wire [5:0] res;
    wire cout;
    wire v;
    wire zero;

    design82 dut(.p(p), .q(q), .sub(sub), .res(res), .cout(cout), .v(v), .zero(zero));

    reg ok;
    initial begin
        ok = 1;
        p = 0;
        q = 0;
        sub = 0;
        // TODO: aplicați intrările și verificați ieșirile, de exemplu:
        //   #10; if (<ieșire> !== <valoare așteptată>) ok = 0;

        if (ok) $display("PASS"); else $display("FAIL");
        $finish;
    end
endmodule
```

### Cerință

- Instanțiați `design82` cu numele `dut`, aplicați valori la intrări și verificați ieșirile față de comportamentul din descriere.
- Dacă toate verificările reușesc, afișați `PASS`; dacă una eșuează, afișați `FAIL`. Terminați simularea cu `$finish`.
- La evaluare, testbench-ul este rulat pe modulul corect (trebuie să afișeze `PASS`: 20%) și pe 6 variante cu erori ascunse, fiecare diferită de cel corect pe cel puțin o combinație de intrări (trebuie să afișeze `FAIL` pentru fiecare: 80%).

> **Hint-uri**
>
> - Un testbench care testează puține valori poate lăsa o eroare nedetectată: testați cazurile limită, dar și multe combinații (puteți parcurge toate combinațiile cu o buclă `for`).
> - Pentru valorile așteptate folosiți un `reg` calculat în testbench cu aceeași formulă ca în descriere, sau valori scrise de mână.
> - Comparați cu `!==` (nu cu `!=`), ca un `x` să fie detectat ca diferență.

## Instrucțiuni

Editați `testbench.v`. Apăsați **„Run”** pentru a simula cu modulul corect și **„Evaluate”** pentru a fi notat.

## Requested files

- `testbench.v`
