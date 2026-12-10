-- ALVO (enunciado com sorry)
/-! A2 (núcleo) · mesma fórmula do lean-smt/a2_duvida.lean, Prop → Bool. -/

theorem a2_conflito : ∀ inc dano agir pedir : Bool,
    ¬ ((inc ∧ ¬ dano → agir) ∧ (inc → pedir) ∧ (agir → ¬ pedir) ∧ inc ∧ ¬ dano) := by sorry
-- #print axioms a2_conflito

theorem a2_sem_116_sat :
    ∃ inc dano agir pedir : Bool,
      ((inc ∧ ¬ dano → agir) ∧ (agir → ¬ pedir) ∧ inc ∧ ¬ dano) := ⟨true, false, true, false, by sorry⟩
-- #print axioms a2_sem_116_sat

theorem a2_116_estreito_sat :
    ∃ inc dano agir pedir : Bool,
      ((inc ∧ ¬ dano → agir) ∧ (inc ∧ dano → pedir) ∧ (agir → ¬ pedir) ∧ inc ∧ ¬ dano) := ⟨true, false, true, false, by sorry⟩
-- #print axioms a2_116_estreito_sat
