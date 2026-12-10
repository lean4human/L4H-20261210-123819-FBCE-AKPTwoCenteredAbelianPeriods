-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.TwoCenteredAbelianPeriods

private theorem akpNoTwoLengthWitness (k : ℕ) (hk : 1 ≤ k) :
    ¬ akpTwoLengthWitness k := by
  unfold akpTwoLengthWitness
  rintro ⟨r, w, l₁, l₂, _, _, hcentered, hnonperiodic⟩
  have h :
      ∀ i : ℤ,
        D5.S1.Words.TwoCenteredAbelianPeriods.CentralAbelianPower w k l₁ i ∨
          D5.S1.Words.TwoCenteredAbelianPeriods.CentralAbelianPower w k l₂ i := by
    simpa only [akpCenteredAbelianPower,
      D5.S1.Words.TwoCenteredAbelianPeriods.CentralAbelianPower,
      D5.S1.Words.AbelianBorders.AbelianBorderQuestionDefs.letterCount] using hcentered
  have rigidity := D5.S1.Words.TwoCenteredAbelianPeriods.result
  unfold D5.S1.Words.TwoCenteredAbelianPeriods.claim at rigidity
  have hp := rigidity k hk r w l₁ l₂ h
  apply hnonperiodic
  simpa only [akpOrdinaryPeriodic, D5.S1.Words.TwoCenteredAbelianPeriods.Periodic] using hp

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  unfold wishpool_target_prop
  intro h
  exact akpNoTwoLengthWitness 1 (by decide) (h 1 (by decide))
