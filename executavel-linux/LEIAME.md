# Executável pronto (Linux)

Para rodar sem compilar, num Linux de 64 bits (x86-64). Não precisa de `gcc`, `make` nem de nada instalado:
os binários são estáticos.

## Um arquivo só (o mais fácil)

```bash
chmod +x sistema-atendimento.run     # só se perder a permissão ao copiar
./sistema-atendimento.run            # 50 clientes, paciência base de 1000 ms
./sistema-atendimento.run 0 1000     # clientes infinitos; aperte "s" para encerrar
./sistema-atendimento.run 20 500     # ./sistema-atendimento.run <N> <X>
```

O arquivo carrega os dois programas dentro, extrai numa pasta temporária, roda e apaga a pasta no fim.

## Ou os arquivos soltos

```bash
./rodar.sh            # mesmos argumentos: ./rodar.sh <N> <X>
```

`sistema_atendimento` e `cliente` precisam ficar **na mesma pasta** (o Atendimento executa `./cliente`, o
programa dado pelo professor). Se aparecer "Permission denied": `chmod +x rodar.sh sistema_atendimento cliente`.

- `N` = quantos clientes criar (0 = infinito). `X` = paciência base em milissegundos.
- Rode a partir de um disco Linux nativo (não de uma pasta montada do Windows): fica muito mais rápido.

**Origem:** compilado com `gcc:13` (Docker) a partir do código desta branch, `make LDLIBS="-static -pthread"`,
no commit `f91747a` (PR #1 já aceito). Nenhum código foi alterado. Testado numa imagem Alpine limpa, sem compilador:
`./sistema-atendimento.run 20 1000` → 20 atendidos, 100,00% de satisfação. O modo infinito (tecla "s") usa o mesmo
binário, mas não foi testado de dentro do `.run`.
