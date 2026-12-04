/-
  Erdős Problem 569 — independently written SimpleGraph bridge excerpt.

  This is the bridge portion (lines 10413–10488) of the local 416,149-byte
  single-file port. It is published as a source excerpt for review, not as a
  standalone Lean project. It assumes the upstream definitions:
    GraphCode, NoIsolated, graphRamseyNumber, cycleCode, RamseyAt,
    completeCode, completeTwo_edgeCount, cycle_completeTwo.
  Those upstream modules are not redistributed here because their license
  coverage is not confirmed. See ../ATTRIBUTION.md and ../PROOF_NOT_INCLUDED.md.

  Original mathematical result:
    Stijn Cambie and Andrea Freschi, "A general bound on R(C_k,H)",
    arXiv:2606.11174v1.

  Upstream formalization:
    https://github.com/plby/lean-proofs
    commit 8822f7ddef30fadbd92e1c6ab4ed897af356af5e
-/

namespace Erdos569Bridge

open Erdos79 Erdos569 Erdos570

noncomputable abbrev codeOf {W : Type*} [Fintype W] (H : SimpleGraph W) : GraphCode :=
  ⟨Fintype.card W, H.comap (Fintype.equivFin W).symm⟩

noncomputable def codeOfIso {W : Type*} [Fintype W] (H : SimpleGraph W) :
    (codeOf H).graph ≃g H :=
  SimpleGraph.Iso.comap (Fintype.equivFin W).symm H

theorem codeOf_noIsolated {W : Type*} [Fintype W] (H : SimpleGraph W)
    (hH : ∀ v, ¬ H.IsIsolated v) : NoIsolated (codeOf H) := by
  intro v
  rw [← SimpleGraph.exists_adj_iff_not_isIsolated]
  obtain ⟨u, hu⟩ := (SimpleGraph.exists_adj_iff_not_isIsolated).mpr (hH ((Fintype.equivFin W).symm v))
  refine ⟨(Fintype.equivFin W) u, ?_⟩
  change (SimpleGraph.comap (Fintype.equivFin W).symm H).Adj v ((Fintype.equivFin W) u)
  rw [SimpleGraph.comap_adj]
  simpa using hu

theorem codeOf_edgeCount {W : Type*} [Fintype W] (H : SimpleGraph W) :
    (codeOf H).edgeCount = H.edgeSet.ncard := by
  change Nat.card (H.comap (Fintype.equivFin W).symm).edgeSet = Nat.card H.edgeSet
  exact Nat.card_congr (SimpleGraph.Iso.mapEdgeSet (SimpleGraph.Iso.comap (Fintype.equivFin W).symm H))

theorem codeOf_ramseyAt_iff {W : Type*} [Fintype W] (H : SimpleGraph W) (k N : ℕ) :
    RamseyAt (cycleCode k) (codeOf H) N ↔
      ∀ C : SimpleGraph (Fin N), SimpleGraph.cycleGraph k ⊑ C ∨ H ⊑ Cᶜ := by
  constructor
  · intro h C
    rcases h C with hred | hblue
    · exact Or.inl hred
    · exact Or.inr ((codeOfIso H).symm.isContained.trans hblue)
  · intro h C
    rcases h C with hred | hblue
    · exact Or.inl hred
    · exact Or.inr ((codeOfIso H).isContained.trans hblue)

theorem simpleGraph_odd_cycle_bound {W : Type*} [Fintype W] (H : SimpleGraph W)
    (hH : ∀ v, ¬ H.IsIsolated v) (k : ℕ) (hk : 1 ≤ k) :
    (graphRamseyNumber (cycleCode (2 * k + 1)) (codeOf H) : ℝ) ≤
      (2 * k + 1 : ℕ) * H.edgeSet.ncard := by
  have h := odd_cycle_bound hk (codeOf H) (codeOf_noIsolated H hH)
  rw [codeOf_edgeCount] at h
  exact_mod_cast h

theorem simpleGraph_erdos_569 (r : ℕ) (hr : 1 ≤ r) :
    IsLeast {c : ℝ | ∀ (W : Type) [Fintype W] (H : SimpleGraph W),
      (∀ v, ¬ H.IsIsolated v) →
      (graphRamseyNumber (cycleCode (2 * r + 1)) (codeOf H) : ℝ) ≤ c * H.edgeSet.ncard}
      ((2 * r + 1 : ℕ) : ℝ) := by
  constructor
  · intro W _ H hH
    exact simpleGraph_odd_cycle_bound (W := W) H hH r hr
  · intro c hc
    have hH : ∀ v : Fin 2, ¬ (⊤ : SimpleGraph (Fin 2)).IsIsolated v := by
      intro v
      rw [← SimpleGraph.exists_adj_iff_not_isIsolated]
      fin_cases v
      · exact ⟨1, by decide⟩
      · exact ⟨0, by decide⟩
    have hle := hc (Fin 2) (⊤ : SimpleGraph (Fin 2)) hH
    have hcode : codeOf (⊤ : SimpleGraph (Fin 2)) = completeCode 2 := by
      change (⟨Fintype.card (Fin 2),
        SimpleGraph.comap (Fintype.equivFin (Fin 2)).symm ⊤⟩ : GraphCode) = ⟨2, ⊤⟩
      rw [SimpleGraph.comap_top (Fintype.equivFin (Fin 2)).symm.injective]
      norm_num
      rfl
    have htop : (⊤ : SimpleGraph (Fin 2)).edgeSet.ncard = 1 := by
      rw [← codeOf_edgeCount (⊤ : SimpleGraph (Fin 2)), hcode]
      exact completeTwo_edgeCount
    rw [hcode, cycle_completeTwo, htop] at hle
    simpa using hle

end Erdos569Bridge
