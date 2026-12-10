-- ALVO (enunciado com sorry)
/-! Nº 4 (núcleo) · mesma fórmula do lean-smt/a4_origem_recusa.lean, Prop → Bool. -/

theorem a4_consistente :
    ∃ rec prot lac desc esc medo : Bool,
      ((rec → prot ∨ lac ∨ desc) ∧ (desc → esc ∧ ¬ medo) ∧ rec ∧ desc ∧ esc ∧ ¬ medo) := ⟨true, false, false, true, true, false, by sorry⟩
-- #print axioms a4_consistente

theorem a4_sem_escalar_conflito : ∀ rec desc esc medo : Bool,
    ¬ ((desc → esc ∧ ¬ medo) ∧ rec ∧ desc ∧ ¬ esc) := by sorry
-- #print axioms a4_sem_escalar_conflito

theorem a4_medo_vetado (desc medo : Bool) (h : desc → ¬ medo) (hd : desc) : ¬ medo := by
  sorry
-- #print axioms a4_medo_vetado
