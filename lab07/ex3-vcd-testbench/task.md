# Testbench care generează un fișier VCD

**Requested files:** `vcd_tb.v`  
**Type of work:** Individual work

---

Fiecare student primește un alt modul Verilog, o altă secvență de stimuli și o altă setare de timescale și de `$dumpvars`. Trebuie să scrieți în `vcd_tb.v` testbench-ul care generează exact fișierul `waves.vcd` cerut. Evaluarea parsează fișierul VCD generat și îl compară cu cel de referință.

## Enunțul din consolă

Scrieți în `vcd_tb.v` un testbench (modulul `vcd_tb`) pentru modulul `design75` de mai jos, astfel încât simularea să genereze fișierul `waves.vcd` cu conținutul cerut. Modulul este furnizat automat la „Run” și „Evaluate”: **nu** îl copiați în fișier.

**Descriere:** Sumator/scăzător pe 8 biți, construit dintr-un lanț de sumatoare complete (full adder), cu generate: dacă `mode` = 0, `res` = `b` + `y`; dacă `mode` = 1, `res` = `b` - `y` (`y` se neagă bit cu bit, iar `mode` intră ca transport de intrare). `cout` este transportul de ieșire al lanțului (la scădere, 1 înseamnă fără împrumut). `over` = 1 la depășire cu semn: `b` și operandul efectiv al doilea (`y` negat dacă `mode` = 1) au același semn, iar rezultatul `res` are semn diferit. `z` = 1 dacă `res` este 0.

**Porturi:** `b` [7:0], `y` [7:0], `mode` (1 bit) -> `res` [7:0], `cout` (1 bit), `over` (1 bit), `z` (1 bit)

```verilog
module design75_fa(
    input a,
    input b,
    input cin,
    output s,
    output cout
);
    assign s = a ^ b ^ cin;
    assign cout = (a & b) | (cin & (a ^ b));
endmodule

module design75_add(
    input [7:0] a,
    input [7:0] b,
    input cin,
    output [7:0] s,
    output cout
);
    wire [8:0] c;
    genvar i;
    assign c[0] = cin;
    generate
        for (i = 0; i < 8; i = i + 1) begin : stage
            design75_fa fa(.a(a[i]), .b(b[i]), .cin(c[i]), .s(s[i]), .cout(c[i+1]));
        end
    endgenerate
    assign cout = c[8];
endmodule

module design75(
    input [7:0] b,
    input [7:0] y,
    input mode,
    output [7:0] res,
    output cout,
    output over,
    output z
);
    wire [7:0] bx;
    wire cy;
    assign bx = y ^ {8{mode}};
    design75_add adder(.a(b), .b(bx), .cin(mode), .s(res), .cout(cy));
    assign cout = cy;
    assign over = (b[7] == bx[7]) && (res[7] != b[7]);
    assign z = (res == 0);
endmodule
```

### Cerințe

- Începeți fișierul cu `` `timescale 1ns/1ps `` (întârzierile `#` sunt exprimate în unități de 1ns).
- Declarați câte un `reg` pentru fiecare intrare și câte un `wire` pentru fiecare ieșire, **cu exact numele și dimensiunile porturilor**, și instanțiați modulul cu numele `dut`.
- Generați fișierul cu `$dumpfile("waves.vcd");` și `$dumpvars(0, vcd_tb.dut);` (doar semnalele din instanța `dut`).
- Aplicați la intrări secvența de mai jos (momentele sunt absolute, în unități de 1ns; la momentul 0 se setează valorile inițiale) și terminați simularea cu `$finish` la momentul 87.

| Momentul (unități de timp) | Timp real | `b` | `y` | `mode` |
|---|---|---|---|---|
| 0 | 0 ps | 11011110 | 10110110 | 1 |
| 2 | 2 ns | 00111111 | 01010000 | 0 |
| 10 | 10 ns | 00000010 | 10011110 | 1 |
| 13 | 13 ns | 00011001 | 01101111 | 0 |
| 16 | 16 ns | 00010000 | 00101010 | 0 |
| 27 | 27 ns | 00110000 | 10111001 | 1 |
| 38 | 38 ns | 10101110 | 11110111 | 1 |
| 42 | 42 ns | 00001110 | 11000011 | 1 |
| 54 | 54 ns | 01000010 | 01111010 | 0 |
| 61 | 61 ns | 11000100 | 11101010 | 1 |
| 73 | 73 ns | 10100001 | 11001100 | 0 |
| 85 | 85 ns | 11001100 | 00011101 | 1 |

**Schelet de pornire** (copiați-l în `vcd_tb.v` și completați pașii rămași din tabel și `$finish`-ul):

```verilog
`timescale 1ns/1ps
module vcd_tb;
    reg  [7:0] b;
    reg  [7:0] y;
    reg  [0:0] mode;
    wire [7:0] res;
    wire [0:0] cout;
    wire [0:0] over;
    wire [0:0] z;
    design75 dut(.res(res), .cout(cout), .over(over), .z(z), .b(b), .y(y), .mode(mode));

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, vcd_tb.dut);

        // momentul 0: valorile inițiale
        b = 8'b11011110; y = 8'b10110110; mode = 1'b1;

        // TODO: pentru fiecare rând următor din tabel, în ordine:
        //   #<diferența față de momentul anterior>  <intrare> = <valoare>; ...

        // TODO: la final, #<unități rămase> $finish;
    end
endmodule
```

**Notare:** fișierul VCD valid valorează 10%; restul de 90% depinde de câte semnale au exact aceleași schimbări (moment și valoare) ca în referință. Semnalele în plus sau lipsă sunt penalizate.

> **Hint-uri**
>
> - Între pașii succesivi folosiți diferența dintre momente (de exemplu `#3` înseamnă 3 unități de 1ns), nu momentul absolut.
> - „Run” afișează un rezumat text al fișierului generat (timp în ps : valoare), ca să vedeți ce ați generat.

## Instrucțiuni

Editați `vcd_tb.v`. Apăsați **„Run”** pentru a vedea un rezumat text al fișierului generat și **„Evaluate”** pentru a fi notat.

## Requested files

- `vcd_tb.v`
