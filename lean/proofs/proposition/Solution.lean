-- trureturing-ref: 150fa8326d7ceb83d193426db10090878718f520
import Target
import D5.S3.Quantum.Measurement.DetectorSensorDickeOptimality

open D5.S3.Quantum.Entanglement.TriangleIndependentSourceNoise (LocalPOVM)
open D5.S3.Quantum.Measurement.DetectorSensorDickeOptimality
  (cstar d result dicke_normalized global_success_upper_bound)
open scoped ComplexOrder

private def upstreamPOVM {n : ℕ} (M : DetectorPOVM n) :
    LocalPOVM (DetectorWord n) (Fin n) :=
  ⟨M.effect, M.positive, M.complete⟩

private def targetPOVM {n : ℕ} (M : LocalPOVM (DetectorWord n) (Fin n)) :
    DetectorPOVM n :=
  ⟨M.effect, M.positive, M.complete⟩

private theorem detectorPOVMNonempty {n : ℕ} (i : Fin n) : Nonempty (DetectorPOVM n) := by
  classical
  refine ⟨⟨fun j => if j = i then 1 else 0, ?_, ?_⟩⟩
  · intro j
    split_ifs
    · exact Matrix.PosSemidef.one
    · exact Matrix.PosSemidef.zero
  · simp

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn θ hθ l hl hmin φ hφ ψ hψ
  let : Nonempty (DetectorPOVM n) := detectorPOVMNonempty ⟨0, by omega⟩
  have hφnorm : ∑ x, Complex.normSq (φ x) = 1 := dicke_normalized l hl φ hφ
  have hbounded : BddAbove (Set.range (detectorSuccess θ φ)) := by
    refine ⟨d n (cstar n θ) ^ 2, ?_⟩
    rintro _ ⟨M, rfl⟩
    exact global_success_upper_bound n hn θ hθ φ hφnorm (upstreamPOVM M)
  have hsup : (⨆ M : DetectorPOVM n, detectorSuccess θ ψ M) ≤
      ⨆ M : DetectorPOVM n, detectorSuccess θ φ M := by
    apply ciSup_le
    intro M
    obtain ⟨M', hM'⟩ := result n hn θ hθ l hl hmin φ hφ ψ hψ (upstreamPOVM M)
    exact le_ciSup_of_le hbounded (targetPOVM M') hM'
  exact sub_le_sub_left hsup 1
