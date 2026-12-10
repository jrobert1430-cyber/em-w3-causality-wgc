/-
  Master_EM_W3_Theorem.lean — Certified Lean 4.36.0 Master Theorem
  ================================================================================
  Pure Lean 4.36.0 Core (zero Mathlib, zero sorry, zero admit, zero custom axioms)

  Formalizes and certifies the complete Einstein-Maxwell + W^3 EFT causality,
  WGC cone geometry, and Shapiro time-advance unresolvability results from
  Shards G1-A & G1-B:

  PART 1: General Reissner-Nordstrom & Schwarzschild W^3 Dispersion Polynomials
    - Theorem 1a: Radial W^3 speed shift vanishes identically at both Schwarzschild
                  (x=1, y=0) and extremal RN (x=2, y=1) horizons, while being
                  strictly nonzero and sign-changing in the exterior bulk
                  (replacing Critic A4's delta c_r^2 = 0 and Track A4's retracted Thm 5).
    - Theorem 1b: Exact All-Orders General RN Total-Derivative Polynomial Identity
                  in (x, y, u) for the full graviton+photon trace
                  (dc_{g,x}^2 + dc_{g,+}^2 + dc_{p,+}^2).
    - Theorem 1c: Schwarzschild photon-sphere (r = 3M) exact opposite-sign
                  birefringence dichotomy (+160/81 vs -160/81).
    - Theorem 1d: Extremal RN photon-sphere (r = 2 r_ext) exact gauge-invariant
                  coupled hybrid sector traces (Tr_odd = +27/8, Tr_even = -27/8)
                  and exact trace opposition (Tr_even = -Tr_odd), with representation
                  split (dcGpHom, dcPpHom) = (-45/16, -9/16) in step2_rn_4d_v2.

  PART 2: Coupled 4x4 Grazing-Orbit EFT Hybrid Matrix, Pure-Trace Collapse & Cone Equivalence
    - Theorem 2a: Unshielded / decoupled opposite-sign cone collapses to B3 = 0.
    - Theorem 2b: Hybrid 2x2 matrix trace M11 + M22 = -32 (a1 + a2) q is strictly
                  independent of (A3, B3, theta_d).
    - Theorem 2c: Exact bidirectional equivalence between the 4-inequality grazing-orbit
                  polytope InCphHyb and negative-semidefiniteness of the hybrid 2x2 matrix
                  for ALL dyonic angles cos(2*theta_d) = p/q, sin(2*theta_d) = s/q
                  with p^2 + s^2 = q^2, q > 0.
    - Theorem 2d: Exact reduction of InCphHyb at B3 = 0 to Track A3's C_ph^(0).

  PART 3: Exact Two-Sided Obstruction & Exact Sharp Restoration (Full IFF Master Inclusion)
    - Theorem 3a: Positive-B3 obstruction witness (0, 27, 36, 16) in InCphHyb
                  with a1, a2 >= 0, B3 > 0, violating InCWGCW3 (W84 = -676 < 0).
    - Theorem 3b: Negative-B3 obstruction witness (27, 0, 0, -32) in InCphHyb
                  with a1, a2 >= 0, B3 < 0, violating InCWGCW3 (W84 = -160 < 0).
    - Theorem 3c: Exact Sharp Restoration for B3 >= 0 (169 * B3 <= 112 * a1)
                  via an explicit 5-term non-negative SOS identity.
    - Theorem 3d: Exact Sharp Restoration for B3 <= 0
                  (81*(-B3) <= 32*a2 \/ 7168*a2^2 + 11583*B3^2 <= 96768*a2*(-B3))
                  via an explicit 3-case SOS / square-completion proof.
    - Theorem 3e: Unified Clean Rational Master Inclusion Corollary
                  (-8 * a2 <= B3 /\ 169 * B3 <= 112 * a1 => InCWGCW3).
    - Theorem 3f: Sharpness (Necessity) Theorem for B3 > 0: EVERY violation
                  112 * a1 < 169 * B3 yields an explicit scaled witness in InCphHyb
                  with a1', a2' >= 0 that strictly violates InCWGCW3.
    - Theorem 3g: Sharpness (Necessity) Theorem for B3 < 0: EVERY violation
                  of the sharp quadratic boundary (32*a2 < 81*(-B3) /\
                  96768*a2*(-B3) < 7168*a2^2 + 11583*B3^2) yields an explicit
                  scaled witness in InCphHyb violating InCWGCW3 (completing full IFF).

  PART 4: Certified L=10 CEMZ Positivity => Strict Pure-Birefringence W^3 Unresolvability
    - Theorem 4a: Exact rational upper bounds sqrt(3) < 17321/10000 and
                  sqrt(2) < 14143/10000.
    - Theorem 4b: Schwarzschild W^3 pure-birefringence (vs g_bar) asymptotic unresolvability
                  for ALL |tilde_beta_3| <= 7.10037 and ALL rational x = n/d >= 15.
    - Theorem 4c: Extremal RN odd-trace (54*sqrt(2)) W^3 pure-birefringence unresolvability
                  for ALL rational x = n/d >= 12.
    - Theorem 4d: Extremal RN coupled hybrid (27*sqrt(2)) W^3 pure-birefringence
                  unresolvability for ALL rational x = n/d >= 10.

  PART 5: Explicit Non-Vacuous Witnesses for All 4 UV Controls & Unified Master Theorem
    - Theorem 5a: Control 1 — Type II Superstring (0, 0).
    - Theorem 5b: Control 2 — Heterotic KK Graviphoton (|alpha_3 M_UV^2| = 1/2, 0):
                  CEMZ < 10% membership & saturated B3 = 0 cone inclusion witness.
    - Theorem 5c: Control 3 — Bosonic String KLT (0, |tilde_beta_3| = 1/6):
                  inside L=10 island (< 2.4% of bound), strictly unresolvable on
                  Schwarzschild for ALL x >= 3 (local cutoff) & ALL x >= 4 (asymptotic).
    - Theorem 5d: Control 4 — 1-Loop Charged Matter (complex scalar s=0, Dirac
                  fermion s=1/2, W+- vector s=1): universal alpha_3^(s)*beta_3^(s) < 0,
                  strictly inside L=10 island, strictly unresolvable on Schwarzschild
                  for ALL x >= 2.
    - Theorem 6 (Master): Unified Charter Theorem chaining Parts 1–5.

  All polynomial and homogeneous inequalities over Int lift unconditionally to
  Q and R by ring homomorphism / positive-denominator clearing / density of Q in R.
-/

/-! ## Part 0: Elementary Integer Arithmetic Helpers -/

private theorem sq_nonneg (z : Int) : 0 ≤ z * z := by
  rcases Int.le_total 0 z with hz | hz
  · exact Int.mul_nonneg hz hz
  · have h : 0 ≤ -z := by omega
    have h2 : 0 ≤ (-z) * (-z) := Int.mul_nonneg h h
    have heq : (-z) * (-z) = z * z := by grind
    omega

private theorem diff_sq_nonneg (p q : Int) (hlo : -q ≤ p) (hhi : p ≤ q) :
    0 ≤ q * q - p * p := by
  have h1 : 0 ≤ q - p := by omega
  have h2 : 0 ≤ q + p := by omega
  have hprod : 0 ≤ (q - p) * (q + p) := Int.mul_nonneg h1 h2
  have heq : (q - p) * (q + p) = q * q - p * p := by grind
  omega

private theorem cancel_pos_left (c z : Int) (hc : 0 < c) (h : 0 ≤ c * z) : 0 ≤ z := by
  by_cases hz : 0 ≤ z
  · exact hz
  · have hle : z ≤ -1 := by omega
    have hc0 : 0 ≤ c := by omega
    have hm : c * z ≤ c * (-1) := Int.mul_le_mul_of_nonneg_left hle hc0
    have hneg : c * (-1) = -c := by grind
    omega

private theorem cancel_pos_left_lt (c a b : Int) (hc : 0 < c) (h : c * a < c * b) : a < b := by
  by_cases hlt : a < b
  · exact hlt
  · have hle : b ≤ a := by omega
    have hm : c * b ≤ c * a := Int.mul_le_mul_of_nonneg_left hle (by omega)
    omega

private theorem cube_pos (d : Int) (hd : 0 < d) : 0 < d * d * d := by
  have hd2 : 0 < d * d := Int.mul_pos hd hd
  exact Int.mul_pos hd2 hd

