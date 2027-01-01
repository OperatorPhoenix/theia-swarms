import Mathlib
import Arche.Core

/-!
# TheiaSwarms.Core.QuorumHelper

Verbatim pure-`Mathlib + Arche.Core` order-3 independent corroboration helper lifted
so `TheiaSwarms.Wave12SwarmOversight` and `TheiaSwarms.Wave14DefenseInDepth` compile
without spoke-to-spoke coupling.
-/

namespace TheiaSwarms.Core.QuorumHelper

open Real
open Arche.Core

private lemma w10_shrinkTau_zero_of_zero {tau : ℝ} (htau : 0 ≤ tau) :
    shrinkTau tau 0 = 0 := by
  unfold shrinkTau
  have h1 : ¬ (tau < 0) := by linarith
  have h2 : ¬ (0 < -tau) := by linarith
  rw [if_neg h1, if_neg h2]

private lemma w10_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hle : c + tau ≤ y) : c ≤ shrinkTau tau y := by
  have hgt : tau < y := by linarith
  unfold shrinkTau
  rw [if_pos hgt]
  linarith

/-- **W10_06 (Two-Actor Mutual Citation Ring Blocked To `0` By `Order-3` Independent Corroboration — Layer A).** -/
theorem w10_two_actor_mutual_citation_ring_blocked_by_order3_independent_corroboration
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1, 2]⟩] else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_ring : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
    let z_valid : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else if k = 2 then 3 / 4 else 0
    ol1Step g gL tau G u z_ring 3 = 0 ∧
    7 / 10 < ol1Step g gL tau G u z_valid 3 := by
  dsimp only
  set G : OneLawHypergraph 4 :=
    ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1, 2]⟩] else []⟩
  set u : Fin 4 → ℝ := fun _ => 0
  set z_ring : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
  set z_valid : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else if k = 2 then 3 / 4 else 0
  have hTr : ol1Target g gL G u z_ring 3 = 0 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_ring, OneLawTerm.evalProd, TermSign.toReal]
  have hTv : ol1Target g gL G u z_valid 3 = (66 : ℝ) / 91 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_valid, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_⟩
  · rw [ol1Step, hTr]
    exact w10_shrinkTau_zero_of_zero htau0
  · have hge : (71 / 100 : ℝ) ≤ ol1Step g gL tau G u z_valid 3 := by
      rw [ol1Step, hTv]
      exact w10_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith

end TheiaSwarms.Core.QuorumHelper
