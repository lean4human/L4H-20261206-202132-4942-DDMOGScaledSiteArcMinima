import Mathlib

/-!
Definitions adapted from the trureturing DDMOG development, Apache-2.0.
Source revision: 2669ea7fe350f815b9d84bfff3eb4e33f3a22f6a.
-/

open Finset

open Classical in
noncomputable def ScaledOrnaments.weight {V : Type} [Fintype V] (D : Digraph V)
    (label : V → ℤ) (vertex : V) : ℤ :=
  (∑ v, if D.Adj v vertex then label v else 0) -
    (∑ v, if D.Adj vertex v then label v else 0)

def ScaledOrnaments.IsDDMLabeling {V : Type} [Fintype V] (D : Digraph V) (label : V → ℤ) : Prop :=
  Set.BijOn label Set.univ (Set.Icc (1 : ℤ) (Fintype.card V : ℤ)) ∧
    ∃ k : ℕ, ∀ v, ScaledOrnaments.weight D label v = (k : ℤ)

open Classical in
noncomputable def ScaledOrnaments.edgeCount {V : Type} [Fintype V] (D : Digraph V) : ℕ :=
  Fintype.card {e : V × V // D.Adj e.1 e.2}

noncomputable def ScaledOrnaments.weightedJoin {V W : Type} [Fintype W] (G : Digraph V)
    (g : V → ℤ) (H : Digraph W) (h : W → ℤ) : Digraph (V ⊕ W) where
  Adj
    | .inl v, .inl u => G.Adj v u
    | .inr x, .inr y => H.Adj x y
    | .inl v, .inr x => ScaledOrnaments.weight H h x = -g v
    | .inr x, .inl v => ScaledOrnaments.weight H h x = g v

open Classical in
noncomputable def ScaledOrnaments.attachmentNodes {V W : Type} [Fintype V] [Fintype W]
    (G : Digraph V) (g : V → ℤ) (H : Digraph W) (h : W → ℤ) : Finset V :=
  univ.filter fun v => ∃ x,
    (ScaledOrnaments.weightedJoin G g H h).Adj (.inl v) (.inr x) ∨
    (ScaledOrnaments.weightedJoin G g H h).Adj (.inr x) (.inl v)

def ScaledOrnaments.UnshiftedAttachment {V W : Type} [Fintype V] [Fintype W]
    (s : ℕ) (G : Digraph V) (g : V → ℤ) (H : Digraph W) (h : W → ℤ) : Prop :=
  Set.BijOn h Set.univ
    (Set.Icc ((Fintype.card V : ℤ) + 1) ((Fintype.card V : ℤ) + Fintype.card W)) ∧
  (∀ x, ScaledOrnaments.weight H h x = 0 ∨ ∃ v, |ScaledOrnaments.weight H h x| = g v) ∧
  Std.Asymm (ScaledOrnaments.weightedJoin G g H h).Adj ∧
  ScaledOrnaments.IsDDMLabeling (ScaledOrnaments.weightedJoin G g H h) (Sum.elim g h) ∧
  (ScaledOrnaments.attachmentNodes G g H h).card = s

def wishpool_target_prop : Prop :=
  (∀ {V W : Type} [Fintype V] [Fintype W] {s : ℕ}
      {G : Digraph V} {g : V → ℤ} {H : Digraph W} {h : W → ℤ},
    ScaledOrnaments.IsDDMLabeling G g → ScaledOrnaments.UnshiftedAttachment s G g H h → 3 * s ≤ ScaledOrnaments.edgeCount H) ∧
  (∀ r n k : ℕ, 1 ≤ r → 3 * (16 * r - 15) ≤ n → n < 4 * (15 * r - 14) →
    16 * (16 * r - 15) ≤ n + k →
    ∃ (W : Type) (_fW : Fintype W) (H : Digraph W) (h : W → ℤ),
      Fintype.card W = k ∧
      ScaledOrnaments.UnshiftedAttachment (3 * r) (⊥ : Digraph (Fin n))
        (fun v => (v.val : ℤ) + 1) H h ∧ ScaledOrnaments.edgeCount H = 9 * r) ∧
  (∀ n k : ℕ,
    ScaledOrnaments.UnshiftedAttachment 0 (⊥ : Digraph (Fin n)) (fun v => (v.val : ℤ) + 1)
      (⊥ : Digraph (Fin k)) (fun v => (v.val : ℤ) + ((n : ℤ) + 1)) ∧
    ScaledOrnaments.edgeCount (⊥ : Digraph (Fin k)) = 0)