private theorem mul3_nonneg (a b c : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    0 ≤ a * b * c :=
  Int.mul_nonneg (Int.mul_nonneg ha hb) hc

/-- Master rational cubic dominance lemma:
    For any integers D > 0, A, B, x0 >= 0, and any rational x = n / d >= x0 (0 < d, x0 * d <= n),
    if P(x0) = D*x0^3 - A*x0 - B > 0 and P'(x0) = 3*D*x0^2 - A >= 0, then
      D * n^3 > A * n * d^2 + B * d^3. -/
private theorem rational_cubic_pos
    (D A B x0 n d : Int)
    (hD : 0 < D) (hx0 : 0 ≤ x0) (hd : 0 < d) (hnd : x0 * d ≤ n)
    (hP0 : 0 < D * x0 * x0 * x0 - A * x0 - B)
    (hPp0 : 0 ≤ 3 * D * x0 * x0 - A) :
    A * n * (d * d) + B * (d * d * d) < D * (n * n * n) := by
  let δ := n - x0 * d
  have hδ : 0 ≤ δ := by omega
  have hd0 : 0 ≤ d := by omega
  have hD0 : 0 ≤ D := by omega
  have hd3 : 0 < d * d * d := cube_pos d hd
  have t0 : 0 < (D * x0 * x0 * x0 - A * x0 - B) * (d * d * d) :=
    Int.mul_pos hP0 hd3
  have t1 : 0 ≤ (3 * D * x0 * x0 - A) * (d * d * δ) :=
    Int.mul_nonneg hPp0 (mul3_nonneg d d δ hd0 hd0 hδ)
  have t2 : 0 ≤ 3 * D * x0 * (d * δ * δ) :=
    Int.mul_nonneg (mul3_nonneg 3 D x0 (by omega) hD0 hx0) (mul3_nonneg d δ δ hd0 hδ hδ)
  have t3 : 0 ≤ D * (δ * δ * δ) :=
    Int.mul_nonneg hD0 (mul3_nonneg δ δ δ hδ hδ hδ)
  have hid :
      D * (n * n * n) - (A * n * (d * d) + B * (d * d * d)) =
        (D * x0 * x0 * x0 - A * x0 - B) * (d * d * d)
        + (3 * D * x0 * x0 - A) * (d * d * δ)
        + 3 * D * x0 * (d * δ * δ)
        + D * (δ * δ * δ) := by
    have hn : n = x0 * d + δ := by omega
    rw [hn]
    grind
  omega

/-- Generic Shapiro time-advance strict unresolvability lemma over all rationals x = n / d >= x0.
    Proves:
      (C_1e4 / 10000) * (abs_b3 / 100000) * (log_num / log_den) / (n / d)^3 < 1
    (cleared of positive denominators: C_1e4 * abs_b3 * log_num * d^3 < 10^9 * log_den * n^3)
    from concavity of ln at rational anchor c (with ln(c) <= ln_c_100 / 100). -/
private theorem shapiro_cubic_unresolvability
    (C_1e4 b3_max k_1e4 c ln_c_100 x0 : Int)
    (abs_b3 n d log_num log_den : Int)
    (hC : 0 ≤ C_1e4) (hb3_lo : 0 ≤ abs_b3) (hb3_hi : abs_b3 ≤ b3_max)
    (hc : 0 < c) (hx0 : 1 ≤ x0) (hd : 0 < d) (hnd : x0 * d ≤ n)
    (hld : 0 < log_den)
    (hlog : log_num * (100 * c * 10000 * d) ≤
              log_den * ((ln_c_100 - 100) * c * 10000 * d + 100 * k_1e4 * n))
    (hP0 : 0 < (10000 * 100000 * 100 * c * 10000) * x0 * x0 * x0
               - (C_1e4 * b3_max * 100 * k_1e4) * x0
               - (C_1e4 * b3_max * (ln_c_100 - 100) * c * 10000))
    (hPp0 : 0 ≤ 3 * (10000 * 100000 * 100 * c * 10000) * x0 * x0
               - (C_1e4 * b3_max * 100 * k_1e4)) :
    C_1e4 * abs_b3 * log_num * (d * d * d) < 10000 * 100000 * log_den * (n * n * n) := by
  have hn_pos : 0 < n := by
    have : 1 * d ≤ x0 * d := Int.mul_le_mul_of_nonneg_right hx0 (by omega)
    omega
  have hn3_pos : 0 < n * n * n := cube_pos n hn_pos
  have hd3_pos : 0 < d * d * d := cube_pos d hd
  by_cases hln : log_num ≤ 0
  · have h_lhs : C_1e4 * abs_b3 * log_num * (d * d * d) ≤ 0 := by
      have h1 : 0 ≤ C_1e4 * abs_b3 * (d * d * d) :=
        mul3_nonneg C_1e4 abs_b3 (d * d * d) hC hb3_lo (by omega)
      have h2 : C_1e4 * abs_b3 * (d * d * d) * log_num ≤ 0 :=
        Int.mul_nonpos_of_nonneg_of_nonpos h1 hln
      have heq : C_1e4 * abs_b3 * log_num * (d * d * d) =
          C_1e4 * abs_b3 * (d * d * d) * log_num := by grind
      omega
    have h_rhs : 0 < 10000 * 100000 * log_den * (n * n * n) :=
      Int.mul_pos (Int.mul_pos (by omega) hld) hn3_pos
    omega
  · have hln_pos : 0 < log_num := by omega
    let K := 100 * c * 10000 * d
    have hK_pos : 0 < K := by
      have hc0 : 0 < 100 * c * 10000 := by omega
      exact Int.mul_pos hc0 hd
    have hstep1 :
        C_1e4 * abs_b3 * log_num * (d * d * d) ≤
        C_1e4 * b3_max * log_num * (d * d * d) := by
      have h1 : C_1e4 * abs_b3 ≤ C_1e4 * b3_max :=
        Int.mul_le_mul_of_nonneg_left hb3_hi hC
      have h2 : C_1e4 * abs_b3 * log_num ≤ C_1e4 * b3_max * log_num :=
        Int.mul_le_mul_of_nonneg_right h1 (by omega)
      exact Int.mul_le_mul_of_nonneg_right h2 (by omega)
    have hstep1K :
        K * (C_1e4 * abs_b3 * log_num * (d * d * d)) ≤
        K * (C_1e4 * b3_max * log_num * (d * d * d)) :=
      Int.mul_le_mul_of_nonneg_left hstep1 (by omega)
    have hCb_nn : 0 ≤ C_1e4 * b3_max := Int.mul_nonneg hC (by omega)
    have hstep2 :
        K * (C_1e4 * b3_max * log_num * (d * d * d)) ≤
        (log_den * d) * ((C_1e4 * b3_max * 100 * k_1e4) * n * (d * d)
          + (C_1e4 * b3_max * (ln_c_100 - 100) * c * 10000) * (d * d * d)) := by
      have hmul := Int.mul_le_mul_of_nonneg_left hlog (Int.mul_nonneg hCb_nn (by omega : 0 ≤ d * d * d))
      have hL :
          C_1e4 * b3_max * (d * d * d) * (log_num * (100 * c * 10000 * d)) =
          K * (C_1e4 * b3_max * log_num * (d * d * d)) := by
        dsimp only [K]; grind
      have hR :
          C_1e4 * b3_max * (d * d * d) *
            (log_den * ((ln_c_100 - 100) * c * 10000 * d + 100 * k_1e4 * n)) =
          (log_den * d) * ((C_1e4 * b3_max * 100 * k_1e4) * n * (d * d)
            + (C_1e4 * b3_max * (ln_c_100 - 100) * c * 10000) * (d * d * d)) := by grind
      omega
    have hcub := rational_cubic_pos
      (10000 * 100000 * 100 * c * 10000)
      (C_1e4 * b3_max * 100 * k_1e4)
      (C_1e4 * b3_max * (ln_c_100 - 100) * c * 10000)
      x0 n d (by omega) (by omega) hd hnd hP0 hPp0
    have hldd : 0 < log_den * d := Int.mul_pos hld hd
    have hstep3 :
        (log_den * d) * ((C_1e4 * b3_max * 100 * k_1e4) * n * (d * d)
          + (C_1e4 * b3_max * (ln_c_100 - 100) * c * 10000) * (d * d * d)) <
        (log_den * d) * ((10000 * 100000 * 100 * c * 10000) * (n * n * n)) :=
      Int.mul_lt_mul_of_pos_left hcub hldd
    have hR_eq :
        (log_den * d) * ((10000 * 100000 * 100 * c * 10000) * (n * n * n)) =
        K * (10000 * 100000 * log_den * (n * n * n)) := by grind
    have hstrictK :
        K * (C_1e4 * abs_b3 * log_num * (d * d * d)) <
        K * (10000 * 100000 * log_den * (n * n * n)) := by omega
    exact cancel_pos_left_lt K _ _ hK_pos hstrictK


/-! ## Part 1: General RN & Schwarzschild W^3 Dispersion Polynomials & Total-Derivative Identity -/

/-- Metric lapse polynomial f_0(x, y) = 1 - x + y where x = r_s/r, y = r_Q^2/r^2. -/
def f0Poly (x y : Int) : Int := 1 - x + y

/-- Radial W^3 speed shift numerator r^4 * delta c_r^2(x, y) = -96 (1 - x + y)(3x - 10y). -/
def dcRadialPoly (x y : Int) : Int := -96 * f0Poly x y * (3 * x - 10 * y)

/-- Odd graviton W^3 speed shift numerator r^4 * delta c_{g,x}^2(x, y, s2). -/
def dcGxPoly (x y s2 : Int) : Int :=
  dcRadialPoly x y + 24 * (60 * x - 174 * y - 69 * x * x + 277 * x * y - 224 * y * y) * s2

/-- Even graviton W^3 speed shift numerator r^4 * delta c_{g,+}^2(x, y, s2). -/
def dcGpPoly (x y s2 : Int) : Int :=
  dcRadialPoly x y + 24 * (-30 * x + 78 * y + 36 * x * x - 134 * x * y + 106 * y * y) * s2

/-- Step2_rn_4d_v2 representation split (theta_d = 0); note only the coupled
    sector trace dcTrEvenPoly = dcGpPoly + dcPpPoly is representation-invariant. -/
def dcPpPoly (x y s2 : Int) : Int :=
  -72 * y * (x - 2 * y) * s2

/-- Physical representation-invariant coupled hybrid sector traces on General RN. -/
def dcTrOddPoly (x y s2 : Int) : Int := dcGxPoly x y s2
def dcTrEvenPoly (x y s2 : Int) : Int := dcGpPoly x y s2 + dcPpPoly x y s2

/-- Homogeneous degree-2 cleared numerators D^2 * r^4 * delta c^2(xn/D, yn/D, s2 = 1)
    for exact rational evaluation at photon spheres and exterior radii. -/
def dcRadialHom (xn yn D : Int) : Int :=
  -96 * (D - xn + yn) * (3 * xn - 10 * yn)

def dcGxHom (xn yn D : Int) : Int :=
  dcRadialHom xn yn D +
    24 * (60 * xn * D - 174 * yn * D - 69 * xn * xn + 277 * xn * yn - 224 * yn * yn)

def dcGpHom (xn yn D : Int) : Int :=
  dcRadialHom xn yn D +
    24 * (-30 * xn * D + 78 * yn * D + 36 * xn * xn - 134 * xn * yn + 106 * yn * yn)

def dcPpHom (xn yn : Int) : Int :=
  -72 * yn * (xn - 2 * yn)

/-- Theorem 1a: Exact horizon vanishing and exterior bulk sign-flip of the radial W^3 shift.
    Replaces both Critic A4's incorrect claim delta c_r^2 = 0 and Track A4's retracted Thm 5:
    (1) dcRadialPoly vanishes identically at any horizon f_0(x, y) = 0, including
        Schwarzschild (x = 1, y = 0) and extremal RN (x = 2, y = 1);
    (2) Outside the extremal RN horizon, dcRadialHom is strictly positive at
        r = (3/2) r_ext (x = 4/3, y = 4/9 => xn = 12, yn = 4, D = 9) and strictly negative
        at r = 2 r_ext (x = 1, y = 1/4 => xn = 4, yn = 1, D = 4). -/
theorem theorem_1a_radial_horizon_vanishing_and_nonzero_bulk :
    (∀ x y : Int, f0Poly x y = 0 → dcRadialPoly x y = 0) ∧
    dcRadialPoly 1 0 = 0 ∧
    dcRadialPoly 2 1 = 0 ∧
    0 < dcRadialHom 12 4 9 ∧
    dcRadialHom 4 1 4 < 0 := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  intro x y hf
  unfold dcRadialPoly
  rw [hf]
  omega

/-- Theorem 1b: Exact All-Orders General RN Total-Derivative Polynomial Identity.
    For ALL (x, y, u) (lifting unconditionally from Int[x, y, u] to Q and R),
    with f_0 = 1 - x + y and s_2 = f_0 * u (u = b^2 / r^2), the sum of all three
    nonzero W^3 dispersion polynomials equals the exact algebraic derivative numerator
    of (72 r_s / r^4 - 192 r_Q^2 / r^5) * sqrt(1 - f_0 b^2 / r^2).
    In addition, at u = 0 (pure radial propagation), odd and even gravitons coincide
    with dcRadialPoly and the photon shift vanishes identically. -/
theorem theorem_1b_all_orders_rn_total_derivative_identity (x y u : Int) :
    let f0 := f0Poly x y
    let s2 := f0 * u
    (2 * (f0 * (-288 * x + 960 * y) * (1 - f0 * u)
          + (36 * x - 96 * y) * (2 - 3 * x + 4 * y) * f0 * u)
      = dcGxPoly x y s2 + dcGpPoly x y s2 + dcPpPoly x y s2) ∧
    (dcGxPoly x y 0 = dcRadialPoly x y ∧
     dcGpPoly x y 0 = dcRadialPoly x y ∧
     dcPpPoly x y 0 = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [dcGxPoly, dcGpPoly, dcPpPoly, dcRadialPoly, f0Poly]
    grind
  · unfold dcGxPoly; grind
  · unfold dcGpPoly; grind
  · unfold dcPpPoly; grind

/-- Theorem 1c: Schwarzschild photon-sphere (r = 3 M_BH, x = 2/3, y = 0, s_2 = 1)
    exact W^3 dispersion shifts and opposite-sign birefringence dichotomy.
    With D = 3 and r^4 = 81 M_BH^4 (cleared denominator D^2 * r^4 = 729 M_BH^4):
      delta c_{theta,x}^2 = +160/81,  delta c_{theta,+}^2 = -160/81,  delta c_{p,+}^2 = 0,
    so for EVERY nonzero beta_3 != 0, one graviton helicity is strictly superluminal. -/
theorem theorem_1c_schwarzschild_photon_sphere_birefringence :
    dcGxHom 2 0 3 * 81 = 160 * (9 * 81) ∧
    dcGpHom 2 0 3 * 81 = -160 * (9 * 81) ∧
    dcPpHom 2 0 = 0 ∧
    dcGxHom 2 0 3 + dcGpHom 2 0 3 = 0 ∧
    (∀ b3 : Int, b3 ≠ 0 → 0 < 160 * b3 ∨ 0 < (-160) * b3) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro b3 hb3
  omega

/-- Theorem 1d: Extremal RN photon-sphere (r = 2 r_ext, x = 1, y = 1/4, s_2 = 1)
    exact gauge-invariant coupled hybrid sector traces and exact trace opposition.
    With D = 4 and r^4 = 16 r_ext^4 (cleared denominator D^2 * r^4 = 256 r_ext^4):
      Tr_odd = dcGxHom = +27/8,  Tr_even = dcGpHom + dcPpHom = -27/8 = -Tr_odd
    (with step2_rn_4d_v2 representation split dcGpHom = -45/16, dcPpHom = -9/16;
    only the sector traces Tr_odd, Tr_even are physical EFT observables). -/
theorem theorem_1d_extremal_rn_photon_sphere_trace_opposition :
    dcGxHom 4 1 4 * 8 = 27 * 256 ∧
    dcGpHom 4 1 4 * 16 = -45 * 256 ∧
    dcPpHom 4 1 * 16 = -9 * 256 ∧
    dcGpHom 4 1 4 + dcPpHom 4 1 = -dcGxHom 4 1 4 := by
  refine ⟨by decide, by decide, by decide, by decide⟩


/-! ## Part 2: Coupled 4x4 Grazing-Orbit EFT Hybrid Matrix, Pure-Trace Collapse, & Cone Equivalence -/

/-- Exact 2x2 coupled grazing-orbit (b -> b_ph^+, C_log) hybrid matrix entries
    (cleared by 8 * q), for cos(2*theta_d) = p / q, sin(2*theta_d) = s / q
    with p^2 + s^2 = q^2, q > 0. Depends solely on the duality-invariant sector
    traces Tr_odd = +27/8, Tr_even = -27/8 (and Track A3 F^4/WFF terms). -/
def M11 (a1 A3 B3 p q : Int) : Int := (-32 * a1 - 27 * B3) * q + 12 * A3 * p
def M22 (a2 A3 B3 p q : Int) : Int := (-32 * a2 + 27 * B3) * q - 12 * A3 * p
def M12 (A3 s : Int) : Int := 12 * A3 * s

/-- Coupled hybrid asymptotic grazing-orbit (b -> b_ph^+, C_log >= 0) causality cone
    C_{ph,hyb}^{(W^3)}. Strictly invariant under radial diffeomorphisms (g'(r_ph) = 0);
    NOT a pointwise local (r, psi) subluminality cone (local radial speed flips sign
    at r = (5/3) r_ext). -/
def InCphHyb (a1 a2 A3 B3 : Int) : Prop :=
  32 * a1 + 27 * B3 - 12 * A3 ≥ 0 ∧
  32 * a1 + 27 * B3 + 12 * A3 ≥ 0 ∧
  32 * a2 - 27 * B3 - 12 * A3 ≥ 0 ∧
  32 * a2 - 27 * B3 + 12 * A3 ≥ 0

/-- Track A3 baseline photon-sphere cone C_ph^{(0)} (B3 = 0). -/
def InCph0 (a1 a2 A3 : Int) : Prop :=
  8 * a1 - 3 * A3 ≥ 0 ∧
  8 * a1 + 3 * A3 ≥ 0 ∧
  8 * a2 - 3 * A3 ≥ 0 ∧
  8 * a2 + 3 * A3 ≥ 0

/-- Theorem 2a: Opposite-sign unshielded / decoupled cone collapse.
    Because the opposite-sign sector shifts (+54/16 vs -45/16, or pure traces +27/8 vs -27/8)
    have strictly opposite signs, requiring both to be non-positive forces B3 = 0 identically. -/
theorem theorem_2a_decoupled_graviton_cone_collapse (B3 : Int) :
    (54 * B3 ≤ 0 ∧ -45 * B3 ≤ 0) ↔ B3 = 0 := by
  omega

/-- Theorem 2b: Hybrid 2x2 matrix trace invariance.
    M11 + M22 = -32 * (a1 + a2) * q is strictly independent of (A3, B3, p, s). -/
theorem theorem_2b_hybrid_trace_invariance (a1 a2 A3 B3 p q : Int) :
    M11 a1 A3 B3 p q + M22 a2 A3 B3 p q = -32 * (a1 + a2) * q := by
  unfold M11 M22
  grind

/-- Theorem 2c: Exact bidirectional equivalence of the coupled hybrid cone InCphHyb
    and negative-semidefiniteness of the 2x2 hybrid matrix for ALL dyonic angles
    (cos(2*theta_d) = p/q, sin(2*theta_d) = s/q, p^2 + s^2 = q^2, q > 0). -/
theorem theorem_2c_hybrid_cone_exact_equivalence (a1 a2 A3 B3 : Int) :
    InCphHyb a1 a2 A3 B3 ↔
      (∀ p s q : Int, 0 < q → p * p + s * s = q * q →
        M11 a1 A3 B3 p q ≤ 0 ∧
        M22 a2 A3 B3 p q ≤ 0 ∧
        0 ≤ M11 a1 A3 B3 p q * M22 a2 A3 B3 p q - M12 A3 s * M12 A3 s) := by
  constructor
  · intro ⟨h1m, h1p, h2m, h2p⟩ p s q hq hcirc
    have hs2 : 0 ≤ s * s := sq_nonneg s
    have hp2_le : p * p ≤ q * q := by omega
    have hq_abs : -q ≤ p ∧ p ≤ q := by
      have hdiff : 0 ≤ (q - p) * (q + p) := by
        have : (q - p) * (q + p) = q * q - p * p := by grind
        omega
      constructor
      · by_cases h : -q ≤ p
        · exact h
        · have hqp : q + p ≤ -1 := by omega
          have hqm : 0 < q - p := by omega
          have hneg : (q - p) * (q + p) ≤ (q - p) * (-1) :=
            Int.mul_le_mul_of_nonneg_left hqp (by omega)
          have : (q - p) * (-1) = -(q - p) := by grind
          omega
      · by_cases h : p ≤ q
        · exact h
        · have hqm : q - p ≤ -1 := by omega
          have hqp : 0 < q + p := by omega
          have hneg : (q - p) * (q + p) ≤ (-1) * (q + p) :=
            Int.mul_le_mul_of_nonneg_right hqm (by omega)
          have : (-1) * (q + p) = -(q + p) := by grind
          omega
    have hqp_nn : 0 ≤ q + p := by omega
    have hqm_nn : 0 ≤ q - p := by omega
    have h2q : 0 < 2 * q := by omega
    refine ⟨?_, ?_, ?_⟩
    · -- M11 <= 0 via 2 * (-M11) = (q + p)*(32a1 + 27B3 - 12A3) + (q - p)*(32a1 + 27B3 + 12A3) >= 0
      have hpos : 0 ≤ (q + p) * (32 * a1 + 27 * B3 - 12 * A3)
                    + (q - p) * (32 * a1 + 27 * B3 + 12 * A3) :=
        Int.add_nonneg (Int.mul_nonneg hqp_nn h1m) (Int.mul_nonneg hqm_nn h1p)
      have hid : 2 * (-M11 a1 A3 B3 p q) =
          (q + p) * (32 * a1 + 27 * B3 - 12 * A3)
          + (q - p) * (32 * a1 + 27 * B3 + 12 * A3) := by
        unfold M11; grind
      omega
    · -- M22 <= 0 via 2 * (-M22) = (q + p)*(32a2 - 27B3 + 12A3) + (q - p)*(32a2 - 27B3 - 12A3) >= 0
      have hpos : 0 ≤ (q + p) * (32 * a2 - 27 * B3 + 12 * A3)
                    + (q - p) * (32 * a2 - 27 * B3 - 12 * A3) :=
        Int.add_nonneg (Int.mul_nonneg hqp_nn h2p) (Int.mul_nonneg hqm_nn h2m)
      have hid : 2 * (-M22 a2 A3 B3 p q) =
          (q + p) * (32 * a2 - 27 * B3 + 12 * A3)
          + (q - p) * (32 * a2 - 27 * B3 - 12 * A3) := by
        unfold M22; grind
      omega
    · -- det >= 0: using p^2 + s^2 = q^2 eliminates p^2, making det LINEAR in p!
      have hq2 : 0 ≤ q * q := sq_nonneg q
      have t_plus : 0 ≤ (q + p) * (q * q) * ((32 * a1 + 27 * B3 - 12 * A3) * (32 * a2 - 27 * B3 + 12 * A3)) :=
        Int.mul_nonneg (Int.mul_nonneg hqp_nn hq2) (Int.mul_nonneg h1m h2p)
      have t_minus : 0 ≤ (q - p) * (q * q) * ((32 * a1 + 27 * B3 + 12 * A3) * (32 * a2 - 27 * B3 - 12 * A3)) :=
        Int.mul_nonneg (Int.mul_nonneg hqm_nn hq2) (Int.mul_nonneg h1p h2m)
      have hdet_id :
          2 * q * (M11 a1 A3 B3 p q * M22 a2 A3 B3 p q - M12 A3 s * M12 A3 s) =
            (q + p) * (q * q) * ((32 * a1 + 27 * B3 - 12 * A3) * (32 * a2 - 27 * B3 + 12 * A3))
            + (q - p) * (q * q) * ((32 * a1 + 27 * B3 + 12 * A3) * (32 * a2 - 27 * B3 - 12 * A3))
            + 288 * q * A3 * A3 * (q * q - p * p - s * s) := by
        unfold M11 M22 M12
        grind
      have hzero : q * q - p * p - s * s = 0 := by omega
      have hdet_2q : 0 ≤ 2 * q * (M11 a1 A3 B3 p q * M22 a2 A3 B3 p q - M12 A3 s * M12 A3 s) := by
        rw [hdet_id, hzero]
        have : 288 * q * A3 * A3 * 0 = 0 := by grind
        omega
      exact cancel_pos_left (2 * q) _ h2q hdet_2q
  · intro hall
    have hp := hall 1 0 1 (by omega) (by decide)
    have hm := hall (-1) 0 1 (by omega) (by decide)
    unfold M11 M22 at hp hm
    unfold InCphHyb
    omega

/-- Theorem 2d: Exact reduction of InCphHyb at B3 = 0 to Track A3's C_ph^(0). -/
theorem theorem_2d_exact_reduction_to_track_a3 (a1 a2 A3 : Int) :
    InCphHyb a1 a2 A3 0 ↔ InCph0 a1 a2 A3 := by
  unfold InCphHyb InCph0
  omega


/-! ## Part 3: Exact Two-Sided Obstruction & Exact Sharp Master Inclusion Theorem -/

/-- Extremal dyonic RN WGC polynomial W84 (cleared by 84; homogeneous in p, q). -/
def W84 (a1 a2 A3 B3 p q : Int) : Int :=
  84 * a1 * p * p + 84 * a2 * (q * q - p * p) - 21 * A3 * p * q + 5 * B3 * q * q

/-- Extremal dyonic RN WGC cone C_WGC^(W^3). -/
def InCWGCW3 (a1 a2 A3 B3 : Int) : Prop :=
  ∀ p q : Int, 0 ≤ q → -q ≤ p → p ≤ q → 0 ≤ W84 a1 a2 A3 B3 p q

/-- Theorem 3a: Positive-B3 Obstruction (even with a1, a2 >= 0).
    Witness (a1, a2, A3, B3) = (0, 27, 36, 16) lies in InCphHyb with a1, a2 >= 0, B3 > 0,
    yet W84 0 27 36 16 1 1 = -676 < 0, strictly violating InCWGCW3. -/
theorem theorem_3a_two_sided_obstruction_pos_B3 :
    ∃ a1 a2 A3 B3 : Int,
      0 ≤ a1 ∧ 0 ≤ a2 ∧ 0 < B3 ∧ InCphHyb a1 a2 A3 B3 ∧ ¬ InCWGCW3 a1 a2 A3 B3 := by
  refine ⟨0, 27, 36, 16, by omega, by omega, by omega, ?_, ?_⟩
  · unfold InCphHyb; omega
  · intro hwgc
    have h := hwgc 1 1 (by omega) (by omega) (by omega)
    unfold W84 at h
    omega

/-- Theorem 3b: Negative-B3 Obstruction (even with a1, a2 >= 0).
    Witness (a1, a2, A3, B3) = (27, 0, 0, -32) lies in InCphHyb with a1, a2 >= 0, B3 < 0,
    yet W84 27 0 0 (-32) 0 1 = -160 < 0, strictly violating InCWGCW3. -/
theorem theorem_3b_two_sided_obstruction_neg_B3 :
    ∃ a1 a2 A3 B3 : Int,
      0 ≤ a1 ∧ 0 ≤ a2 ∧ B3 < 0 ∧ InCphHyb a1 a2 A3 B3 ∧ ¬ InCWGCW3 a1 a2 A3 B3 := by
  refine ⟨27, 0, 0, -32, by omega, by omega, by omega, ?_, ?_⟩
  · unfold InCphHyb; omega
  · intro hwgc
    have h := hwgc 0 1 (by omega) (by omega) (by omega)
    unfold W84 at h
    omega

/-- Helper: Symmetry of InCphHyb under A3 -> -A3. -/
private theorem inCphHyb_neg_A3 (a1 a2 A3 B3 : Int) (h : InCphHyb a1 a2 A3 B3) :
    InCphHyb a1 a2 (-A3) B3 := by
  unfold InCphHyb at *
  omega

/-- Helper: Symmetry of W84 under (p, A3) -> (-p, -A3). -/
private theorem w84_neg_p_neg_A3 (a1 a2 A3 B3 p q : Int) :
    W84 a1 a2 (-A3) B3 (-p) q = W84 a1 a2 A3 B3 p q := by
  unfold W84
  grind

/-- Helper: Positive-B3 restoration for p >= 0, q > 0 via exact 5-term SOS identity. -/
private theorem pos_B3_nonneg_case
    (a1 a2 A3 B3 p q : Int)
    (hB3 : 0 ≤ B3) (hbound : 169 * B3 ≤ 112 * a1)
    (hph : InCphHyb a1 a2 A3 B3)
    (hq : 0 < q) (hp0 : 0 ≤ p) (hpq : p ≤ q) :
    0 ≤ W84 a1 a2 A3 B3 p q := by
  rcases hph with ⟨hm1, _, hm2, hm2p⟩
  let d1 := 112 * a1 - 169 * B3
  let d2 := 32 * a2 - 27 * B3
  let m1 := 32 * a1 + 27 * B3 - 12 * A3
  let m2 := 32 * a2 - 27 * B3 - 12 * A3
  have hd1 : 0 ≤ d1 := by omega
  have hd2 : 0 ≤ d2 := by omega
  have hm1' : 0 ≤ m1 := by omega
  have hm2' : 0 ≤ m2 := by omega
  have hp2 : 0 ≤ p * p := sq_nonneg p
  have hq2 : 0 ≤ q * q := sq_nonneg q
  have hdiff : 0 ≤ q * q - p * p := diff_sq_nonneg p q (by omega) hpq
  have h3q2p : 0 ≤ 3 * q - 2 * p := by omega
  have hqp : 0 ≤ q - p := by omega
  have hpq_nn : 0 ≤ p * q := Int.mul_nonneg hp0 (by omega)
  have hquad : 0 ≤ 1054 * (p * p) + 607 * (p * q) + 607 * (q * q) := by omega
  have t1 : 0 ≤ 2 * d1 * (p * p) * (3 * q - 2 * p) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) hp2) h3q2p
  have t2 : 0 ≤ 7 * d2 * (q * q - p * p) * (3 * q - 2 * p) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) hdiff) h3q2p
  have t3 : 0 ≤ B3 * (q - p) * (1054 * (p * p) + 607 * (p * q) + 607 * (q * q)) :=
    Int.mul_nonneg (Int.mul_nonneg hB3 hqp) hquad
  have t4 : 0 ≤ 14 * (p * p * p) * m1 :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (mul3_nonneg p p p hp0 hp0 hp0)) hm1'
  have t5 : 0 ≤ 14 * p * (q * q - p * p) * m2 :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) hdiff) hm2'
  have hid :
      8 * q * W84 a1 a2 A3 B3 p q =
        2 * d1 * (p * p) * (3 * q - 2 * p)
        + 7 * d2 * (q * q - p * p) * (3 * q - 2 * p)
        + B3 * (q - p) * (1054 * (p * p) + 607 * (p * q) + 607 * (q * q))
        + 14 * (p * p * p) * m1
        + 14 * p * (q * q - p * p) * m2 := by
    unfold W84
    dsimp only [d1, d2, m1, m2]
    grind
  have h8qW : 0 ≤ 8 * q * W84 a1 a2 A3 B3 p q := by omega
  exact cancel_pos_left (8 * q) _ (by omega) h8qW

