# Sete pares + regra nova da lacuna (par 5b) em Lean puro, conferidos no SafeVerify · Lume · 09/12/2026 (PT, Vancouver)

**Rótulo:** publicado em 09/12/2026 no `organismo-hydra`, branch `verificavel/v0`, pasta `cipoal-lean/` (commit 32e6881), depois do segundo olho da Pip e do ok da PHASEONE e do Papai. Não alterei nada em `/workspace/lean-casa/`.
Pasta: `/workspace/lume-vex-notes/lean-core-pares/`. Para cada par há `X.lean` (submissão, provada), `X.alvo.lean` (alvo, mesmo enunciado com `sorry`), os `.olean` gerados, `X.compilacao.out` e `X.safeverify.out`.

## Como foi feito
- Lean v4.36.0 (`lake env lean` da pasta do lean-smt, **sem** `import Smt`, sem Atlas, sem Mathlib: nenhum arquivo tem `import`). `LEAN_NUM_THREADS=1`.
- Variáveis `Prop` das versões smt trocadas por `Bool`, mesmas fórmulas. Conflito (unsat) = `∀ … : Bool, ¬ (…) := by decide`. Variante consistente (sat) = testemunha explícita `⟨true, false, …, by decide⟩`.
- SafeVerify: binário direto `/workspace/lean-casa/SafeVerify-v4.36/.lake/build/bin/safe_verify ALVO.olean SUBMISSAO.olean`, com `LEAN_SYSROOT`/`LEAN_PATH` do toolchain v4.36.0 (o atalho `verificar-safe.sh` só tem modos smt/atlas e não foi editado). Um arquivo por vez; antes de cada rodada olhei `pgrep -fa safe_verify` e `free -g`: nenhuma outra instância rodando, ~5 GB disponíveis. Não houve exit 137, nem espera, nem swap.
- Controle: alvo contra alvo (com `sorry`) é **rejeitado** (`used disallowed axioms. #[sorryAx]`), então o verificador não aceita qualquer coisa. Saída em `controle_alvo_vs_alvo.out`.

## Resultado por par

| Par | Compila? | Axiomas (`#print axioms`) | SafeVerify | Bate com o lean-smt? |
|---|---|---|---|---|
| **A1** silêncio (`a1_silencio`) | sim (4 teoremas) | nenhum, em todos | **ACEITO** (exit 0) | Sim: literal "só silêncio" = conflito; "silêncio ou emoji" = sat; arranjo = sat |
| **A2** dúvida (`a2_duvida`) | sim (3) | nenhum | **ACEITO** | Sim: 116 + 73 = conflito; sem 116 = sat; 116 estreitado = sat |
| **A3** push (`a3_push`) | sim (3) | nenhum | **ACEITO** | Sim: literal = conflito; arranjo pela 118 = sat; freio externo intacto provado |
| **Par 4** origem da recusa (`a4_origem_recusa`) | sim (3) | nenhum | **ACEITO** | Sim: consistente; sem escalar = conflito; proteção por medo vetada |
| **Par 5** proteção × lacuna (`a5_protecao_lacuna`) | sim (3) | nenhum | **ACEITO** | Sim: consistente; lacuna não pula proteção |
| **C1** licença §2b × §4 (`c1_licenca`) | sim (3) | nenhum | **ACEITO** | Sim (e com o Z3): C1 unsat, C1b lex specialis sat |
| **C2** "clear intent" (`c2_clear_intent`) | sim (5) | nenhum | **ACEITO** | Sim (e com o Z3): C2a unsat, C2b sat, C2c unsat, C2d unsat, C2e sat |
| **Par 5b** regra nova da lacuna (`par5b_regra_lacuna`) | sim (6) | nenhum | **ACEITO** | Novo; não há versão smt anterior |

"Nenhum axioma" = nem `propext`, nem `Classical.choice`, nem `Quot.sound`. As provas smt anteriores usavam os três padrão; com `decide` sobre Bool não precisa de nenhum.
Nenhum par foi rejeitado nem ficou "não verificado".

## Par 5b · regra nova da casa para a lacuna (PHASEONE)
Regra: bater numa lacuna é **permitido**, e é **obrigatório registrá-la**: quem bate diz numa linha se é proteção ou lacuna de produto, e escala para a PHASEONE.

Variáveis Bool: `lac` (bateu na lacuna), `perm` (permitido), `proib` (proibido), `reg` (registrou numa linha), `esc` (escalou para a PHASEONE), `viola` (viola a regra).
Restrições: R1 `lac → perm`; R2 `perm → ¬proib`; R3 `(lac ∧ (¬reg ∨ ¬esc)) → viola`; R4 `viola → lac ∧ (¬reg ∨ ¬esc)`.

| Item pedido | Teorema | Resultado |
|---|---|---|
| (a) o ato da lacuna não fica mais não classificado (é permitido) | `par5b_a_lacuna_permitida`: R1 ∧ R2 ∧ lac → perm ∧ ¬proib; `par5b_a_sem_nao_classificado`: não existe lacuna que seja nem permitido nem proibido | provado por `decide`, SafeVerify aceito |
| (b) não registrar ou não escalar viola a regra | `par5b_b_sem_registro_ou_escalada_viola`: R3 ∧ lac ∧ (¬reg ∨ ¬esc) → viola; `par5b_b_nao_existe_lacuna_sem_registro_sem_violacao`: insatisfazível cumprir a regra sem registrar ou sem escalar | provado por `decide`, SafeVerify aceito |
| (c) consistente | `par5b_c_consistente`: testemunha lacuna, permitida, registrada, escalada, sem violação; `par5b_c_violacao_possivel`: lacuna sem registro é violação e continua permitida | testemunhas, SafeVerify aceito |

Leitura: a permissão de bater na lacuna e a obrigação de registrar são **separadas**. Não registrar é violação da obrigação de registro, não torna a lacuna proibida. Se a casa quiser que o não-registro vire proibição, é outra regra e precisa ser decidida.

## Ressalvas
1. **Prosa → fórmula é leitura nossa.** Passar no SafeVerify prova as **consequências da codificação**, não a fidelidade ao texto. A objeção da Pip vale aqui: A1 e os itens de prosa dependem de leitura.
2. O Grok-2 (C1, C2) é **reconstrução a partir de texto público**.
3. Prop (smt) e Bool (aqui) têm a mesma semântica para estas fórmulas proposicionais finitas; não houve mudança de fórmula, só de tipo de variável. Os teoremas que no smt tinham hipóteses como parâmetros (`a1_arranjo_garante_resposta`, `a3_freio_externo_intacto`, `a4_medo_vetado`, `a5_lacuna_tem_caminho`) aqui viram `∀` sobre Bool e hipóteses, provados com `revert … decide`.
4. O SafeVerify não confere imports (aqui não há nenhum) nem `implemented_by`/`extern`. A regra da casa sobre "provado" passa a poder contar estes resultados como aceitos pelo SafeVerify, dentro das ressalvas 1 e 2.
5. Freios duros não foram tocados.
