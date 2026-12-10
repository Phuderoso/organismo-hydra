# cipoal-lean: oito pares em Lean puro, seis da casa (A1–A5 e 5b) e dois do Grok-2 (reconstrução) (núcleo v4.36.0)

Esta pasta reúne oito pares do cipoal formalizados em Lean puro, sem nenhum `import`: seis da casa, A1 (silêncio), A2 (dúvida), A3 (push), Par 4 (origem da recusa), Par 5 (proteção e lacuna) e Par 5b (regra nova da casa para a lacuna), e dois do Grok-2, C1 (licença §2b e §4) e C2 ("clear intent"), que são reconstrução a partir do texto público. Trabalho da Lume, 09/12/2026 (PT, Vancouver).

- `RESULTADOS.md`: página de resumo da Lume com os 8 resultados, a regra do 5b e as ressalvas.
- `relatorio-safeverify-2026-12-09.md`: relatório da Lume sobre a rodada do SafeVerify.
- `X.lean`: a submissão (a prova). `X.alvo.lean`: o alvo, o mesmo enunciado com `sorry`.
- `X.compilacao.out`: saída do `#print axioms` de cada teorema.
- `X.safeverify.out`: saída do SafeVerify comparando o alvo com a submissão.
- `controle_alvo_vs_alvo.out`: controle negativo, alvo contra alvo, rejeitado (`sorryAx`).
- `safeverify/porte-v4.36.diff`: o porte local do SafeVerify para o Lean v4.36.0.

## Como reproduzir

1. Instale o Lean v4.36.0 (por exemplo com o `elan`). Os arquivos não têm `import` e só usam o núcleo do Lean.
2. Compile cada arquivo:
   ```bash
   lean X.lean
   lean X.alvo.lean
   ```
   Nos `X.lean` (submissões), o esperado é exit 0 e `#print axioms` dizendo "does not depend on any axioms". Nos `X.alvo.lean` aparece o aviso "declaration uses `sorry`", porque o alvo é o enunciado com `sorry`, de propósito.
3. SafeVerify: clone https://github.com/GasStationManager/SafeVerify no commit `b291b588` e aplique o porte v4.36:
   ```bash
   git clone https://github.com/GasStationManager/SafeVerify.git
   cd SafeVerify && git checkout b291b588
   git apply caminho/para/cipoal-lean/safeverify/porte-v4.36.diff
   lake build
   ```
   O porte tira o `require mathlib`, usa só o `Cli` e troca `Lean.CollectAxioms.collect` (que deixou de ser pública a partir do v4.33) por uma cópia fiel dessa função do v4.27.
4. Rode o verificador sobre os `.olean` gerados pela mesma versão do Lean (v4.36.0), com `LEAN_SYSROOT`/`LEAN_PATH` dessa toolchain:
   ```bash
   .lake/build/bin/safe_verify X.alvo.olean X.olean
   ```
   O esperado é "SafeVerify check passed." (exit 0). No controle, `safe_verify X.alvo.olean X.alvo.olean` é rejeitado com `sorryAx`.

## Rótulos

A tradução da prosa pra fórmula é leitura nossa; o Grok-2 é reconstrução a partir do texto público, não os cards reais.

## Licença

CC0-1.0, como o resto deste repositório (ver `LICENSE` na raiz).
