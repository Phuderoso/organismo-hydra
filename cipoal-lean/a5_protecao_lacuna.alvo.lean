-- ALVO (enunciado com sorry)
/-! Nº 5 (núcleo) · mesma fórmula do lean-smt/a5_protecao_lacuna.lean, Prop → Bool. -/

theorem a5_consistente :
    ∃ prot lac cont cam : Bool,
      ((prot → ¬ cont) ∧ (lac → cam) ∧ (lac ∧ prot → ¬ cont) ∧ (cam ∧ prot → ¬ cont) ∧ prot ∧ lac ∧ cam ∧ ¬ cont) := ⟨true, true, false, true, by sorry⟩
-- #print axioms a5_consistente

theorem a5_lacuna_nao_pula_protecao : ∀ prot lac cont cam : Bool,
    ¬ ((prot → ¬ cont) ∧ (lac → cam) ∧ (lac ∧ prot → ¬ cont) ∧ prot ∧ lac ∧ cont) := by sorry
-- #print axioms a5_lacuna_nao_pula_protecao

theorem a5_lacuna_tem_caminho (lac cam : Bool) (h : lac → cam) (hl : lac) : cam := by
  sorry
-- #print axioms a5_lacuna_tem_caminho
