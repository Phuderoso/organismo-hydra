/-! Grok-2 C1 (núcleo) · mesma fórmula do lean-smt/c1_licenca.lean, Prop → Bool. Reconstrução de texto público. -/

theorem c1_literal_conflito : ∀ P : Bool, ¬ (¬ P ∧ P) := by decide
#print axioms c1_literal_conflito

theorem c1b_sat :
    ∃ P spec : Bool, (¬ P ∧ (¬ spec → P) ∧ spec) :=
  ⟨false, true, by decide⟩
#print axioms c1b_sat

theorem c1b_forca_spec : ∀ P spec : Bool, ¬ ((¬ P) ∧ (¬ spec → P) ∧ ¬ spec) := by decide
#print axioms c1b_forca_spec