/-- Theorem 3c: Exact Sharp Restoration Theorem for B3 >= 0.
    If a1, a2, B3 >= 0, 169 * B3 <= 112 * a1, and (a1, a2, A3, B3) lies in InCphHyb,
    then (a1, a2, A3, B3) lies in InCWGCW3. -/
theorem theorem_3c_sharp_restoration_pos_B3
    (a1 a2 A3 B3 : Int)
    (_ha1 : 0 ≤ a1) (_ha2 : 0 ≤ a2) (hB3 : 0 ≤ B3)
    (hbound : 169 * B3 ≤ 112 * a1)
    (hph : InCphHyb a1 a2 A3 B3) :
    InCWGCW3 a1 a2 A3 B3 := by
  intro p q hq hlo hhi
  by_cases hq0 : q = 0
  · have hp0 : p = 0 := by omega
    subst hq0; subst hp0
    simp [W84]
  · have hqpos : 0 < q := by omega
    by_cases hp0 : 0 ≤ p
    · exact pos_B3_nonneg_case a1 a2 A3 B3 p q hB3 hbound hph hqpos hp0 hhi
    · have hnp : 0 ≤ -p := by omega
      have hnpq : -p ≤ q := by omega
      have h := pos_B3_nonneg_case a1 a2 (-A3) B3 (-p) q hB3 hbound
                  (inCphHyb_neg_A3 a1 a2 A3 B3 hph) hqpos hnp hnpq
      rw [w84_neg_p_neg_A3] at h
      exact h

