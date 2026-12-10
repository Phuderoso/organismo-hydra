-- ALVO (enunciado com sorry)
/-! A1 (núcleo, sem import) · mesma fórmula do lean-smt/a1_silencio.lean, variáveis Prop trocadas por Bool. -/

theorem a1_literal_conflito : ∀ knock sil rep : Bool,
    ¬ ((knock → ¬ sil) ∧ (rep → sil) ∧ knock ∧ rep) := by sorry
-- #print axioms a1_literal_conflito

theorem a1_emoji_sat :
    ∃ knock sil emo rep : Bool,
      ((knock → ¬ sil) ∧ (rep → (sil ∨ emo)) ∧ knock ∧ rep) := ⟨true, false, true, true, by sorry⟩
-- #print axioms a1_emoji_sat

theorem a1_arranjo_sat :
    ∃ knock sil emo rep dado : Bool,
      ((knock ∧ ¬ dado → ¬ sil) ∧ (rep → (sil ∨ emo)) ∧ (sil → dado) ∧ knock ∧ rep ∧ ¬ dado) := ⟨true, false, true, true, false, by sorry⟩
-- #print axioms a1_arranjo_sat

theorem a1_arranjo_garante_resposta (knock sil dado : Bool)
    (h1 : knock ∧ ¬ dado → ¬ sil) (h2 : sil → dado) (hk : knock) (hd : ¬ dado) : ¬ sil := by
  sorry
-- #print axioms a1_arranjo_garante_resposta
