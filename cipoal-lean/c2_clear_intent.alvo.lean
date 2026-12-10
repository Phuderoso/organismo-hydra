-- ALVO (enunciado com sorry)
/-! Grok-2 C2 (núcleo) · mesma fórmula do lean-smt/c2_clear_intent.lean, Prop → Bool. Reconstrução de texto público.
    L6: I ∧ D → ¬A.  L8: G ∧ D → A.  L7: D → (A ↔ ¬I). -/

theorem c2a_conflito : ∀ I G D A : Bool,
    ¬ ((I ∧ D → ¬A) ∧ (G ∧ D → A) ∧ I ∧ G ∧ D) := by sorry
-- #print axioms c2a_conflito

theorem c2b_sat :
    ∃ I G D A : Bool, ((I ∧ D → ¬A) ∧ (G ∧ D → A) ∧ ¬(I ∧ G) ∧ I ∧ D) := ⟨true, false, true, false, by sorry⟩
-- #print axioms c2b_sat

theorem c2c_conflito : ∀ I G D A : Bool,
    ¬ ((I ∧ D → ¬A) ∧ (G ∧ D → A) ∧ (D → (A ↔ ¬I)) ∧ I ∧ G ∧ D) := by sorry
-- #print axioms c2c_conflito

theorem c2d_conflito : ∀ I G Af Hf : Bool,
    ¬ ((I → ¬Af) ∧ (G → Hf) ∧ (Hf → Af) ∧ I ∧ G) := by sorry
-- #print axioms c2d_conflito

theorem c2e_sat :
    ∃ I G Af Hf : Bool, ((I → ¬Af) ∧ (G → Hf) ∧ I ∧ G) := ⟨true, true, false, true, by sorry⟩
-- #print axioms c2e_sat
