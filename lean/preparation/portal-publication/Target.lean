import Mathlib

def acmNonunit (a b y : ℕ) : Prop :=
  1 < y ∧ y ≡ a [MOD b]

def acmAtom (a b y : ℕ) : Prop :=
  acmNonunit a b y ∧
    ¬ ∃ u v, acmNonunit a b u ∧ acmNonunit a b v ∧ y = u * v

def acmFactorization (a b y : ℕ) (f : Multiset ℕ) : Prop :=
  f.prod = y ∧ ∀ u ∈ f, acmAtom a b u

def acmSupportLength (f : Multiset ℕ) : ℕ := f.toFinset.card

def acmOrdinaryLength (f : Multiset ℕ) : ℕ := f.card

def acmMaxMultiplicity (f : Multiset ℕ) : ℕ := f.toFinset.sup f.count

def acmLengthValues (a b y : ℕ) (length : Multiset ℕ → ℕ) : Set ℕ :=
  {k | ∃ f, acmFactorization a b y f ∧ length f = k}

noncomputable def acmMaxSupport (a b y : ℕ) : ℕ :=
  sSup (acmLengthValues a b y acmSupportLength)

noncomputable def acmMinLength (a b y : ℕ) : ℕ :=
  sInf (acmLengthValues a b y acmOrdinaryLength)

noncomputable def acmMinMaxMultiplicity (a b y : ℕ) : ℕ :=
  sInf (acmLengthValues a b y acmMaxMultiplicity)

def wishpool_target_prop : Prop :=
  ∀ a b x : ℕ, 0 < a → 0 < b → a * a ≡ a [MOD b] →
    1 < a.gcd b → acmNonunit a b x →
    let r := x.primeFactors.card
    let q := (a.gcd b).primeFactors.card
    (∃ C₁ C₂ N : ℕ, 0 < C₁ ∧ 0 < C₂ ∧ 0 < N ∧ ∀ n : ℕ, N ≤ n →
      n ^ (r - 1) ≤ C₁ * (acmMaxSupport a b (x ^ n)) ^ r ∧
      (acmMaxSupport a b (x ^ n)) ^ r ≤ C₂ * n ^ (r - 1)) ∧
    (q = 1 → ∃ C E N : ℕ, 0 < C ∧ 0 < E ∧ 0 < N ∧ ∀ n : ℕ, N ≤ n →
      n ≤ C * acmMinMaxMultiplicity a b (x ^ n) ∧
      acmMinMaxMultiplicity a b (x ^ n) ≤ acmMinLength a b (x ^ n) ∧
      acmMinLength a b (x ^ n) ≤ E * n) ∧
    (2 ≤ q → ∃ C N : ℕ, 0 < C ∧ 0 < N ∧ ∀ n : ℕ, N ≤ n →
      1 ≤ acmMinMaxMultiplicity a b (x ^ n) ∧
      acmMinMaxMultiplicity a b (x ^ n) ≤ acmMinLength a b (x ^ n) ∧
      acmMinLength a b (x ^ n) ≤ C)
