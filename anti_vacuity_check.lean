import Master_EM_W3_Theorem

/-! Independent Non-Vacuity Harness for all 24 Public Theorems of Master_EM_W3_Theorem.lean -/

example : dcRadialPoly 5 4 = 0 := theorem_1a_radial_horizon_vanishing_and_nonzero_bulk.1 5 4 (by decide)
example : dcGxPoly 3 2 (f0Poly 3 2 * 5) + dcGpPoly 3 2 (f0Poly 3 2 * 5) + dcPpPoly 3 2 (f0Poly 3 2 * 5) =
    2 * (f0Poly 3 2 * (-288 * 3 + 960 * 2) * (1 - f0Poly 3 2 * 5)
         + (36 * 3 - 96 * 2) * (2 - 3 * 3 + 4 * 2) * f0Poly 3 2 * 5) :=
  (theorem_1b_all_orders_rn_total_derivative_identity 3 2 5).1.symm
example : 0 < 160 * (-7 : Int) ∨ 0 < (-160) * (-7 : Int) :=
  theorem_1c_schwarzschild_photon_sphere_birefringence.2.2.2.2 (-7) (by decide)
example : dcGpHom 4 1 4 + dcPpHom 4 1 = -dcGxHom 4 1 4 :=
  theorem_1d_extremal_rn_photon_sphere_trace_opposition.2.2.2
example : (54 * (0 : Int) ≤ 0 ∧ -45 * (0 : Int) ≤ 0) :=
  (theorem_2a_decoupled_graviton_cone_collapse 0).2 rfl
example : M11 5 11 (-13) 3 5 + M22 7 11 (-13) 3 5 = -32 * (5 + 7) * 5 :=
  theorem_2b_hybrid_trace_invariance 5 7 11 (-13) 3 5
example : M11 10 8 4 3 5 ≤ 0 ∧ M22 10 8 4 3 5 ≤ 0 ∧
    0 ≤ M11 10 8 4 3 5 * M22 10 8 4 3 5 - M12 8 4 * M12 8 4 :=
  (theorem_2c_hybrid_cone_exact_equivalence 10 10 8 4).1 (by unfold InCphHyb; omega) 3 4 5 (by decide) (by decide)
example : InCph0 3 6 8 :=
  (theorem_2d_exact_reduction_to_track_a3 3 6 8).1 (by unfold InCphHyb; omega)
example : ∃ a1 a2 A3 B3 : Int, 0 ≤ a1 ∧ 0 ≤ a2 ∧ 0 < B3 ∧ InCphHyb a1 a2 A3 B3 ∧ ¬ InCWGCW3 a1 a2 A3 B3 :=
  theorem_3a_two_sided_obstruction_pos_B3
example : ∃ a1 a2 A3 B3 : Int, 0 ≤ a1 ∧ 0 ≤ a2 ∧ B3 < 0 ∧ InCphHyb a1 a2 A3 B3 ∧ ¬ InCWGCW3 a1 a2 A3 B3 :=
  theorem_3b_two_sided_obstruction_neg_B3
example : 0 ≤ W84 169 200 100 112 3 5 :=
  theorem_3c_sharp_restoration_pos_B3 169 200 100 112 (by omega) (by omega) (by omega) (by decide)
    (by unfold InCphHyb; omega) 3 5 (by omega) (by omega) (by omega)
example : 0 ≤ W84 1500 100 100 (-827) 1 5 :=
  theorem_3d_sharp_restoration_neg_B3 1500 100 100 (-827) (by omega) (by omega) (by omega)
    (Or.inr (by decide)) (by unfold InCphHyb; omega) 1 5 (by omega) (by omega) (by omega)
example : 0 ≤ W84 100 10 50 (-80) 1 4 :=
  theorem_3e_unified_rational_master_inclusion 100 10 50 (-80) (by omega) (by omega) (by omega) (by omega)
    (by unfold InCphHyb; omega) 1 4 (by omega) (by omega) (by omega)
example : ∃ a1' a2' A3' B3' : Int, a1' = 48 * 169 ∧ B3' = 48 * 113 ∧ 0 ≤ a1' ∧ 0 ≤ a2' ∧
    InCphHyb a1' a2' A3' B3' ∧ ¬ InCWGCW3 a1' a2' A3' B3' :=
  theorem_3f_sharpness_necessity_pos_B3 169 113 (by omega) (by omega) (by decide)
example : ∃ a1' a2' A3' B3' : Int, a2' = 48 * 100 ∧ B3' = 48 * (-828) ∧ 0 ≤ a1' ∧ 0 ≤ a2' ∧
    InCphHyb a1' a2' A3' B3' ∧ ¬ InCWGCW3 a1' a2' A3' B3' :=
  theorem_3g_sharpness_necessity_neg_B3 100 (-828) (by omega) (by omega) (by decide) (by decide)
example : 3 * 10000 * 10000 < 17321 * 17321 := theorem_4a_sqrt_rational_upper_bounds.1
example : ((80 : Int) * 17321) * 710037 * 3258 * (1 * 1 * 1) < 10000 * 100000 * 1000 * (15 * 15 * 15) :=
  theorem_4b_schwarzschild_w3_unresolvability 0 (-710037) 710037 15 1 3258 1000
    (by unfold InCEMZL10; omega) (by decide) (by decide) (by decide) (by decide) (by decide)
example : ((54 : Int) * 14143) * 710037 * 3179 * (1 * 1 * 1) < 10000 * 100000 * 1000 * (12 * 12 * 12) :=
  theorem_4c_extrn_graviton_w3_unresolvability 0 710037 710037 12 1 3179 1000
    (by unfold InCEMZL10; omega) (by decide) (by decide) (by decide) (by decide) (by decide)
example : ((27 : Int) * 14143) * 710037 * 2996 * (1 * 1 * 1) < 10000 * 100000 * 1000 * (10 * 10 * 10) :=
  theorem_4d_extrn_hybrid_w3_unresolvability 0 (-710037) 710037 10 1 2996 1000
    (by unfold InCEMZL10; omega) (by decide) (by decide) (by decide) (by decide) (by decide)
example : InCEMZL10 0 0 := theorem_5a_control1_type_II_superstring.1
example : InCWGCW3 3 3 8 0 := theorem_5b_control2_heterotic_kk_graviphoton.2.2.2
example : InCEMZL10 0 16667 := theorem_5c_control3_bosonic_string_klt.2.1
example : InCEMZL10 (-5) 3 := theorem_5d_control4_one_loop_charged_matter.2.2.1
example : InCEMZL10 0 0 ∧ InCEMZL10 5000 0 ∧ InCEMZL10 0 16667 ∧ InCEMZL10 (-5) 3 :=
  theorem_master_em_w3_charter.2.2.2.2.2.2.2