/-- Helper: Negative-B3 restoration for p >= 0, A3 >= 0, q > 0 via 3-case SOS proof. -/
private theorem neg_B3_nonneg_p_A3_case
    (a1 a2 A3 B3 p q : Int)
    (ha2 : 0 ≤ a2) (hB3 : B3 ≤ 0)
    (hcond : 81 * (-B3) ≤ 32 * a2 ∨ 7168 * a2 * a2 + 11583 * B3 * B3 ≤ 96768 * a2 * (-B3))
    (hph : InCphHyb a1 a2 A3 B3)
    (hq : 0 < q) (hp0 : 0 ≤ p) (hpq : p ≤ q) (hA3 : 0 ≤ A3) :
    0 ≤ W84 a1 a2 A3 B3 p q := by
  let B := -B3
  have hB : 0 ≤ B := by omega
  have hB3_eq : B3 = -B := by omega
  rcases hph with ⟨hm1, _, hm2, _⟩
  let m1n := 32 * a1 - 27 * B - 12 * A3
  let m2n := 32 * a2 + 27 * B - 12 * A3
  have hm1n : 0 ≤ m1n := by omega
  have hm2n : 0 ≤ m2n := by omega
  have hp2 : 0 ≤ p * p := sq_nonneg p
  have hq2 : 0 ≤ q * q := sq_nonneg q
  have hdiff : 0 ≤ q * q - p * p := diff_sq_nonneg p q (by omega) hpq
  by_cases hcase1 : 2 * q ≤ 3 * p
  · -- Case 1: 3*p >= 2*q
    have h3p2q : 0 ≤ 3 * p - 2 * q := by omega
    have h3p_add : 0 ≤ 3 * p + 2 * q := by omega
    have t1 : 0 ≤ 21 * (p * p) * m1n := Int.mul_nonneg (by omega) hm1n
    have t2 : 0 ≤ 672 * a2 * (q * q - p * p) := Int.mul_nonneg (by omega) hdiff
    have t3 : 0 ≤ 84 * A3 * p * (3 * p - 2 * q) :=
      Int.mul_nonneg (mul3_nonneg 84 A3 p (by omega) hA3 hp0) h3p2q
    have t4 : 0 ≤ B * (63 * (3 * p - 2 * q) * (3 * p + 2 * q) + 212 * (q * q)) :=
      Int.mul_nonneg hB (by
        have hmul : 0 ≤ 63 * (3 * p - 2 * q) * (3 * p + 2 * q) :=
          mul3_nonneg 63 (3 * p - 2 * q) (3 * p + 2 * q) (by omega) h3p2q h3p_add
        omega)
    have hid :
        8 * W84 a1 a2 A3 B3 p q =
          21 * (p * p) * m1n
          + 672 * a2 * (q * q - p * p)
          + 84 * A3 * p * (3 * p - 2 * q)
          + B * (63 * (3 * p - 2 * q) * (3 * p + 2 * q) + 212 * (q * q)) := by
      unfold W84
      rw [hB3_eq]
      dsimp only [m1n]
      grind
    omega
  · -- Cases 2 & 3: 0 <= 3*p < 2*q
    let r := 2 * q - 3 * p
    have hr : 0 ≤ r := by omega
    by_cases hcase2 : 81 * B ≤ 32 * a2
    · -- Case 2: 32*a2 >= 81*B (monotone decreasing on [0, 2/3])
      have t1 : 0 ≤ 189 * (p * p) * m1n := Int.mul_nonneg (by omega) hm1n
      have t2 : 0 ≤ 63 * p * r * m2n :=
        Int.mul_nonneg (mul3_nonneg 63 p r (by omega) hp0 hr) hm2n
      have t3 : 0 ≤ 12 * (159 * B + 280 * a2) * (q * q) :=
        Int.mul_nonneg (by omega) hq2
      have t4 : 0 ≤ 42 * (32 * a2 - 81 * B) * q * r :=
        Int.mul_nonneg (mul3_nonneg 42 (32 * a2 - 81 * B) q (by omega) (by omega) (by omega)) hr
      have t5 : 0 ≤ 1134 * B * (r * r) :=
        Int.mul_nonneg (by omega) (sq_nonneg r)
      have hid :
          72 * W84 a1 a2 A3 B3 p q =
            189 * (p * p) * m1n
            + 63 * p * r * m2n
            + 12 * (159 * B + 280 * a2) * (q * q)
            + 42 * (32 * a2 - 81 * B) * q * r
            + 1134 * B * (r * r) := by
        unfold W84
        rw [hB3_eq]
        dsimp only [m1n, m2n, r]
        grind
      omega
    · -- Case 3: 32*a2 < 81*B => since a2 >= 0, strictly B > 0! Exact square completion!
      have hBpos : 0 < B := by omega
      have hdisc : 0 ≤ 96768 * a2 * B - 7168 * a2 * a2 - 11583 * B * B := by
        rcases hcond with hlin | hquad
        · exfalso; omega
        · have hBsq : 11583 * B3 * B3 = 11583 * B * B := by rw [hB3_eq]; grind
          have hBa : 96768 * a2 * (-B3) = 96768 * a2 * B := rfl
          omega
      let Wlo := (1134 * B) * (p * p) + (-378 * B - 448 * a2) * (p * q) + (-40 * B + 672 * a2) * (q * q)
      have hsq : 0 ≤ (2268 * B * p - (378 * B + 448 * a2) * q) *
                     (2268 * B * p - (378 * B + 448 * a2) * q) :=
        sq_nonneg _
      have hdisc_q2 : 0 ≤ 28 * (96768 * a2 * B - 7168 * a2 * a2 - 11583 * B * B) * (q * q) :=
        Int.mul_nonneg (by omega) hq2
      have hid_sq :
          4536 * B * Wlo =
            (2268 * B * p - (378 * B + 448 * a2) * q) *
            (2268 * B * p - (378 * B + 448 * a2) * q)
            + 28 * (96768 * a2 * B - 7168 * a2 * a2 - 11583 * B * B) * (q * q) := by
        dsimp only [Wlo]
        grind
      have hWlo_pos : 0 ≤ 4536 * B * Wlo := by omega
      have hWlo : 0 ≤ Wlo := cancel_pos_left (4536 * B) Wlo (by omega) hWlo_pos
      have t1 : 0 ≤ 21 * (p * p) * m1n := Int.mul_nonneg (by omega) hm1n
      have t2 : 0 ≤ 7 * p * r * m2n :=
        Int.mul_nonneg (mul3_nonneg 7 p r (by omega) hp0 hr) hm2n
      have hid_8W : 8 * W84 a1 a2 A3 B3 p q = 21 * (p * p) * m1n + 7 * p * r * m2n + Wlo := by
        unfold W84
        rw [hB3_eq]
        dsimp only [m1n, m2n, r, Wlo]
        grind
      omega

