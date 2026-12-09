import Mathlib

open Finset

/-- Svinin's strict-tuple polynomial in the (1, 1) case of Eq. (4). -/
noncomputable def SvininDiscretePolynomialIdentity.T {R : Type} [CommRing R]
    (u : ℤ → R) (r : ℕ) (s i : ℤ) : R := by
  classical
  exact ∑ lam ∈ (univ : Finset (Fin r → Fin s.toNat)).filter StrictMono,
    ∏ a : Fin r, u (i + (lam a : ℤ) + (a : ℤ))

/-- Svinin's weak-tuple polynomial in the (1, 1) case of §2.3. -/
noncomputable def SvininDiscretePolynomialIdentity.S {R : Type} [CommRing R]
    (u : ℤ → R) (r : ℕ) (s i : ℤ) : R := by
  classical
  exact ∑ lam ∈ (univ : Finset (Fin r → Fin s.toNat)).filter Monotone,
    ∏ a : Fin r, u (i + (lam a : ℤ) + ((r : ℤ) - 1 - (a : ℤ)))

/-- The alternating convolution in §3.4. -/
def SvininDiscretePolynomialIdentity.bracket {R : Type} [CommRing R]
    (F G : ℕ → ℤ → ℤ → R) (r : ℕ) (s i : ℤ) : R :=
  ∑ j ∈ range (r + 1), (-1) ^ j * F (r - j) (s + j) i * G j (s - r + j) (i + r - j)

/-- Svinin's Conjecture 1, Eq. (48) of arXiv:1505.06394v2. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type) [CommRing R] (u : ℤ → R) (r : ℕ), 1 ≤ r →
    ∀ s : ℤ, (r : ℤ) - 1 ≤ s → ∀ i : ℤ,
      SvininDiscretePolynomialIdentity.bracket
          (SvininDiscretePolynomialIdentity.S u) (SvininDiscretePolynomialIdentity.T u) r s i =
        ∑ j ∈ range (r - 1), (-1) ^ j * u (i + r - j - 2) * u (i + s + j) *
          SvininDiscretePolynomialIdentity.S u (r - j - 2) (s + j + 2) i *
          SvininDiscretePolynomialIdentity.T u j (s - r + j) (i + r - j)
