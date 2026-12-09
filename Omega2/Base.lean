/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib

/-!
# Omega2.Base

ω(N) = 2 base case of Steuerwald: no odd perfect number of the form \(p^2 q\)
for distinct odd primes \(p, q\). The proof expands σ₁ multiplicatively and
uses the integer abundancy bound \(15\,σ(p^2 q) \le 26\,p^2 q\).
Existence of an odd perfect number in general remains open.
-/

open ArithmeticFunction
open scoped ArithmeticFunction.sigma

/-- σ₁ of `p ^ 2 * q` for distinct primes `p, q`. -/
theorem sigma_p2_q (p q : ℕ) (hp : Nat.Prime p) (hq : Nat.Prime q) (hpq : p ≠ q) :
    σ 1 (p ^ 2 * q) = (1 + p + p ^ 2) * (1 + q) := by
  have hcop : Nat.Coprime (p ^ 2) q :=
    Nat.Coprime.pow_left 2 ((Nat.coprime_primes hp hq).mpr hpq)
  have h2 : σ 1 (p ^ 2) = 1 + p + p ^ 2 := by
    rw [sigma_one_apply_prime_pow hp, Finset.sum_range_succ, Finset.sum_range_succ,
      Finset.sum_range_one]
    ring
  have h1 : σ 1 q = 1 + q := by
    have h := sigma_one_apply_prime_pow (i := 1) hq
    rw [pow_one] at h
    rw [h, Finset.sum_range_succ, Finset.sum_range_one]
    ring
  rw [isMultiplicative_sigma.map_mul_of_coprime hcop, h2, h1]

/-- Integer abundancy bound: `15 σ₁(p² q) ≤ 26 p² q` for distinct odd primes. -/
theorem abundancy_bound_nat (p q : ℕ) (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hpq : p ≠ q) (hodd : Odd p ∧ Odd q) :
    15 * σ 1 (p ^ 2 * q) ≤ 26 * (p ^ 2 * q) := by
  rw [sigma_p2_q p q hp hq hpq]
  have hp2 := hp.two_le
  have hq2 := hq.two_le
  obtain ⟨m, hm⟩ := hodd.1
  obtain ⟨n, hn⟩ := hodd.2
  rcases (show p = 3 ∨ 5 ≤ p by omega) with h3 | h5
  · subst h3
    have hq5 : 5 ≤ q := by omega
    obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le hq5
    nlinarith [Nat.zero_le b]
  · have hq3 : 3 ≤ q := by omega
    obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le h5
    obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le hq3
    nlinarith [Nat.zero_le a, Nat.zero_le b, Nat.zero_le (a * a), Nat.zero_le (a * b),
      Nat.zero_le (a * a * b)]

/-- Abundancy bound: \(I(p^2 q) \le 26/15 < 2\) for distinct odd primes. -/
theorem abundancy_bound (p q : ℕ) (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hpq : p ≠ q) (hodd : Odd p ∧ Odd q) :
    (σ 1 (p ^ 2 * q) : ℚ) / (p ^ 2 * q) ≤ 26 / 15 := by
  have hb := abundancy_bound_nat p q hp hq hpq hodd
  have hp0 : (0 : ℚ) < p := by exact_mod_cast hp.pos
  have hq0 : (0 : ℚ) < q := by exact_mod_cast hq.pos
  have hpos : (0 : ℚ) < (p : ℚ) ^ 2 * q := by positivity
  have hbq : (15 : ℚ) * (σ 1 (p ^ 2 * q) : ℚ) ≤ 26 * ((p : ℚ) ^ 2 * q) := by
    exact_mod_cast hb
  rw [div_le_iff₀ hpos]
  linarith

/-- No solutions to σ(p^{2} q) = 2 p^{2} q for distinct odd primes. -/
theorem no_odd_perfect_p2_q (p q : ℕ) (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hpq : p ≠ q) (hodd : Odd p ∧ Odd q) :
    σ 1 (p ^ 2 * q) ≠ 2 * (p ^ 2 * q) := by
  intro h
  have hb := abundancy_bound_nat p q hp hq hpq hodd
  rw [h] at hb
  have hpos : 0 < p ^ 2 * q := Nat.mul_pos (pow_pos hp.pos 2) hq.pos
  generalize p ^ 2 * q = N at hb hpos
  omega