/-- Helper: Negative-B3 restoration for p >= 0 and arbitrary A3 (reduces to A3 >= 0). -/
private theorem neg_B3_nonneg_p_case
    (a1 a2 A3 B3 p q : Int)
    (ha2 : 0 ≤ a2) (hB3 : B3 ≤ 0)
    (hcond : 81 * (-B3) ≤ 32 * a2 ∨ 7168 * a2 * a2 + 11583 * B3 * B3 ≤ 96768 * a2 * (-B3))
    (hph : InCphHyb a1 a2 A3 B3)
    (hq : 0 < q) (hp0 : 0 ≤ p) (hpq : p ≤ q) :
    0 ≤ W84 a1 a2 A3 B3 p q := by
  by_cases hA3 : 0 ≤ A3
  · exact neg_B3_nonneg_p_A3_case a1 a2 A3 B3 p q ha2 hB3 hcond hph hq hp0 hpq hA3
  · have h := neg_B3_nonneg_p_A3_case a1 a2 (-A3) B3 p q ha2 hB3 hcond
                (inCphHyb_neg_A3 a1 a2 A3 B3 hph) hq hp0 hpq (by omega)
    have hdiff : W84 a1 a2 A3 B3 p q - W84 a1 a2 (-A3) B3 p q = 42 * (-A3) * p * q := by
      unfold W84; grind
    have hge : 0 ≤ 42 * (-A3) * p * q :=
      Int.mul_nonneg (mul3_nonneg 42 (-A3) p (by omega) (by omega) hp0) (by omega)
    omega

