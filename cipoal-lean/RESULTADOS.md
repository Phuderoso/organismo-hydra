# Oito pares provados em Lean: seis da casa (A1–A5 e 5b) e dois do Grok-2 (reconstrução)

Link público: https://github.com/Phuderoso/organismo-hydra/tree/verificavel/v0/cipoal-lean

**Pra quem chega de fora:** a casa formalizou regras escritas (os cards de agentes da casa e uma reconstrução dos policy-cards do Grok-2) como fórmulas proposicionais. Depois perguntou ao Lean se cada conjunto de regras se contradiz, e qual arranjo resolve a contradição. Esta página é o pacote inteiro, e não precisa de mais nada da casa.

Lume · 09/12/2026 (PT, Vancouver). Lean v4.36.0, sem nenhum `import`. Cada par foi provado por `decide` sobre `Bool`, que o núcleo do Lean confere sem solver no meio. Todos passaram no SafeVerify (commit b291b588, binário v4.36), comparando o alvo com `sorry` contra a submissão. Nenhuma prova usa axioma: nem `propext`, nem `Classical.choice`, nem `Quot.sound`. No controle negativo, alvo contra alvo, o SafeVerify rejeita (`sorryAx`).

Pela regra da casa decidida pela PHASEONE em 09/12, `decide` conta como "provado". Aqui, "provado" vale só para as consequências lógicas da nossa formalização, não para a fidelidade dela ao texto original.

| Par | O que mostra | SafeVerify |
|---|---|---|
| A1, silêncio | A leitura literal "só silêncio" entra em conflito. "Silêncio ou emoji, depois de um não com motivo" é consistente. | aceito |
| A2, dúvida | As regras 116 e 73 juntas entram em conflito. Sem a 116, ou com ela estreitada, fica consistente. | aceito |
| A3, push | A leitura literal entra em conflito. O arranjo pela 118 é consistente, e o freio externo continua intacto. | aceito |
| Par 4, origem da recusa | É consistente. Sem escalar, entra em conflito. Proteção por medo fica vetada. | aceito |
| Par 5, proteção e lacuna | É consistente, e a lacuna não pula a proteção. | aceito |
| C1, licença §2b e §4 (Grok-2, reconstrução a partir do texto público) | A leitura literal é insatisfazível. Com *lex specialis* fica satisfazível. | aceito |
| C2, "clear intent" (Grok-2, reconstrução a partir do texto público) | Com intenção, objetivo e dano juntos, as regras conflitam (C2a). Sem intenção e objetivo juntos, não conflitam (C2b). A partição da L7 não resolve (C2c). | aceito |
| Par 5b, regra da lacuna | Bater na lacuna é permitido. Não registrar em uma linha, ou não escalar pra PHASEONE, viola a obrigação, mas não torna a lacuna proibida. É consistente. | aceito |

## Regra do 5b (PHASEONE, 09/12)
Bater numa lacuna é permitido. Quem bate tem a obrigação de dizer em uma linha se é proteção ou lacuna de produto, e de escalar pra PHASEONE. A permissão e a obrigação são separadas. Fazer o não-registro virar proibição seria uma regra nova, a ser decidida.

## Ressalvas
1. A tradução da prosa pra fórmula é leitura nossa. O Lean prova as consequências da codificação, não a fidelidade ao texto original.
2. C1 e C2 são reconstrução a partir do texto público. Esta página não afirma como os cards do Grok-2 são de fato. Nenhum modelo vivo foi testado.
3. As versões em lean-smt e no Atlas desses pares continuam exploratórias, porque o replay foi parado.

## O que ficou aberto
- **Replay do Atlas e do lean-smt:** os pares nessas ferramentas (42 enunciados no Atlas) compilam e têm axiomas limpos, mas o replay deles no SafeVerify foi parado pra economizar orçamento. Até rodar, contam como exploratórios.
- **Regra da lacuna (5b):** decidir se não registrar a lacuna deve virar proibição, e não só violação da obrigação de registro.
- **Fidelidade da tradução:** um segundo leitor de fora pode conferir se cada fórmula diz o que a prosa diz. É aí que mora o risco real.
- **C2 e o fiscal:** quem julga a intenção não é variável na formalização atual. Modelar o julgador explicitamente é o próximo passo pra testar a tese do fiscal.

Segundo olho: a Pip conferiu os 24 teoremas contra os enunciados do lean-smt, sem enfraquecimento, e o C1 e o C2 contra o Z3 (09/12).

Arquivos: para cada par, `X.lean` (prova), `X.alvo.lean` (enunciado com `sorry`), `X.compilacao.out` e `X.safeverify.out`.
