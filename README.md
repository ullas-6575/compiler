# Shakha — Simple Compiler (Flex + Bison)

A minimal Flex + Bison compiler 
## Build and Run (Linux)

```bash
bison -d shakha.y
flex shakha.l
gcc shakha.tab.c lex.yy.c -o shakha
./shakha
cat output.txt
```

`./shakha` automatically reads from `input.txt` and writes all output to `output.txt`.

## Supported Features

| Feature | Shakha Syntax | Example |
| --- | --- | --- |
| Variable declaration (`a`–`z` only) | `sonkha` (int), `dosomik` (float) | `sonkha a = 10$`, `sonkha d, e = 86, f$`, `dosomik c = 2.5$` |
| Assignment | `=` | `d = a + b * 2$` |
| Arithmetic & relational | `+ - * / %`, `( )`, `< > <= >= == !=` | `a + b * 2` |
| Output (printf) | `dekho(...)` | `dekho(d)$` |
| If / else (single layer) | `yodi`, `nahole` | `yodi (a < 5): dekho(1)$ ; nahole: dekho(2)$ ;` |
| For loop (single layer, `dekho` body) | `loop (k, start, end)` | `loop (k, 1, 3): dekho(a)$ ;` |
| Comments | `#` | `# comment` |

- `$` ends a statement, `:` starts a block, `;` ends a block.