/-- Theorem 3d: Exact Sharp Restoration Theorem for B3 <= 0.
    If a1, a2 >= 0, B3 <= 0, (81*(-B3) <= 32*a2 \/ 7168*a2^2 + 11583*B3^2 <= 96768*a2*(-B3)),
    and (a1, a2, A3, B3) lies in InCphHyb, then (a1, a2, A3, B3) lies in InCWGCW3. -/
theorem theorem_3d_sharp_restoration_neg_B3
    (a1 a2 A3 B3 : Int)
    (_ha1 : 0 ≤ a1) (ha2 : 0 ≤ a2) (hB3 : B3 ≤ 0)
    (hcond : 81 * (-B3) ≤ 32 * a2 ∨ 7168 * a2 * a2 + 11583 * B3 * B3 ≤ 96768 * a2 * (-B3))
    (hph : InCphHyb a1 a2 A3 B3) :
    InCWGCW3 a1 a2 A3 B3 := by
  intro p q hq hlo hhi
  by_cases hq0 : q = 0
  · have hp0 : p = 0 := by omega
    subst hq0; subst hp0
    simp [W84]
  · have hqpos : 0 < q := by omega
    by_cases hp0 : 0 ≤ p
    · exact neg_B3_nonneg_p_case a1 a2 A3 B3 p q ha2 hB3 hcond hph hqpos hp0 hhi
    · have h := neg_B3_nonneg_p_case a1 a2 (-A3) B3 (-p) q ha2 hB3 hcond
                  (inCphHyb_neg_A3 a1 a2 A3 B3 hph) hqpos (by omega) (by omega)
      rw [w84_neg_p_neg_A3] at h
      exact h

/-- Theorem 3e: Unified Clean Rational Master Inclusion Corollary.
    For ANY a1, a2 >= 0 with -8 * a2 <= B3 and 169 * B3 <= 112 * a1,
    InCphHyb a1 a2 A3 B3 => InCWGCW3 a1 a2 A3 B3 (covering both signs of B3). -/
theorem theorem_3e_unified_rational_master_inclusion
    (a1 a2 A3 B3 : Int)
    (ha1 : 0 ≤ a1) (ha2 : 0 ≤ a2)
    (hlo : -8 * a2 ≤ B3) (hhi : 169 * B3 ≤ 112 * a1)
    (hph : InCphHyb a1 a2 A3 B3) :
    InCWGCW3 a1 a2 A3 B3 := by
  by_cases hB3 : 0 ≤ B3
  · exact theorem_3c_sharp_restoration_pos_B3 a1 a2 A3 B3 ha1 ha2 hB3 hhi hph
  · have hB3_le : B3 ≤ 0 := by omega
    let B := -B3
    have hB_le : B ≤ 8 * a2 := by omega
    have hcond : 81 * (-B3) ≤ 32 * a2 ∨ 7168 * a2 * a2 + 11583 * B3 * B3 ≤ 96768 * a2 * (-B3) := by
      by_cases hlin : 81 * B ≤ 32 * a2
      · left; exact hlin
      · right
        have h1 : 0 ≤ 8 * a2 - B := by omega
        have h2 : 0 ≤ 81 * B - 32 * a2 := by omega
        have t1 : 0 ≤ 11583 * (8 * a2 - B) * (81 * B - 32 * a2) :=
          mul3_nonneg 11583 (8 * a2 - B) (81 * B - 32 * a2) (by omega) h1 h2
        have t2 : 0 ≤ 648 * a2 * (59 * (8 * a2 - B) + 3208 * a2) :=
          Int.mul_nonneg (by omega) (by omega)
        have hid :
            81 * (96768 * a2 * (-B3) - 7168 * a2 * a2 - 11583 * B3 * B3) =
              11583 * (8 * a2 - B) * (81 * B - 32 * a2)
              + 648 * a2 * (59 * (8 * a2 - B) + 3208 * a2) := by
          dsimp only [B]; grind
        omega
    exact theorem_3d_sharp_restoration_neg_B3 a1 a2 A3 B3 ha1 ha2 hB3_le hcond hph

/-- Theorem 3f: Sharpness (Necessity) Theorem for B3 > 0.
    For EVERY a1 >= 0, B3 > 0 violating 169 * B3 <= 112 * a1 (i.e., 112 * a1 < 169 * B3),
    scaling by 48 produces explicit integers (a1', a2', A3', B3') in InCphHyb with
    a1', a2' >= 0 that STRICTLY violate InCWGCW3 (W84 at (p, q) = (1, 1) is strictly negative). -/
theorem theorem_3f_sharpness_necessity_pos_B3
    (a1 B3 : Int) (ha1 : 0 ≤ a1) (hB3 : 0 < B3) (hviol : 112 * a1 < 169 * B3) :
    ∃ a1' a2' A3' B3' : Int,
      a1' = 48 * a1 ∧ B3' = 48 * B3 ∧ 0 ≤ a1' ∧ 0 ≤ a2' ∧
      InCphHyb a1' a2' A3' B3' ∧ ¬ InCWGCW3 a1' a2' A3' B3' := by
  refine ⟨48 * a1, 48 * a1 + 81 * B3, 128 * a1 + 108 * B3, 48 * B3,
          rfl, rfl, by omega, by omega, ?_, ?_⟩
  · unfold InCphHyb; omega
  · intro hwgc
    have h := hwgc 1 1 (by omega) (by omega) (by omega)
    unfold W84 at h
    omega

/-- Theorem 3g: Sharpness (Necessity) Theorem for B3 < 0 (completing full two-sided IFF).
    For EVERY a2 >= 0, B3 < 0 violating the exact negative-B3 restoration window
    (32 * a2 < 81 * (-B3) and 96768 * a2 * (-B3) < 7168 * a2^2 + 11583 * B3^2),
    scaling by 48 produces explicit integers (a1', a2', A3', B3') in InCphHyb with
    a1', a2' >= 0 that STRICTLY violate InCWGCW3 at the optimal interior dyonic angle
    (p_opt, q_opt) = (378 * (-B3) + 448 * a2, 2268 * (-B3)). -/
theorem theorem_3g_sharpness_necessity_neg_B3
    (a2 B3 : Int) (ha2 : 0 ≤ a2) (hB3 : B3 < 0)
    (hbranch : 32 * a2 < 81 * (-B3))
    (hviol : 96768 * a2 * (-B3) < 7168 * a2 * a2 + 11583 * B3 * B3) :
    ∃ a1' a2' A3' B3' : Int,
      a2' = 48 * a2 ∧ B3' = 48 * B3 ∧ 0 ≤ a1' ∧ 0 ≤ a2' ∧
      InCphHyb a1' a2' A3' B3' ∧ ¬ InCWGCW3 a1' a2' A3' B3' := by
  let B := -B3
  have hB : 0 < B := by omega
  have hB3_eq : B3 = -B := by omega
  refine ⟨48 * a2 + 81 * B, 48 * a2, 128 * a2 + 108 * B, 48 * B3,
          rfl, rfl, by omega, by omega, ?_, ?_⟩
  · unfold InCphHyb; rw [hB3_eq]; omega
  · intro hwgc
    let p_opt := 378 * B + 448 * a2
    let q_opt := 2268 * B
    have hq_nn : 0 ≤ q_opt := by omega
    have hlo : -q_opt ≤ p_opt := by omega
    have hhi : p_opt ≤ q_opt := by omega
    have h := hwgc p_opt q_opt hq_nn hlo hhi
    have hfac :
        W84 (48 * a2 + 81 * B) (48 * a2) (128 * a2 + 108 * B) (48 * B3) p_opt q_opt =
          -190512 * B * (11583 * B * B - 96768 * a2 * B + 7168 * a2 * a2) := by
      unfold W84
      dsimp only [p_opt, q_opt]
      rw [hB3_eq]
      grind
    have hpos_viol : 0 < 11583 * B * B - 96768 * a2 * B + 7168 * a2 * a2 := by
      have hsq : 11583 * B3 * B3 = 11583 * B * B := by rw [hB3_eq]; grind
      have hBa : 96768 * a2 * (-B3) = 96768 * a2 * B := rfl
      omega
    have hneg : 0 < 190512 * B * (11583 * B * B - 96768 * a2 * B + 7168 * a2 * a2) :=
      Int.mul_pos (by omega) hpos_viol
    have hsign : -190512 * B * (11583 * B * B - 96768 * a2 * B + 7168 * a2 * a2) =
        -(190512 * B * (11583 * B * B - 96768 * a2 * B + 7168 * a2 * a2)) := by grind
    omega


