# Executável pronto (Linux)

Para rodar sem compilar, num Linux de 64 bits (x86-64). Não precisa de `gcc`, `make` nem de nada instalado:
os binários são estáticos.

```bash
cd executavel-linux
./rodar.sh            # 50 clientes, paciência base de 1000 ms
./rodar.sh 0 1000     # clientes infinitos; aperte "s" para encerrar
./rodar.sh 20 500     # outro exemplo: ./rodar.sh <N> <X>
```

- `N` = quantos clientes criar (0 = infinito). `X` = paciência base em milissegundos.
- Se aparecer "Permission denied": `chmod +x rodar.sh sistema_atendimento cliente`.
- Os dois binários (`sistema_atendimento` e `cliente`) precisam ficar **na mesma pasta**.
- Rode a partir de um disco Linux nativo (não de uma pasta montada do Windows): fica muito mais rápido.

**Origem:** compilado com `gcc:13` (Docker) a partir do código desta branch, `make LDLIBS="-static -pthread"`,
no commit `f91747a` (PR #1 já aceito). Testado numa imagem Alpine limpa, sem compilador:
`./rodar.sh 20 1000` → 20 atendidos, 100,00% de satisfação.
