# Causality, Positivity, and the Weak Gravity Conjecture in Einstein–Maxwell Theory with Cubic Weyl Curvature (`DOI-65`)

**Author:** Josh Roberts  
**Date:** 2026-12-10  
**License:** Dual `Apache-2.0` (code, verification scripts, Lean 4 proofs) + `CC-BY-4.0` (manuscript & audit prose)

Standalone manuscript, dual-method Python/SymPy verification suite, Blind-Critic certification, and zero-Mathlib **Lean 4.36.0** formal proof archive for Einstein–Maxwell effective field theory (EFT) augmented by parity-even cubic Weyl curvature $\beta_3 I_1(W)$ and dimension-8 operators $(\alpha_1, \alpha_2, \alpha_3)$.

---

## Why This Matters (Plain-English Intuition — Register A)

Higher-derivative cubic Weyl curvature $W^3$ is the leading parity-even purely gravitational EFT deformation in four dimensions. Its behavior around black holes has sustained two persistent confusions:

1. **Does a nonzero local radial graviton speed shift create an isotropic Shapiro time advance?**  
   No. Although the local radial speed shift $\delta c_r^2(r)$ relative to the $O(\beta_3)$-corrected background metric $\bar g$ is nonzero throughout the bulk ($r^4 \delta c_r^2 = -96 f_0 (3x - 10y)$), its contribution to the coupled polar/axial trace sum is an **exact total radial derivative**. When integrated from infinity to the turning point and back, the isotropic part cancels identically, enforcing exact opposite-sign asymptotic birefringence ($\Delta T_{\mathrm{hyb},\times}^{\mathrm{pure}} + \Delta T_{\mathrm{hyb},+}^{\mathrm{pure}} \equiv 0$) on every Reissner–Nordström (RN) black hole.
2. **Does black-hole grazing-orbit causality still enforce the Weak Gravity Conjecture (WGC), or beat flat-space $S$-matrix positivity?**  
   - At the extremal dyonic RN photon sphere ($r_{\mathrm{ph}} = 2 r_{\mathrm{ext}}$), grazing-orbit causality alone **fails** to imply dyonic WGC for *both* signs of $B_3 \neq 0$, and implies dyonic WGC **if and only if** $B_3$ lies inside the exact two-sided window
     $$-\left(\frac{1792}{429} + \frac{32\sqrt{27223}}{1287}\right) a_2 \le B_3 \le +\frac{112}{169}\, a_1 \qquad (-8.27957\,a_2 \le B_3 \le +0.66272\,a_1).$$
   - At the flat-space $L = 10$ CEMZ positivity boundary ($|\alpha_3 M_{\mathrm{UV}}^2| \le 5.0720$, $|\tilde\beta_3| \le 7.10037$), pure-birefringence $W^3$ Shapiro advances relative to $\bar g$ remain strictly unresolvable ($\Delta\Phi < 1$) for all macroscopic black holes ($r_{\mathrm{ph}} M_{\mathrm{UV}} \ge 15$ on Schwarzschild; $\ge 10$ on extremal RN hybrid). Concrete toy check: on Schwarzschild at the $L = 10$ boundary, $x_{\mathrm{crit}} = 14.7144$ (asymptotic) and $11.0987$ (local), so $x = 15$ already clears $\Delta\Phi < 1$.

---

## Verified Specification & Explicit Scope Boundaries (Register B)

- **Lean 4.36.0 Kernel Archive:** [`Master_EM_W3_Theorem.lean`](Master_EM_W3_Theorem.lean) (`1,093` LOC, `24/24` public theorems, `0 sorry`, `0` warnings, `0` Mathlib dependencies, standard axioms only, SHA-256 `0aede1207de9184e515ae1c4d09f53174ea5d5fcf589d7c06f2402cb76f06f36`) plus concrete-witness non-vacuity harness [`anti_vacuity_check.lean`](anti_vacuity_check.lean).
- **Dual-Method Physics & Numerical Verification (`verify/`):**
  - `method1_4d_covariant_eikonal.py` + `method2_rwz_exact.py` + `verify_all_methods_1e12.py`: Independent 4D covariant 5th-order Taylor jets vs. high-$\ell$ Regge–Wheeler–Zerilli master equations agreeing to `5.15e-11`–`1.81e-8` across Schwarzschild & RN channels.
  - `step3_coupled_4x4_and_cones.py`: Exact coupled hybrid cone $C_{\mathrm{ph,hyb}}^{(W^3)}$ and two-sided WGC window derivation.
  - `step4_shapiro_cemz_controls.py`: Exact Lambert-$W$ / strong-field Shapiro crossovers across the $L=10$ CEMZ island and all 4 physical UV controls (Type II superstring, Heterotic KK under $\omega_{\mathrm{loc}} \le M_{\mathrm{UV}}$, Bosonic string KLT $x_{\mathrm{crit}} = 3.46$, 1-loop charged matter $s = 0, \tfrac{1}{2}, 1$ on Schwarzschild).
- **Explicit Scope Boundaries:**
  1. Only the coupled sector traces $(\operatorname{Tr}_\times, \operatorname{Tr}_+) = (+\tfrac{27}{8}, -\tfrac{27}{8})$ are basis- and duality-invariant; standalone rank-1 photon shifts are not gauge-invariant observables.
  2. $C_{\mathrm{ph,hyb}}^{(W^3)}$ is strictly the asymptotic grazing-orbit ($b \to b_{\mathrm{ph}}^+$, $C_{\log} \ge 0$) causality cone; pointwise local subluminality collapses to $B_3 = 0$.
  3. Spinning Kerr–Newman backgrounds and quartic $W^4$ operators lie outside the proved scope.

---

## Repository Layout

- `Master_EM_W3_Theorem.lean` — Zero-Mathlib Lean 4.36.0 master theorem file (`24/24` theorems).
- `anti_vacuity_check.lean` — Independent concrete-witness instantiation harness for all `24/24` theorems.
- `lean-toolchain`, `lakefile.toml` — Pinned Lean `v4.36.0` toolchain and Lake build descriptor.
- `paper/main.tex`, `paper/references.bib`, `paper/main.pdf`, `paper/paper.md` — Publication manuscript and compiled PDF.
- `verify/` — Standalone Python/SymPy/SciPy verification scripts, regenerated JSON outputs, and `verification_receipt.json`.
- `audit/CRITIC_G1_SIGNOFF.md`, `audit/REPORT_G1.md` — Blind-Critic sign-off (`CERTIFIED`, `0 P0 / 0 P1`) and technical dossier.
- `CITATION.cff`, `LICENSE` — Citation metadata and dual Apache-2.0 / CC-BY-4.0 license.

---

## Reproducing All Verification Checks

### 1. Lean 4.36.0 Kernel Verification (`0 sorry`, `0` warnings)

```bash
lean -o Master_EM_W3_Theorem.olean Master_EM_W3_Theorem.lean
LEAN_PATH=. lean anti_vacuity_check.lean
```

### 2. Python / SymPy / SciPy Independent Verification

```bash
python3 verify/verify_all_methods_1e12.py
python3 verify/step3_coupled_4x4_and_cones.py
python3 verify/step4_shapiro_cemz_controls.py
```

### 3. LaTeX Manuscript Build

```bash
cd paper && pdflatex -interaction=nonstopmode main.tex && pdflatex -interaction=nonstopmode main.tex
```
