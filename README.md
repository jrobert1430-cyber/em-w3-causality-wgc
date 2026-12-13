# Causality, Positivity, and the Weak Gravity Conjecture in Einstein–Maxwell Theory with Cubic Weyl Curvature (`DOI-65`)

[![DOI](https://zenodo.org/badge/github/1491756113.svg)](https://doi.org/10.5281/zenodo.25069392)
[![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-Live%20Summary-38bdf8?style=flat-square&logo=github)](https://jrobert1430-cyber.github.io/em-w3-causality-wgc/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean%204.36.0-24%2F24%20Theorems%20%C2%B7%200%20sorry-4ade80?style=flat-square)](Master_EM_W3_Theorem.lean)

**Provenance:** Autonomous AI Research Agents (Heuristic Guidance & Curation: Josh Roberts — no human authorship of derivations, proofs, code, or prose; not yet human peer-reviewed)  
**Zenodo Archive:** Concept DOI [`10.5281/zenodo.25069392`](https://doi.org/10.5281/zenodo.25069392) · `v1.0.1` DOI [`10.5281/zenodo.25069393`](https://zenodo.org/records/25069393)  
**Date:** 2026-12-10  
**License:** Dual `Apache-2.0` (code, verification scripts, Lean 4 proofs) + `CC-BY-4.0` (manuscript & audit prose)

Self-contained journal-ready (`19`-page) manuscript, three publication-grade vector figures, live-audited 35-reference BibTeX bibliography, dual-method Python/SymPy verification suite, Blind-Critic certification, and zero-Mathlib **Lean 4.36.0** formal proof archive for Einstein–Maxwell effective field theory (EFT) augmented by parity-even cubic Weyl curvature $\beta_3 I_1(W)$ and dimension-8 operators $(\alpha_1, \alpha_2, \alpha_3)$.

> [!IMPORTANT]
> **Plain-English Bottom Line:** Around any Reissner–Nordström black hole, cubic Weyl curvature ($W^3$) shifts local radial graviton speeds relative to the corrected background metric $\bar g$, yet its isotropic scattering integral is an **exact total radial derivative**—forcing exact opposite-sign asymptotic birefringence ($\Delta T_{\mathrm{hyb},\times}^{\mathrm{pure}} + \Delta T_{\mathrm{hyb},+}^{\mathrm{pure}} \equiv 0$). At the extremal dyonic photon sphere ($r_{\mathrm{ph}} = 2 r_{\mathrm{ext}}$), grazing-orbit causality implies the Weak Gravity Conjecture **if and only if** $B_3$ lies inside the exact two-sided window $-8.27957\,a_2 \le B_3 \le +0.66272\,a_1$. Meanwhile, flat-space $L=10$ CEMZ positivity ($|\tilde\beta_3| \le 7.10037$) already keeps pure-birefringence $W^3$ Shapiro advances strictly unresolvable ($\Delta\Phi < 1$) for all macroscopic black holes ($r_{\mathrm{ph}} M_{\mathrm{UV}} \ge 15$ on Schwarzschild; $\ge 10$ on extremal RN hybrid).

![Overview](figures/overview.svg)

---

## Physical Summary

Higher-derivative cubic Weyl curvature $W^3$ is the leading parity-even purely gravitational EFT deformation in four dimensions. Its behavior around black holes has sustained two persistent confusions:

1. **Does a nonzero local radial graviton speed shift create an isotropic Shapiro time advance?**  
   No. Although the local radial speed shift $\delta c_r^2(r)$ relative to the $O(\beta_3)$-corrected background metric $\bar g$ is nonzero throughout the bulk ($r^4 \delta c_r^2 = -96 f_0 (3x - 10y)$), its contribution to the coupled polar/axial trace sum is an **exact total radial derivative**. When integrated from infinity to the turning point and back, the isotropic part cancels identically, enforcing exact opposite-sign asymptotic birefringence ($\Delta T_{\mathrm{hyb},\times}^{\mathrm{pure}} + \Delta T_{\mathrm{hyb},+}^{\mathrm{pure}} \equiv 0$) on every Reissner–Nordström (RN) black hole.
2. **Does black-hole grazing-orbit causality still enforce the Weak Gravity Conjecture (WGC), or beat flat-space $S$-matrix positivity?**  
   - At the extremal dyonic RN photon sphere ($r_{\mathrm{ph}} = 2 r_{\mathrm{ext}}$), grazing-orbit causality alone **fails** to imply dyonic WGC for *both* signs of $B_3 \neq 0$, and implies dyonic WGC **if and only if** $B_3$ lies inside the exact two-sided window

     $$-\left(\frac{1792}{429} + \frac{32\sqrt{27223}}{1287}\right) a_2 \le B_3 \le +\frac{112}{169}\, a_1 \qquad (-8.27957\,a_2 \le B_3 \le +0.66272\,a_1).$$

   - At the flat-space $L = 10$ CEMZ positivity boundary ($|\alpha_3 M_{\mathrm{UV}}^2| \le 5.0720$, $|\tilde\beta_3| \le 7.10037$), pure-birefringence $W^3$ Shapiro advances relative to $\bar g$ remain strictly unresolvable ($\Delta\Phi < 1$) for all macroscopic black holes ($r_{\mathrm{ph}} M_{\mathrm{UV}} \ge 15$ on Schwarzschild, $x_{\mathrm{crit}} = 14.7144$ asymptotic / $11.0987$ local; $\ge 10$ on extremal RN hybrid, $x_{\mathrm{crit}} = 9.2483$ asymptotic / $6.2944$ local).

---

## Verified Technical Specification & Explicit Scope Boundaries

- **Lean 4.36.0 Kernel Archive:** [`Master_EM_W3_Theorem.lean`](Master_EM_W3_Theorem.lean) (`1,093` LOC, `24/24` public theorems, `0 sorry`, `0` warnings, `0` Mathlib dependencies, standard axioms only, SHA-256 `0aede1207de9184e515ae1c4d09f53174ea5d5fcf589d7c06f2402cb76f06f36`) plus concrete-witness non-vacuity harness [`anti_vacuity_check.lean`](anti_vacuity_check.lean) (SHA-256 `e4e3cf078eefa56cdc2832d4730b18e603425d469cf2a2febd2ebe0b228d373b`).
- **Journal-Ready Manuscript & Vector Figures (`paper/`):**
  - [`paper/main.tex`](paper/main.tex) -> [`paper/main.pdf`](paper/main.pdf) (`19` pages, `0` LaTeX/BibTeX errors/warnings, `0` undefined refs, full derivations, 4-layer trust boundary, methodology & provenance disclosure, and Appendices A–B).
  - [`paper/references.bib`](paper/references.bib) (`35` live-verified references audited against arXiv & CrossRef APIs in [`audit/CITATION_AUDIT.md`](audit/CITATION_AUDIT.md)).
  - [`paper/make_figures.py`](paper/make_figures.py) -> [`paper/figures/fig1_radial_and_birefringence.pdf`](paper/figures/fig1_radial_and_birefringence.pdf), [`fig2_hybrid_cone_vs_wgc.pdf`](paper/figures/fig2_hybrid_cone_vs_wgc.pdf), [`fig3_cemz_shapiro_controls.pdf`](paper/figures/fig3_cemz_shapiro_controls.pdf).
- **Dual-Method Physics & Numerical Verification (`verify/`):**
  - [`method1_4d_covariant_eikonal.py`](verify/method1_4d_covariant_eikonal.py) + [`method2_rwz_exact.py`](verify/method2_rwz_exact.py) + [`verify_all_methods_1e12.py`](verify/verify_all_methods_1e12.py): Independent 4D covariant 5th-order Taylor jets vs. high-$\ell$ Regge–Wheeler–Zerilli master equations agreeing to `5.15e-11`–`1.81e-8` across Schwarzschild & RN channels.
  - [`step3_coupled_4x4_and_cones.py`](verify/step3_coupled_4x4_and_cones.py): Exact coupled hybrid cone $C_{\mathrm{ph,hyb}}^{(W^3)}$ and two-sided WGC window derivation (`49,323` Monte Carlo interior checks, `0` violations).
  - [`step4_shapiro_cemz_controls.py`](verify/step4_shapiro_cemz_controls.py): Exact Lambert-$W$ / strong-field Shapiro crossovers across the $L=10$ CEMZ island and all 4 physical UV controls (Type II superstring, Heterotic KK under $\omega_{\mathrm{loc}} \le M_{\mathrm{UV}}$, Bosonic string KLT $x_{\mathrm{crit}} = 3.46$, 1-loop charged matter $s = 0, \tfrac{1}{2}, 1$ on Schwarzschild).
- **Explicit Scope Boundaries:**
  1. Only the coupled sector traces $(\operatorname{Tr}_\times, \operatorname{Tr}_+) = (+\tfrac{27}{8}, -\tfrac{27}{8})$ are basis- and duality-invariant; standalone rank-1 photon shifts are not gauge-invariant observables.
  2. $C_{\mathrm{ph,hyb}}^{(W^3)}$ is strictly the asymptotic grazing-orbit ($b \to b_{\mathrm{ph}}^+$, $C_{\log} \ge 0$) causality cone; pointwise local subluminality collapses to $B_3 = 0$.
  3. Spinning Kerr–Newman backgrounds and quartic $W^4$ operators lie outside the proved scope.

---

## Repository Layout

- `Makefile` — One-command reproduction targets (`verify-lean`, `verify-py`, `figures`, `paper`, `all`, `clean`).
- `Master_EM_W3_Theorem.lean` — Zero-Mathlib Lean 4.36.0 master theorem file (`24/24` theorems).
- `anti_vacuity_check.lean` — Independent concrete-witness instantiation harness for all `24/24` theorems.
- `lean-toolchain`, `lakefile.toml` — Pinned Lean `v4.36.0` toolchain and Lake build descriptor.
- `figures/overview.svg`, `docs/index.html`, `docs/overview.svg` — Dark-mode visual summary SVG and live GitHub Pages site.
- `paper/main.tex`, `paper/references.bib`, `paper/main.pdf`, `paper/make_figures.py`, `paper/figures/*.pdf` — Journal-ready LaTeX manuscript, audited BibTeX bibliography, figure generator, vector PDF figures, and compiled 19-page PDF.
- `verify/` — Standalone Python/SymPy/SciPy verification scripts, regenerated JSON outputs, and `verification_receipt.json`.
- `audit/CRITIC_G1_SIGNOFF.md`, `audit/REPORT_G1.md`, `audit/CITATION_AUDIT.md` — Blind-Critic sign-off (`CERTIFIED`, `0 P0 / 0 P1`), technical dossier, and live-verified citation audit.
- `CITATION.cff`, `LICENSE` — Citation metadata and dual Apache-2.0 / CC-BY-4.0 license.

---

## One-Command Reproduction (`Makefile`)

Run the entire verification, figure-generation, and LaTeX build pipeline:

```bash
make all
```

Or run individual stages:

```bash
make verify-lean   # Compile Master_EM_W3_Theorem.lean + anti_vacuity_check.lean & print SHA-256
make verify-py     # Run all three Python/SymPy/SciPy verification engines in verify/
make figures       # Regenerate all 3 vector PDF figures via uv + matplotlib/numpy/scipy
make paper         # Build paper/main.pdf via pdflatex + bibtex + pdflatex x2
```

---

## Assumptions, Verification & How to Challenge / Reproduce

1. **Formal Lean 4.36.0 Verification (`0` Mathlib, `0 sorry`):**
   Build with Lake or the `Makefile` target, then verify checksums and axioms:

   ```bash
   lake build
   make verify-lean
   ```

   Expected SHA-256 checksums:
   - `Master_EM_W3_Theorem.lean`: `0aede1207de9184e515ae1c4d09f53174ea5d5fcf589d7c06f2402cb76f06f36`
   - `anti_vacuity_check.lean`: `e4e3cf078eefa56cdc2832d4730b18e603425d469cf2a2febd2ebe0b228d373b`

2. **Dual-Method Symbolic & Numerical Verification:**
   Run all three standalone verification scripts directly with `uv` (or `make verify-py`):

   ```bash
   uv run --with numpy --with scipy --with sympy python3 verify/verify_all_methods_1e12.py
   uv run --with numpy --with scipy --with sympy python3 verify/step3_coupled_4x4_and_cones.py
   uv run --with numpy --with scipy --with sympy python3 verify/step4_shapiro_cemz_controls.py
   ```

3. **Explicit Trust Boundary & How to Challenge:**
   - **Kernel vs. Physics Bridge:** Lean 4.36.0 certifies all integer/rational polynomial identities, cone equivalences, sharp two-sided IFF bounds (`theorem_3c`–`3g`), and rational Shapiro unresolvability thresholds (`theorem_4a`–`4d`, `5a`–`5d`). External inputs documented in [`audit/REPORT_G1.md`](audit/REPORT_G1.md) and [`audit/CRITIC_G1_SIGNOFF.md`](audit/CRITIC_G1_SIGNOFF.md) are: (i) 4D covariant & RWZ derivations of the dispersion polynomials, (ii) continuity lifting from Pythagorean/rational points to $\theta_d \in \mathbb{R}$, (iii) `Real.log` concavity anchors ($\ln 26 < 3.26, \dots, \ln 3 < 1.10$), and (iv) the $L=10$ CEMZ SDP bounds ($5.0720$, $7.10037$).
   - **Falsification Hooks:** Any challenge can independently audit (a) `verify/verify_all_methods_1e12.py` for diffeomorphism/gauge invariance of the 4D covariant jet vs. high-$\ell$ RWZ potentials, (b) `verify/step3_coupled_4x4_and_cones.py` for the $4 \times 4$ Gertsenshtein reduction (`max_4x4_vs_Mhyb_err = 2.28e-4`) and obstruction witnesses $W_1, W_2$, (c) `verify/step4_shapiro_cemz_controls.py` for Schwinger-pair validity ($e E_0 \ll m^2$) and local vs. asymptotic cutoff sensitivity, and (d) `Master_EM_W3_Theorem.lean` via `#print axioms` and `anti_vacuity_check.lean`.
