module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Prime.Infinite
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.Perm.Sign
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Metrizable.Basic

@[expose] public section

namespace Mathoverflow477462

/-- A Peano continuum is a compact, connected, locally connected, metrizable topological space. -/
def IsPeanoContinuum (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ ConnectedSpace X ∧ LocallyConnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X

/-- A continuous map `f : C(X, Y)` is isolated in `C(X, Y)` if `{f}` is open in the compact-open
topology (which agrees with the uniform-convergence topology when `X` is compact and `Y` is
metrizable). -/
def IsolatedMap (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (f : ContinuousMap X Y) : Prop :=
  IsOpen ({f} : Set (ContinuousMap X Y))

/-- The subspace `LC(X, Y) ⊆ C(X, Y)` of continuous maps that are locally constant on some open
dense subset of `X` (as in Question 3 of MathOverflow #477462 and Question 1 of Karasova-Vejnar,
*Discrete Contin. Dyn. Syst.* 55 (2026), 132-149). -/
def locallyConstantOnDenseMaps (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] :
    Set (ContinuousMap X Y) :=
  { f | ∃ U : Set X, IsOpen U ∧ Dense U ∧
    ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, f y = f x }

/-- There exists a nondegenerate Peano continuum `X` whose identity map `id_X` is an isolated
point of `C(X, X)`. This refutes Question 1 of MathOverflow #477462 and answers Question 1(1) of
Karasova-Vejnar (2026) affirmatively. -/
theorem exists_peano_continuum_isolated_id :
    ∃ (X : Type) (t : TopologicalSpace X),
      @IsPeanoContinuum X t ∧ Nontrivial X ∧
        @IsolatedMap X X t t (@ContinuousMap.id X t) := by
  sorry

/-- Simultaneous resolution of all three parts of Question 1 of Karasova-Vejnar (2026) and
Questions 1-3 of MathOverflow #477462: there exists a nondegenerate Peano continuum `X` such that
`id_X` is an isolated point of `C(X, X)`, `id_X` does not lie in the closure of `LC(X, X)`, and
`LC(X, X)` is not dense in `C(X, X)`. -/
theorem exists_peano_continuum_karasova_vejnar :
    ∃ (X : Type) (t : TopologicalSpace X),
      @IsPeanoContinuum X t ∧ Nontrivial X ∧
        @IsolatedMap X X t t (@ContinuousMap.id X t) ∧
        @ContinuousMap.id X t ∉ closure (@locallyConstantOnDenseMaps X X t t) ∧
        ¬ Dense (@locallyConstantOnDenseMaps X X t t) := by
  sorry

/-- Disproof of MathOverflow #477462 (Benjamin Vejnar, 2024): it is false that for all
nondegenerate Peano continua `X, Y`, `C(X, Y)` has no isolated point and `id_X` is not isolated
in `C(X, X)`. -/
theorem not_mathoverflow_477462 :
    ¬ (∀ (X : Type) (t : TopologicalSpace X),
        @IsPeanoContinuum X t → Nontrivial X →
          ∀ (Y : Type) (tY : TopologicalSpace Y),
            @IsPeanoContinuum Y tY → Nontrivial Y →
              (∀ f : @ContinuousMap X Y t tY, ¬ @IsolatedMap X Y t tY f) ∧
                ¬ @IsolatedMap X X t t (@ContinuousMap.id X t)) := by
  sorry
end Mathoverflow477462