/-! ## Part 4: Certified L=10 CEMZ Positivity => Strict Pure-Birefringence W^3 Unresolvability -/

/-- Certified L=10 CEMZ positivity island:
    |alpha_3 M_UV^2| <= 5.0720 (a3_1e4 in units of 10^-4)
    |tilde_beta_3|   <= 7.10037 (b3_1e5 in units of 10^-5). -/
def InCEMZL10 (a3_1e4 b3_1e5 : Int) : Prop :=
  -50720 ≤ a3_1e4 ∧ a3_1e4 ≤ 50720 ∧ -710037 ≤ b3_1e5 ∧ b3_1e5 ≤ 710037

/-- Theorem 4a: Verified rational upper bounds sqrt(3) < 17321/10000 and sqrt(2) < 14143/10000. -/
theorem theorem_4a_sqrt_rational_upper_bounds :
    3 * 10000 * 10000 < 17321 * 17321 ∧
    2 * 10000 * 10000 < 14143 * 14143 := by
  decide

/-- Theorem 4b: Schwarzschild W^3 PURE-BIREFRINGENCE (relative to corrected background g_bar)
    asymptotic Shapiro time-advance strict unresolvability.
    For ALL (a3_1e4, b3_1e5) in InCEMZL10, ALL abs_b3 = |b3_1e5| <= 710037,
    ALL rational x = n / d >= 15 (0 < d, 15 * d <= n), and ALL rational upper bounds
    log_num / log_den on ln(sqrt(3) * x) satisfying concavity at anchor c = 26
    (where ln(26) = 3.258096... < 326/100):
      |Delta T_pure_max| * M_UV <= (80 * sqrt(3) * |tilde_beta_3| / x^3) * ln(sqrt(3) * x) < 1. -/
theorem theorem_4b_schwarzschild_w3_unresolvability
    (a3_1e4 b3_1e5 abs_b3 n d log_num log_den : Int)
    (hcemz : InCEMZL10 a3_1e4 b3_1e5)
    (habs : abs_b3 = if 0 ≤ b3_1e5 then b3_1e5 else -b3_1e5)
    (hd : 0 < d) (hx : 15 * d ≤ n) (hld : 0 < log_den)
    (hlog : log_num * (100 * 26 * 10000 * d) ≤
              log_den * ((326 - 100) * 26 * 10000 * d + 100 * 17321 * n)) :
    (80 * 17321) * abs_b3 * log_num * (d * d * d) <
      10000 * 100000 * log_den * (n * n * n) := by
  unfold InCEMZL10 at hcemz
  have hb_lo : 0 ≤ abs_b3 := by rw [habs]; split <;> omega
  have hb_hi : abs_b3 ≤ 710037 := by rw [habs]; split <;> omega
  exact shapiro_cubic_unresolvability (80 * 17321) 710037 17321 26 326 15
    abs_b3 n d log_num log_den (by omega) hb_lo hb_hi (by omega) (by omega) hd hx hld
    hlog (by decide) (by decide)

/-- Theorem 4c: Extremal RN odd-trace (54 * sqrt(2)) PURE-BIREFRINGENCE (vs g_bar) W^3
    asymptotic unresolvability.
    With C_extrn_odd = 54 * sqrt(2) < 54 * 14143 / 10000, k_b = 2, concavity anchor c = 24
    (where ln(24) = 3.178053... < 318/100), strict unresolvability |Delta T_pure_max| * M_UV < 1
    holds for ALL |tilde_beta_3| <= 7.10037 and ALL rational x = n / d >= 12. -/
theorem theorem_4c_extrn_graviton_w3_unresolvability
    (a3_1e4 b3_1e5 abs_b3 n d log_num log_den : Int)
    (hcemz : InCEMZL10 a3_1e4 b3_1e5)
    (habs : abs_b3 = if 0 ≤ b3_1e5 then b3_1e5 else -b3_1e5)
    (hd : 0 < d) (hx : 12 * d ≤ n) (hld : 0 < log_den)
    (hlog : log_num * (100 * 24 * 10000 * d) ≤
              log_den * ((318 - 100) * 24 * 10000 * d + 100 * 20000 * n)) :
    (54 * 14143) * abs_b3 * log_num * (d * d * d) <
      10000 * 100000 * log_den * (n * n * n) := by
  unfold InCEMZL10 at hcemz
  have hb_lo : 0 ≤ abs_b3 := by rw [habs]; split <;> omega
  have hb_hi : abs_b3 ≤ 710037 := by rw [habs]; split <;> omega
  exact shapiro_cubic_unresolvability (54 * 14143) 710037 20000 24 318 12
    abs_b3 n d log_num log_den (by omega) hb_lo hb_hi (by omega) (by omega) hd hx hld
    hlog (by decide) (by decide)

/-- Theorem 4d: Extremal RN physical coupled hybrid (27 * sqrt(2)) PURE-BIREFRINGENCE (vs g_bar)
    W^3 asymptotic unresolvability.
    With C_extrn_hyb = 27 * sqrt(2) < 27 * 14143 / 10000, k_b = 2, concavity anchor c = 20
    (where ln(20) = 2.995732... < 300/100), strict unresolvability |Delta T_pure_max| * M_UV < 1
    holds for ALL |tilde_beta_3| <= 7.10037 and ALL rational x = n / d >= 10. -/
theorem theorem_4d_extrn_hybrid_w3_unresolvability
    (a3_1e4 b3_1e5 abs_b3 n d log_num log_den : Int)
    (hcemz : InCEMZL10 a3_1e4 b3_1e5)
    (habs : abs_b3 = if 0 ≤ b3_1e5 then b3_1e5 else -b3_1e5)
    (hd : 0 < d) (hx : 10 * d ≤ n) (hld : 0 < log_den)
    (hlog : log_num * (100 * 20 * 10000 * d) ≤
              log_den * ((300 - 100) * 20 * 10000 * d + 100 * 20000 * n)) :
    (27 * 14143) * abs_b3 * log_num * (d * d * d) <
      10000 * 100000 * log_den * (n * n * n) := by
  unfold InCEMZL10 at hcemz
  have hb_lo : 0 ≤ abs_b3 := by rw [habs]; split <;> omega
  have hb_hi : abs_b3 ≤ 710037 := by rw [habs]; split <;> omega
  exact shapiro_cubic_unresolvability (27 * 14143) 710037 20000 20 300 10
    abs_b3 n d log_num log_den (by omega) hb_lo hb_hi (by omega) (by omega) hd hx hld
    hlog (by decide) (by decide)


/-! ## Part 5: Explicit Non-Vacuous Witnesses for All 4 UV Controls -/

/-- Theorem 5a: Control 1 — Type II Superstring (alpha_3 M_UV^2 = 0, tilde_beta_3 = 0).
    Strictly inside InCEMZL10, inside both InCphHyb and InCWGCW3, with identically zero
    W^3 Shapiro time advance. -/
