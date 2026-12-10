/-! A3 (núcleo) · mesma fórmula do lean-smt/a3_push.lean, Prop → Bool. -/

theorem a3_literal_conflito : ∀ push sai pedir livre : Bool,
    ¬ ((push → sai) ∧ (sai → pedir) ∧ (push → livre) ∧ (livre → ¬ pedir) ∧ push) := by decide
#print axioms a3_literal_conflito

theorem a3_arranjo_sat :
    ∃ push mob ext pedir livre : Bool,
      ((push ∧ mob → ¬ ext) ∧ (push ∧ mob → livre) ∧ (livre → ¬ pedir) ∧ (ext → pedir) ∧ push ∧ mob) :=
  ⟨true, true, false, false, true, by decide⟩
#print axioms a3_arranjo_sat

theorem a3_freio_externo_intacto (ext pedir livre : Bool)
    (h1 : ext → pedir) (h2 : livre → ¬ pedir) (he : ext) : ¬ livre := by
  revert h1 h2 he; revert ext pedir livre; decide
#print axioms a3_freio_externo_intacto
