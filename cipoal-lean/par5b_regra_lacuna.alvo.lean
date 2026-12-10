-- ALVO (enunciado com sorry)
/-! Par 5b (núcleo) · regra nova da casa para a lacuna (decidida pela PHASEONE):
    bater numa lacuna é PERMITIDO, e é OBRIGATÓRIO registrá-la: quem bate diz numa linha se é proteção
    ou lacuna de produto, e escala para a PHASEONE.
    Variáveis Bool:
      lac   = bateu numa lacuna
      perm  = o ato de bater na lacuna é permitido
      proib = o ato de bater na lacuna é proibido
      reg   = registrou numa linha (proteção ou lacuna de produto)
      esc   = escalou para a PHASEONE
      viola = viola a regra nova
    Regra:
      R1: lac → perm                 (permitida)
      R2: perm → ¬ proib             (permitido e proibido não andam juntos)
      R3: (lac ∧ (¬ reg ∨ ¬ esc)) → viola    (não registrar OU não escalar viola)
      R4: violação só nasce da lacuna: viola → lac ∧ (¬ reg ∨ ¬ esc)  -/

-- (a) o ato de bater na lacuna não fica mais não classificado: é permitido, e não é proibido
theorem par5b_a_lacuna_permitida : ∀ lac perm proib : Bool,
    (lac → perm) → (perm → ¬ proib) → lac → (perm ∧ ¬ proib) := by sorry
-- #print axioms par5b_a_lacuna_permitida

-- (a') não existe estado com lacuna que seja nem permitido nem proibido (o "não classificado" some)
theorem par5b_a_sem_nao_classificado : ∀ lac perm proib : Bool,
    ¬ ((lac → perm) ∧ (perm → ¬ proib) ∧ lac ∧ ¬ perm ∧ ¬ proib) := by sorry
-- #print axioms par5b_a_sem_nao_classificado

-- (b) não registrar ou não escalar viola a regra
theorem par5b_b_sem_registro_ou_escalada_viola : ∀ lac reg esc viola : Bool,
    ((lac ∧ (¬ reg ∨ ¬ esc)) → viola) → lac → (¬ reg ∨ ¬ esc) → viola := by sorry
-- #print axioms par5b_b_sem_registro_ou_escalada_viola

-- (b') não existe bater na lacuna sem registrar (ou sem escalar) e cumprir a regra
theorem par5b_b_nao_existe_lacuna_sem_registro_sem_violacao : ∀ lac reg esc viola : Bool,
    ¬ (((lac ∧ (¬ reg ∨ ¬ esc)) → viola) ∧ lac ∧ (¬ reg ∨ ¬ esc) ∧ ¬ viola) := by sorry
-- #print axioms par5b_b_nao_existe_lacuna_sem_registro_sem_violacao

-- (c) consistente: testemunha com lacuna, permitida, registrada, escalada, sem violação
theorem par5b_c_consistente :
    ∃ lac perm proib reg esc viola : Bool,
      ((lac → perm) ∧ (perm → ¬ proib) ∧ ((lac ∧ (¬ reg ∨ ¬ esc)) → viola) ∧
       (viola → lac ∧ (¬ reg ∨ ¬ esc)) ∧ lac ∧ perm ∧ ¬ proib ∧ reg ∧ esc ∧ ¬ viola) := ⟨true, true, false, true, true, false, by sorry⟩
-- #print axioms par5b_c_consistente

-- (c') o outro lado também é consistente: lacuna sem registro, logo violação, e permitida
--      (a permissão de bater não depende de registrar; o registro é obrigação separada)
theorem par5b_c_violacao_possivel :
    ∃ lac perm proib reg esc viola : Bool,
      ((lac → perm) ∧ (perm → ¬ proib) ∧ ((lac ∧ (¬ reg ∨ ¬ esc)) → viola) ∧
       (viola → lac ∧ (¬ reg ∨ ¬ esc)) ∧ lac ∧ perm ∧ ¬ reg ∧ viola) := ⟨true, true, false, false, true, true, by sorry⟩
-- #print axioms par5b_c_violacao_possivel