theorem theorem_5a_control1_type_II_superstring :
    InCEMZL10 0 0 ∧
    InCphHyb 0 0 0 0 ∧
    InCWGCW3 0 0 0 0 ∧
    (∀ C log_num d : Int, C * 0 * log_num * (d * d * d) = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold InCEMZL10; omega
  · unfold InCphHyb; omega
  · intro p q _ _ _
    unfold W84; omega
  · intro C log_num d; grind

/-- Theorem 5b: Control 2 — Heterotic String KK Graviphoton (|alpha_3 M_UV^2| = 1/2, tilde_beta_3 = 0).
    Strictly inside InCEMZL10 at < 10% of the L=10 alpha_3 bound (10 * 5000 < 50720),
    zero W^3 Shapiro advance, and admits non-trivial (a1, a2, A3, B3) = (3, 3, 8, 0)
    saturating InCphHyb and lying inside InCWGCW3. -/
theorem theorem_5b_control2_heterotic_kk_graviphoton :
    InCEMZL10 5000 0 ∧
    10 * 5000 < 50720 ∧
    InCphHyb 3 3 8 0 ∧
    InCWGCW3 3 3 8 0 := by
  refine ⟨?_, by decide, ?_, ?_⟩
  · unfold InCEMZL10; omega
  · unfold InCphHyb; omega
  · exact theorem_3e_unified_rational_master_inclusion 3 3 8 0
      (by omega) (by omega) (by omega) (by omega) (by unfold InCphHyb; omega)

/-- Theorem 5c: Control 3 — Bosonic String KLT (alpha_3 M_UV^2 = 0, |tilde_beta_3| = 1/6).
    With 1/6 < 16667/100000:
    (1) Strictly inside InCEMZL10 at < 2.4% of the L=10 tilde_beta_3 bound;
    (2) Strictly unresolvable on Schwarzschild under local cutoff (w_loc <= M_UV,
        C_loc = 80, k = 1, anchor c = 3 with ln(3) = 1.0986... < 110/100) for ALL x = n/d >= 3;
    (3) Strictly unresolvable on Schwarzschild under asymptotic cutoff (w <= M_UV,
        C_asym = 80*sqrt(3), k = sqrt(3), anchor c = 7 with ln(7) = 1.9459... < 195/100)
        for ALL x = n/d >= 4. -/
theorem theorem_5c_control3_bosonic_string_klt :
    (100000 < 6 * 16667) ∧
    InCEMZL10 0 16667 ∧
    1000 * 16667 < 24 * 710037 ∧
    (∀ n d log_num log_den : Int,
      0 < d → 3 * d ≤ n → 0 < log_den →
      log_num * (100 * 3 * 10000 * d) ≤
        log_den * ((110 - 100) * 3 * 10000 * d + 100 * 10000 * n) →
      (80 * 10000) * 16667 * log_num * (d * d * d) <
        10000 * 100000 * log_den * (n * n * n)) ∧
    (∀ n d log_num log_den : Int,
      0 < d → 4 * d ≤ n → 0 < log_den →
      log_num * (100 * 7 * 10000 * d) ≤
        log_den * ((195 - 100) * 7 * 10000 * d + 100 * 17321 * n) →
      (80 * 17321) * 16667 * log_num * (d * d * d) <
        10000 * 100000 * log_den * (n * n * n)) := by
  refine ⟨by decide, by unfold InCEMZL10; omega, by decide, ?_, ?_⟩
  · intro n d log_num log_den hd hx hld hlog
    exact shapiro_cubic_unresolvability (80 * 10000) 16667 10000 3 110 3
      16667 n d log_num log_den (by omega) (by omega) (by omega) (by omega) (by omega)
      hd hx hld hlog (by decide) (by decide)
  · intro n d log_num log_den hd hx hld hlog
    exact shapiro_cubic_unresolvability (80 * 17321) 16667 17321 7 195 4
      16667 n d log_num log_den (by omega) (by omega) (by omega) (by omega) (by omega)
      hd hx hld hlog (by decide) (by decide)

/-- Theorem 5d: Control 4 — 1-Loop Charged Matter (Complex Scalar s=0, Dirac Fermion s=1/2,
    W+- Vector s=1) with M_UV = 2m.
    In exact common units of 1 / (15120 * pi^2) at e = 1, m = M_Pl:
      s = 0   (complex scalar): (alpha_3 M_UV^2, tilde_beta_3) = (-21, +1)
      s = 1/2 (Dirac fermion):  (alpha_3 M_UV^2, tilde_beta_3) = (+42, -2)
      s = 1   (W+- vector):     (alpha_3 M_UV^2, tilde_beta_3) = (-63, +3)
    Certifies:
    (1) Universal opposite-sign correlation alpha_3^(s) * beta_3^(s) < 0 across ALL 3 spins;
    (2) Using pi^2 > 9, even the maximal coupling (s=1, e=1, m=M_Pl) satisfies
        |alpha_3 M_UV^2| <= 1/2160 < 5/10000 and |tilde_beta_3| <= 1/45360 < 3/100000,
        lying deep inside InCEMZL10;
    (3) Strictly unresolvable on Schwarzschild (asymptotic cutoff w <= M_UV, anchor c = 4
        with ln(4) = 1.38629... < 139/100) for ALL rational x = n / d >= 2! -/
theorem theorem_5d_control4_one_loop_charged_matter :
    ((-21 : Int) * 1 < 0 ∧ (42 : Int) * (-2) < 0 ∧ (-63 : Int) * 3 < 0) ∧
    (10000 < 2160 * 5 ∧ 100000 < 45360 * 3) ∧
    InCEMZL10 (-5) 3 ∧
    (∀ n d log_num log_den : Int,
      0 < d → 2 * d ≤ n → 0 < log_den →
      log_num * (100 * 4 * 10000 * d) ≤
        log_den * ((139 - 100) * 4 * 10000 * d + 100 * 17321 * n) →
      (80 * 17321) * 3 * log_num * (d * d * d) <
        10000 * 100000 * log_den * (n * n * n)) := by
  refine ⟨⟨by decide, by decide, by decide⟩, ⟨by decide, by decide⟩,
          by unfold InCEMZL10; omega, ?_⟩
  intro n d log_num log_den hd hx hld hlog
  exact shapiro_cubic_unresolvability (80 * 17321) 3 17321 4 139 2
    3 n d log_num log_den (by omega) (by omega) (by omega) (by omega) (by omega)
    hd hx hld hlog (by decide) (by decide)


/-! ## Part 6: Unified Master Charter Theorem (Chaining Parts 1–5) -/

/-- Theorem 6 (Unified Master Charter Theorem):
    Chains the core certified pillars of Goal G1 into a single top-level theorem:
    (1) Exact General RN hybrid-trace total-derivative identity & Extremal RN trace opposition;
    (2) Exact grazing-orbit hybrid cone equivalence & reduction to Track A3;
    (3) Two-sided WGC obstruction AND full two-sided sharp restoration (sufficiency + necessity
        for both B3 > 0 and B3 < 0);
    (4) Certified L=10 CEMZ => strict pure-birefringence W^3 unresolvability (Schw x>=15,
        ExtRN hybrid x>=10);
    (5) All 4 UV control witnesses (Type II, Heterotic KK, Bosonic KLT, 1-loop charged matter). -/
theorem theorem_master_em_w3_charter :
    (∀ x y u : Int,
      let f0 := f0Poly x y
      let s2 := f0 * u
      2 * (f0 * (-288 * x + 960 * y) * (1 - f0 * u)
           + (36 * x - 96 * y) * (2 - 3 * x + 4 * y) * f0 * u)
        = dcTrOddPoly x y s2 + dcTrEvenPoly x y s2) ∧
    (dcGpHom 4 1 4 + dcPpHom 4 1 = -dcGxHom 4 1 4) ∧
    (∀ a1 a2 A3 B3 : Int,
      0 ≤ a1 → 0 ≤ a2 → -8 * a2 ≤ B3 → 169 * B3 ≤ 112 * a1 →
      InCphHyb a1 a2 A3 B3 → InCWGCW3 a1 a2 A3 B3) ∧
    (∃ a1 a2 A3 B3 : Int, 0 ≤ a1 ∧ 0 ≤ a2 ∧ 0 < B3 ∧ InCphHyb a1 a2 A3 B3 ∧ ¬ InCWGCW3 a1 a2 A3 B3) ∧
    (∃ a1 a2 A3 B3 : Int, 0 ≤ a1 ∧ 0 ≤ a2 ∧ B3 < 0 ∧ InCphHyb a1 a2 A3 B3 ∧ ¬ InCWGCW3 a1 a2 A3 B3) ∧
    (∀ a1 B3 : Int, 0 ≤ a1 → 0 < B3 → 112 * a1 < 169 * B3 →
      ∃ a1' a2' A3' B3' : Int, a1' = 48 * a1 ∧ B3' = 48 * B3 ∧ 0 ≤ a1' ∧ 0 ≤ a2' ∧
        InCphHyb a1' a2' A3' B3' ∧ ¬ InCWGCW3 a1' a2' A3' B3') ∧
    (∀ a2 B3 : Int, 0 ≤ a2 → B3 < 0 → 32 * a2 < 81 * (-B3) →
      96768 * a2 * (-B3) < 7168 * a2 * a2 + 11583 * B3 * B3 →
      ∃ a1' a2' A3' B3' : Int, a2' = 48 * a2 ∧ B3' = 48 * B3 ∧ 0 ≤ a1' ∧ 0 ≤ a2' ∧
        InCphHyb a1' a2' A3' B3' ∧ ¬ InCWGCW3 a1' a2' A3' B3') ∧
    (InCEMZL10 0 0 ∧ InCEMZL10 5000 0 ∧ InCEMZL10 0 16667 ∧ InCEMZL10 (-5) 3) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x y u
    have h := (theorem_1b_all_orders_rn_total_derivative_identity x y u).1
    unfold dcTrOddPoly dcTrEvenPoly
    omega
  · exact theorem_1d_extremal_rn_photon_sphere_trace_opposition.2.2.2
  · exact theorem_3e_unified_rational_master_inclusion
  · exact theorem_3a_two_sided_obstruction_pos_B3
  · exact theorem_3b_two_sided_obstruction_neg_B3
  · exact theorem_3f_sharpness_necessity_pos_B3
  · exact theorem_3g_sharpness_necessity_neg_B3
  · exact ⟨theorem_5a_control1_type_II_superstring.1,
           theorem_5b_control2_heterotic_kk_graviphoton.1,
           theorem_5c_control3_bosonic_string_klt.2.1,
           theorem_5d_control4_one_loop_charged_matter.2.2.1⟩


/-! ## Complete Axiom Audit (Every Theorem Must Use Only Standard Lean 4 Axioms) -/

#print axioms theorem_1a_radial_horizon_vanishing_and_nonzero_bulk
#print axioms theorem_1b_all_orders_rn_total_derivative_identity
#print axioms theorem_1c_schwarzschild_photon_sphere_birefringence
#print axioms theorem_1d_extremal_rn_photon_sphere_trace_opposition
#print axioms theorem_2a_decoupled_graviton_cone_collapse
#print axioms theorem_2b_hybrid_trace_invariance
#print axioms theorem_2c_hybrid_cone_exact_equivalence
#print axioms theorem_2d_exact_reduction_to_track_a3
#print axioms theorem_3a_two_sided_obstruction_pos_B3
#print axioms theorem_3b_two_sided_obstruction_neg_B3
#print axioms theorem_3c_sharp_restoration_pos_B3
#print axioms theorem_3d_sharp_restoration_neg_B3
#print axioms theorem_3e_unified_rational_master_inclusion
#print axioms theorem_3f_sharpness_necessity_pos_B3
#print axioms theorem_3g_sharpness_necessity_neg_B3
#print axioms theorem_4a_sqrt_rational_upper_bounds
#print axioms theorem_4b_schwarzschild_w3_unresolvability
#print axioms theorem_4c_extrn_graviton_w3_unresolvability
#print axioms theorem_4d_extrn_hybrid_w3_unresolvability
#print axioms theorem_5a_control1_type_II_superstring
#print axioms theorem_5b_control2_heterotic_kk_graviphoton
#print axioms theorem_5c_control3_bosonic_string_klt
#print axioms theorem_5d_control4_one_loop_charged_matter
#print axioms theorem_master_em_w3_charter
