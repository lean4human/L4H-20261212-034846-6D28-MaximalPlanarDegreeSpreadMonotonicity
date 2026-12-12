import Mathlib

/-- A minor model assigns a nonempty connected branch set to each vertex of the
pattern and an edge between the branch sets for each edge of the pattern. -/
def degreeSpreadHasMinor {n m : ℕ} (G : SimpleGraph (Fin n))
    (adj : Fin m → Fin m → Prop) : Prop :=
  ∃ branch : Fin m → Set (Fin n),
    (∀ i, (G.induce (branch i)).Connected) ∧
    (∀ i j, i ≠ j → Disjoint (branch i) (branch j)) ∧
    ∀ i j, adj i j → ∃ u ∈ branch i, ∃ v ∈ branch j, G.Adj u v

/-- Wagner's characterization of finite planar graphs via the two forbidden minors. -/
def degreeSpreadIsPlanar {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ¬ degreeSpreadHasMinor G (fun i j : Fin 5 => i ≠ j) ∧
  ¬ degreeSpreadHasMinor G (fun i j : Fin 6 =>
    (i.val < 3 ∧ 3 ≤ j.val) ∨ (j.val < 3 ∧ 3 ≤ i.val))

def degreeSpreadIsMaximalPlanar {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  degreeSpreadIsPlanar G ∧
    ∀ H : SimpleGraph (Fin n), G ≤ H → degreeSpreadIsPlanar H → H = G

noncomputable def degreeSpreadVertexDegree {n : ℕ} (G : SimpleGraph (Fin n))
    (v : Fin n) : ℕ := by
  classical
  exact (Finset.univ.filter (G.Adj v)).card

/-- The maximum number of vertices in a window of `k + 1` consecutive degrees.
All degrees are less than `n`, so starts above `n` contribute zero. -/
noncomputable def degreeSpread {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) : ℕ := by
  classical
  exact (Finset.range (n + 1)).sup (fun p =>
    (Finset.univ.filter fun v : Fin n =>
      p ≤ degreeSpreadVertexDegree G v ∧ degreeSpreadVertexDegree G v ≤ p + k).card)

def maximalPlanarSpreadValues (n δ k : ℕ) : Set ℕ :=
  {s | ∃ G : SimpleGraph (Fin n),
    degreeSpreadIsMaximalPlanar G ∧
    IsLeast (Set.range (degreeSpreadVertexDegree G)) δ ∧
    degreeSpread G k = s}

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ,
    (maximalPlanarSpreadValues n 3 k).Nonempty →
    (maximalPlanarSpreadValues n 4 k).Nonempty →
    (maximalPlanarSpreadValues n 5 k).Nonempty →
    ∃ m3 m4 m5 : ℕ,
      IsLeast (maximalPlanarSpreadValues n 3 k) m3 ∧
      IsLeast (maximalPlanarSpreadValues n 4 k) m4 ∧
      IsLeast (maximalPlanarSpreadValues n 5 k) m5 ∧
      m3 ≤ m4 ∧ m4 ≤ m5
