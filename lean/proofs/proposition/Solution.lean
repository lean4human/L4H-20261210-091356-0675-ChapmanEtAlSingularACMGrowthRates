-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Factorization.ArithmeticalCongruence.GrowthRates

open D5.S3.Factorization.ArithmeticalCongruence

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro a b x ha hb hidem hd hx
  have hxUpstream : Coordinates.Nonunit a b x := hx
  obtain ⟨hsupport, hlocal, hglobal⟩ :=
    GrowthRates.three_growth_rates ha hb hidem hd hxUpstream
  refine ⟨hsupport, ?_, ?_⟩
  · intro hq
    obtain ⟨C, E, hC, hE, hbound⟩ := hlocal hq
    exact ⟨C, E, 1, hC, hE, Nat.one_pos, fun n hn =>
      hbound n (lt_of_lt_of_le Nat.one_pos hn)⟩
  · intro hq
    obtain ⟨C, hC, hbound⟩ := hglobal hq
    refine ⟨C, 1, hC, Nat.one_pos, ?_⟩
    intro n hn
    have hnPositive : 0 < n := lt_of_lt_of_le Nat.one_pos hn
    have hpower : Coordinates.Nonunit a b (x ^ n) := by
      obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hnPositive.ne'
      clear hn hnPositive
      induction k with
      | zero => simpa using hxUpstream
      | succ k ih =>
        rw [pow_succ]
        exact ⟨one_lt_mul'' ih.1 hxUpstream.1, (ih.2.mul hxUpstream.2).trans hidem⟩
    exact hbound (x ^ n) hpower
