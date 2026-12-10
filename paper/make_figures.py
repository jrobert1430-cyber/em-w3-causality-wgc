#!/usr/bin/env python3
"""
Generate publication-grade vector PDF figures for:
  "Causality, Positivity, and the Weak Gravity Conjecture in Einstein--Maxwell Theory
   with Cubic Weyl Curvature" (Goal G1 / DOI-65)

Reads verified numerical outputs directly from verify/*.json and uses exact analytical
formulas certified in Master_EM_W3_Theorem.lean.

Usage:
  uv run --with matplotlib --with numpy --with scipy python3 paper/make_figures.py
"""
from __future__ import annotations

import json
import math
from pathlib import Path

import matplotlib as mpl
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.patches import Polygon
from mpl_toolkits.axes_grid1.inset_locator import inset_axes

ROOT = Path(__file__).resolve().parent.parent
VERIFY_DIR = ROOT / "verify"
FIG_DIR = ROOT / "paper" / "figures"
FIG_DIR.mkdir(parents=True, exist_ok=True)


def configure_style() -> None:
    mpl.rcParams.update(
        {
            "font.family": "serif",
            "font.serif": ["CMU Serif", "DejaVu Serif", "Times New Roman"],
            "mathtext.fontset": "cm",
            "font.size": 10.5,
            "axes.titlesize": 11.5,
            "axes.labelsize": 11.0,
            "xtick.labelsize": 9.8,
            "ytick.labelsize": 9.8,
            "legend.fontsize": 8.8,
            "axes.linewidth": 0.9,
            "lines.linewidth": 1.9,
            "xtick.direction": "in",
            "ytick.direction": "in",
            "xtick.top": True,
            "ytick.right": True,
            "xtick.minor.visible": True,
            "ytick.minor.visible": True,
            "grid.alpha": 0.28,
            "grid.linestyle": "--",
            "grid.linewidth": 0.6,
            "savefig.bbox": "tight",
            "savefig.pad_inches": 0.06,
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
        }
    )


# Okabe-Ito colorblind-safe palette
C_BLUE = "#0072B2"
C_VERM = "#D55E00"
C_TEAL = "#009E73"
C_PURP = "#CC79A7"
C_AMBER = "#E69F00"
C_SKY = "#56B4E9"
C_DARK = "#222222"
C_GRAY = "#666666"


def make_fig1() -> Path:
    """
    Figure 1:
      (a) Local radial graviton speed shift delta c_r^2(r) relative to g_bar on Extremal RN
          and Schwarzschild (common mass scale r / (G M_BH)), showing horizon zeros and the
          Extremal RN radial sign flip at r = (5/3) r_ext.
      (b) Tangential (sin^2 psi = 1) coupled hybrid sector traces Tr_x, Tr_+ and their
          isotropic average (Tr_x + Tr_+)/2 on Extremal RN, with inset showing the exact
          total-derivative primitive F(r; b) vanishing at turning point r_t and infinity.
    """
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.4, 4.35))
    fig.subplots_adjust(wspace=0.28)

    # --- Panel (a): Local radial speed shift ---
    # Common units: G M_BH = 1 => r_ext = 1 (ExtRN), r_s = 2 (Schw).
    r_rn = np.linspace(1.0, 4.6, 800)
    x_rn = 2.0 / r_rn
    y_rn = 1.0 / (r_rn**2)
    f0_rn = (1.0 - 1.0 / r_rn) ** 2
    dc_r_rn = -96.0 * f0_rn * (3.0 * x_rn - 10.0 * y_rn) / (r_rn**4)

    r_sw = np.linspace(2.0, 4.6, 600)
    x_sw = 2.0 / r_sw
    f0_sw = 1.0 - x_sw
    dc_r_sw = -288.0 * x_sw * f0_sw / (r_sw**4)

    ax1.axhline(0.0, color=C_DARK, lw=0.85, ls="-", zorder=1)
    # Shade positive bulk region 1 < r/r_ext < 5/3
    mask_pos = r_rn <= (5.0 / 3.0)
    ax1.fill_between(
        r_rn[mask_pos],
        0.0,
        dc_r_rn[mask_pos],
        color=C_VERM,
        alpha=0.14,
        label=r"ExtRN bulk $\delta c_r^2 > 0$ ($1 < r/r_{\mathrm{ext}} < 5/3$)",
    )
    ax1.plot(r_rn, dc_r_rn, color=C_BLUE, lw=2.1, label=r"Extremal RN ($r_Q = r_{\mathrm{ext}}$)")
    ax1.plot(r_sw, dc_r_sw, color=C_VERM, lw=2.0, ls="--", label=r"Schwarzschild ($r_Q = 0$)")

    # Key markers
    ax1.scatter([1.0, 5.0 / 3.0, 2.0], [0.0, 0.0, -0.75], color=C_BLUE, s=28, zorder=5)
    ax1.scatter([2.0, 3.0], [0.0, -64.0 / 81.0], color=C_VERM, s=28, marker="s", zorder=5)

    # Clean annotations
    ax1.annotate(
        r"Horizon $f_0=0$" + "\n" + r"($r=r_{\mathrm{ext}}$)",
        xy=(1.0, 0.0),
        xytext=(1.06, -1.05),
        fontsize=8.3,
        color=C_BLUE,
        arrowprops=dict(arrowstyle="->", color=C_BLUE, lw=0.85),
    )
    ax1.annotate(
        r"Sign flip $r=\frac{5}{3}r_{\mathrm{ext}}$",
        xy=(5.0 / 3.0, 0.0),
        xytext=(1.88, 0.72),
        fontsize=8.5,
        color=C_DARK,
        arrowprops=dict(arrowstyle="->", color=C_DARK, lw=0.85),
    )
    ax1.annotate(
        r"Schw. $r_s=2M$",
        xy=(2.0, 0.0),
        xytext=(2.32, 0.30),
        fontsize=8.3,
        color=C_VERM,
        arrowprops=dict(arrowstyle="->", color=C_VERM, lw=0.85),
    )
    ax1.annotate(
        r"Schw. $r_{\mathrm{ph}}=3M$" + "\n" + r"($-64/81$)",
        xy=(3.0, -64.0 / 81.0),
        xytext=(3.28, -1.22),
        fontsize=8.3,
        color=C_VERM,
        arrowprops=dict(arrowstyle="->", color=C_VERM, lw=0.85),
    )

    ax1.set_xlim(0.92, 4.6)
    ax1.set_ylim(-1.45, 2.75)
    ax1.set_xlabel(r"Radius $r / (G M_{\mathrm{BH}})$")
    ax1.set_ylabel(r"$\delta c_r^2(r) \; / \; [\beta_3\kappa^2 / (G M_{\mathrm{BH}})^4]$")
    ax1.set_title(r"(a) Local Radial Speed Shift $\delta c_r^2(r)$ Relative to $\bar g$")
    ax1.grid(True)
    ax1.legend(loc="upper right", frameon=True, framealpha=0.94, edgecolor="#CCCCCC")

    # --- Panel (b): Extremal RN angular traces & exact total-derivative primitive ---
    r_b = np.linspace(1.55, 4.6, 700)
    xb = 2.0 / r_b
    yb = 1.0 / (r_b**2)
    f0b = (1.0 - 1.0 / r_b) ** 2
    c0b = -96.0 * f0b * (3.0 * xb - 10.0 * yb)
    tr_x = (c0b + 24.0 * (60.0 * xb - 174.0 * yb - 69.0 * xb**2 + 277.0 * xb * yb - 224.0 * yb**2)) / (r_b**4)
    tr_p = (c0b + 24.0 * (-30.0 * xb + 78.0 * yb + 36.0 * xb**2 - 137.0 * xb * yb + 112.0 * yb**2)) / (r_b**4)
    tr_avg = 0.5 * (tr_x + tr_p)

    ax2.axhline(0.0, color=C_DARK, lw=0.85, zorder=1)
    ax2.axvline(2.0, color=C_GRAY, lw=0.9, ls=":", zorder=1)
    ax2.plot(r_b, tr_x, color=C_BLUE, lw=2.1, label=r"$\mathrm{Tr}_\times(r, \psi=\pi/2)$ (odd)")
    ax2.plot(r_b, tr_p, color=C_VERM, lw=2.1, label=r"$\mathrm{Tr}_+(r, \psi=\pi/2)$ (even)")
    ax2.plot(
        r_b,
        tr_avg,
        color=C_TEAL,
        lw=1.9,
        ls="--",
        label=r"Isotropic avg. $\frac{1}{2}(\mathrm{Tr}_\times + \mathrm{Tr}_+)$",
    )

    ax2.scatter([2.0, 2.0, 2.0], [27.0 / 8.0, -27.0 / 8.0, 0.0], color=[C_BLUE, C_VERM, C_TEAL], s=32, zorder=5)
    ax2.annotate(
        r"$r_{\mathrm{ph}}=2r_{\mathrm{ext}}:$" + "\n" + r"$\mathrm{Tr}_\times = +\frac{27}{8}$",
        xy=(2.0, 27.0 / 8.0),
        xytext=(1.63, 5.35),
        fontsize=8.6,
        color=C_BLUE,
        arrowprops=dict(arrowstyle="->", color=C_BLUE, lw=0.85),
    )
    ax2.annotate(
        r"$\mathrm{Tr}_+ = -\frac{27}{8}$",
        xy=(2.0, -27.0 / 8.0),
        xytext=(2.25, -5.25),
        fontsize=8.6,
        color=C_VERM,
        arrowprops=dict(arrowstyle="->", color=C_VERM, lw=0.85),
    )

    ax2.set_xlim(1.55, 4.6)
    ax2.set_ylim(-7.1, 8.1)
    ax2.set_xlabel(r"Radius $r / r_{\mathrm{ext}}$ (Extremal RN, $\sin^2\psi = 1$)")
    ax2.set_ylabel(r"Coupled Sector Trace $/ \; (\beta_3\kappa^2 / r_{\mathrm{ext}}^4)$")
    ax2.set_title(r"(b) Hybrid Sector Traces & Total-Derivative Cancellation")
    ax2.grid(True)
    ax2.legend(loc="lower right", frameon=True, framealpha=0.94, edgecolor="#CCCCCC", fontsize=8.2)

    # Inset: exact total-derivative primitive F(r; b) vanishing at r_t and infinity
    ax_in = inset_axes(ax2, width="41%", height="32%", loc="upper right", borderpad=1.35)
    b_val = 4.2
    rt = 0.5 * (b_val + math.sqrt(b_val * (b_val - 4.0)))
    r_in = np.linspace(rt, 12.0, 500)
    f0_in = (1.0 - 1.0 / r_in) ** 2
    rad_in = np.sqrt(np.maximum(0.0, 1.0 - f0_in * (b_val**2) / (r_in**2)))
    F_prim = (144.0 / (r_in**4) - 192.0 / (r_in**5)) * rad_in
    ax_in.plot(r_in, F_prim, color=C_TEAL, lw=1.6)
    ax_in.fill_between(r_in, 0.0, F_prim, color=C_TEAL, alpha=0.16)
    ax_in.axhline(0.0, color=C_DARK, lw=0.6)
    ax_in.scatter([rt], [0.0], color=C_DARK, s=18, zorder=5)
    ax_in.set_xlim(rt - 0.3, 12.0)
    ax_in.set_ylim(-0.08, 0.72)
    ax_in.set_xlabel(r"$r/r_{\mathrm{ext}}$", fontsize=7.6, labelpad=1)
    ax_in.set_ylabel(r"$F(r;b)$", fontsize=7.6, labelpad=1)
    ax_in.text(
        0.54,
        0.84,
        r"Primitive ($b=4.2\,r_{\mathrm{ext}}$): $[F]_{r_t}^\infty=0$",
        transform=ax_in.transAxes,
        ha="center",
        va="center",
        fontsize=7.0,
        bbox=dict(boxstyle="round,pad=0.16", fc="white", ec="none", alpha=0.85),
    )
    ax_in.tick_params(labelsize=7.2)
    ax_in.grid(True, alpha=0.25)

    out_path = FIG_DIR / "fig1_radial_and_birefringence.pdf"
    fig.savefig(out_path)
    plt.close(fig)
    return out_path


def make_fig2() -> Path:
    """
    Figure 2:
      (a) Exact phase diagram in projective EFT coordinates (t = a_1/(a_1+a_2), B_3/(a_1+a_2))
          showing the causal grazing-orbit strip C_ph,hyb^(W^3), the exact two-sided IFF WGC
          restoration polygon -8.27957 a_2 <= B_3 <= +0.66272 a_1, the two obstruction wedges,
          and certified Lean witnesses W1, W2.
      (b) Dyonic WGC shift W^(W^3)(theta_d) vs. dyonic angle theta_d in [0, pi/2] for W1, W2,
          and the two saturated boundary configurations (theta_d=0 for B_3>0; interior angle
          theta_d* ~ 0.220 pi for B_3<0).
    """
    with open(VERIFY_DIR / "step3_coupled_cones.json") as f:
        s3 = json.load(f)

    r_pos = float(s3["restoration_bounds"]["pos_B3_max_ratio_float"])  # 112/169 = 0.66272189...
    r_neg = float(s3["restoration_bounds"]["neg_B3_max_ratio_absB3_over_a2_float"])  # 8.27956958...

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.5, 4.45))
    fig.subplots_adjust(wspace=0.27)

    # --- Panel (a): Projective EFT slice (t = a1/(a1+a2), b = B3/(a1+a2)) ---
    t = np.linspace(0.0, 1.0, 600)
    b_causal_hi = (32.0 / 27.0) * (1.0 - t)
    b_causal_lo = -(32.0 / 27.0) * t

    b_wgc_hi = r_pos * t
    b_wgc_lo = -r_neg * (1.0 - t)

    # Intersection points on the causal parallelogram
    # Upper intersection: (32/27)(1 - t) = (112/169) t
    t_hi_int = (32.0 / 27.0) / (32.0 / 27.0 + r_pos)
    b_hi_int = r_pos * t_hi_int
    # Lower intersection: -(32/27) t = -r_neg (1 - t)
    t_lo_int = r_neg / (r_neg + 32.0 / 27.0)
    b_lo_int = -(32.0 / 27.0) * t_lo_int

    # Safe restored region: max(b_causal_lo, b_wgc_lo) <= b <= min(b_causal_hi, b_wgc_hi)
    safe_hi = np.minimum(b_causal_hi, b_wgc_hi)
    safe_lo = np.maximum(b_causal_lo, b_wgc_lo)

    # Fill restored region (teal)
    ax1.fill_between(
        t,
        safe_lo,
        safe_hi,
        color=C_TEAL,
        alpha=0.24,
        label=r"IFF WGC restored ($C_{\mathrm{ph,hyb}}^{(W^3)} \subseteq C_{\mathrm{WGC}}^{(W^3)}$)",
    )
    # Fill B3 > 0 obstruction wedge (vermilion)
    m_pos = t <= t_hi_int
    ax1.fill_between(
        t[m_pos],
        b_wgc_hi[m_pos],
        b_causal_hi[m_pos],
        color=C_VERM,
        alpha=0.25,
        label=r"Obstruction ($C_{\mathrm{ph,hyb}}^{(W^3)} \nsubseteq C_{\mathrm{WGC}}^{(W^3)}$)",
    )
    # Fill B3 < 0 obstruction wedge (vermilion, same legend)
    m_neg = t >= t_lo_int
    ax1.fill_between(t[m_neg], b_causal_lo[m_neg], b_wgc_lo[m_neg], color=C_VERM, alpha=0.25)

    # Causal strip boundary
    ax1.plot(t, b_causal_hi, color=C_DARK, lw=1.7, label=r"$C_{\mathrm{ph,hyb}}^{(W^3)}$ boundary ($\pm \frac{32}{27}$)")
    ax1.plot(t, b_causal_lo, color=C_DARK, lw=1.7)
    ax1.plot([0.0, 0.0], [0.0, 32.0 / 27.0], color=C_DARK, lw=1.7)
    ax1.plot([1.0, 1.0], [-32.0 / 27.0, 0.0], color=C_DARK, lw=1.7)

    # Exact IFF WGC restoration boundary lines
    ax1.plot(t[m_pos], b_wgc_hi[m_pos], color=C_BLUE, lw=2.2, ls="-", label=r"Sharp IFF ($+\frac{112}{169}a_1$, $-8.280\,a_2$)")
    ax1.plot(t[m_neg], b_wgc_lo[m_neg], color=C_BLUE, lw=2.2, ls="-")
    ax1.axhline(0.0, color=C_GRAY, lw=0.95, ls="--")

    # Certified Lean witnesses W1 and W2
    # W1 = (0, 27/16, 9/4, +1) => t = 0, b = 16/27
    # W2 = (27/32, 0, 0, -1)   => t = 1, b = -32/27
    ax1.scatter([0.0, 1.0], [16.0 / 27.0, -32.0 / 27.0], color=C_VERM, edgecolor="black", s=60, zorder=6, marker="D")
    ax1.annotate(
        r"Witness $W_1$" + "\n" + r"$\mathcal{W}(0)=-\frac{169}{336}$",
        xy=(0.0, 16.0 / 27.0),
        xytext=(0.12, 0.56),
        fontsize=8.2,
        color=C_VERM,
        fontweight="bold",
        arrowprops=dict(arrowstyle="->", color=C_VERM, lw=0.95),
    )
    ax1.annotate(
        r"Witness $W_2$" + "\n" + r"$\mathcal{W}(\frac{\pi}{4})=-\frac{5}{84}$",
        xy=(1.0, -32.0 / 27.0),
        xytext=(0.45, -1.25),
        fontsize=8.2,
        color=C_VERM,
        fontweight="bold",
        arrowprops=dict(arrowstyle="->", color=C_VERM, lw=0.95),
    )
    ax1.annotate(
        r"$B_3 = +\frac{112}{169}\,a_1$",
        xy=(0.40, r_pos * 0.40),
        xytext=(0.30, 0.08),
        fontsize=8.4,
        color=C_BLUE,
        arrowprops=dict(arrowstyle="->", color=C_BLUE, lw=0.85),
    )
    ax1.annotate(
        r"$B_3 = -8.27957\,a_2$",
        xy=(0.94, -r_neg * 0.06),
        xytext=(0.48, -0.45),
        fontsize=8.4,
        color=C_BLUE,
        arrowprops=dict(arrowstyle="->", color=C_BLUE, lw=0.85),
    )
    ax1.text(0.32, -0.14, r"$B_3 = 0$ (pure dim-8)", fontsize=7.9, color=C_GRAY)

    ax1.set_xlim(-0.05, 1.05)
    ax1.set_ylim(-1.38, 1.48)
    ax1.set_xlabel(r"Coupling asymmetry $t = a_1 / (a_1 + a_2)$ ($a_1, a_2 \geq 0$)")
    ax1.set_ylabel(r"Normalized cubic coupling $B_3 / (a_1 + a_2)$")
    ax1.set_title(r"(a) Hybrid Cone $C_{\mathrm{ph,hyb}}^{(W^3)}$ vs. Two-Sided WGC Window")
    ax1.grid(True)
    ax1.legend(loc="upper right", fontsize=7.2, frameon=True, framealpha=0.95, edgecolor="#CCCCCC")

    # --- Panel (b): W^(W^3)(theta_d) vs dyonic angle ---
    th = np.linspace(0.0, 0.5 * math.pi, 600)
    c2 = np.cos(2.0 * th)
    s2 = np.sin(2.0 * th)

    def W_curve(a1: float, a2: float, A3: float, B3: float) -> np.ndarray:
        return a1 * (c2**2) + a2 * (s2**2) - 0.25 * A3 * c2 + (5.0 / 84.0) * B3

    # 1. Witness W1: (0, 27/16, 9/4, +1) -> W(0) = -169/336 = -0.5030
    w1_y = W_curve(0.0, 27.0 / 16.0, 9.0 / 4.0, 1.0)
    # 2. Witness W2: (27/32, 0, 0, -1) -> W(pi/4) = -5/84 = -0.0595
    w2_y = W_curve(27.0 / 32.0, 0.0, 0.0, -1.0)
    # 3. Sharp B3 > 0 boundary: a1 = 169/336, B3 = 112/336 = 1/3, a2 = (169+283.5?) -> exact saturation:
    #    From theorem_3f: a1 = 169, B3 = 112, a2 = 169 + 81*112/48 = 358, A3 = (128*169 + 108*112)/48 = 702.6667
    #    Scale down by 1/336 so values are O(1)!
    sc_p = 1.0 / 336.0
    bp_y = W_curve(169.0 * sc_p, 358.0 * sc_p, (128.0 * 169.0 + 108.0 * 112.0) / 48.0 * sc_p, 112.0 * sc_p)
    # 4. Sharp B3 < 0 boundary: B3 = -1, a2 = 1/r_neg = 0.1207792..., a1 = a2 + 27/16, A3 = (8/3)*a2 + 9/4
    a2_neg = 1.0 / r_neg
    a1_neg = a2_neg + 27.0 / 16.0
    A3_neg = (8.0 / 3.0) * a2_neg + 9.0 / 4.0
    bn_y = W_curve(a1_neg, a2_neg, A3_neg, -1.0)
    x_star = (16.0 / 81.0) * a2_neg + 1.0 / 6.0
    th_star = 0.5 * math.acos(x_star)

    ax2.axhline(0.0, color=C_DARK, lw=1.0, ls="-", zorder=1)
    ax2.axhspan(-0.70, 0.0, color=C_VERM, alpha=0.07, zorder=0)

    ax2.plot(th / math.pi, w1_y, color=C_VERM, lw=2.1, label=r"Witness $W_1$ ($B_3=+1$): $\min \mathcal{W} = -\frac{169}{336}$")
    ax2.plot(th / math.pi, w2_y, color=C_AMBER, lw=2.0, ls="--", label=r"Witness $W_2$ ($B_3=-1$): $\min \mathcal{W} = -\frac{5}{84}$")
    ax2.plot(th / math.pi, bp_y, color=C_BLUE, lw=2.0, label=r"Boundary $B_3=+\frac{112}{169}a_1$ (tangent at $\theta_d=0$)")
    ax2.plot(
        th / math.pi,
        bn_y,
        color=C_TEAL,
        lw=2.1,
        ls="-.",
        label=r"Boundary $B_3=-8.280\,a_2$ (tangent at $\theta_d^*\approx 0.220\pi$)",
    )

    ax2.scatter([0.0, 0.25, 0.0, th_star / math.pi], [-169.0 / 336.0, -5.0 / 84.0, 0.0, 0.0],
                color=[C_VERM, C_AMBER, C_BLUE, C_TEAL], edgecolor="black", s=36, zorder=6)

    ax2.annotate(
        r"Interior tangency $\theta_d^*$",
        xy=(th_star / math.pi, -0.015),
        xytext=(0.11, -0.34),
        fontsize=8.3,
        color=C_TEAL,
        fontweight="bold",
        arrowprops=dict(arrowstyle="->", color=C_TEAL, lw=0.95),
    )
    ax2.text(0.32, -0.58, r"WGC Violated ($\mathcal{W} < 0$)", fontsize=8.8, color=C_VERM, fontweight="bold")

    ax2.set_xlim(-0.015, 0.515)
    ax2.set_ylim(-0.68, 2.75)
    ax2.set_xticks([0.0, 0.125, 0.25, 0.375, 0.5])
    ax2.set_xticklabels([r"$0$", r"$\pi/8$", r"$\pi/4$", r"$3\pi/8$", r"$\pi/2$"])
    ax2.set_xlabel(r"Dyonic angle $\theta_d$ ($Q_e = Q\cos\theta_d,\; Q_m = Q\sin\theta_d$)")
    ax2.set_ylabel(r"WGC Shift $\mathcal{W}^{(W^3)}(\theta_d)$")
    ax2.set_title(r"(b) Dyonic Angle Profile & Sharp Boundary Saturation")
    ax2.grid(True)
    ax2.legend(loc="upper left", fontsize=7.6, frameon=True, framealpha=0.94, edgecolor="#CCCCCC")

    out_path = FIG_DIR / "fig2_hybrid_cone_vs_wgc.pdf"
    fig.savefig(out_path)
    plt.close(fig)
    return out_path


def make_fig3() -> Path:
    """
    Figure 3:
      Log-log resolvability phase diagram Delta Phi(x) vs x = r_ph M_UV comparing:
      (a) Pure-birefringence W^3 advances relative to g_bar at L=10 CEMZ boundary
          (Schw asymp 14.71 / local 11.10; ExtRN hyb asymp 9.25 / local 6.29) and
          UV Controls 3 (Bosonic String KLT, x_crit=3.46) & 4f (1-Loop Vector).
      (b) Uncompensated alpha_3 WFF advances at L=10 CEMZ boundary (Schw 206.6 / 91.7;
          ExtRN 270.9 / 98.8) vs Control 2 (Heterotic KK: local peak 0.736 < 1, asymp 9.81)
          and Control 4f (1-Loop Vector).
    """
    with open(VERIFY_DIR / "step4_shapiro_cemz.json") as f:
        s4 = json.load(f)

    cr = s4["crossovers_L10"]
    lp = s4["log_prefactors_rph_units"]
    C_schw_w3 = lp["C_schw_w3"]
    C_extrn_hyb = lp["C_extrn_hyb"]
    C_schw_a3 = lp["C_schw_a3"]
    C_extrn_a3 = lp["C_extrn_a3"]

    tb3_L10 = 7.10037
    a3_L10 = 5.0720
    tb3_klt = 1.0 / 6.0
    a3_het = 0.5
    # Control 4f (e=1, m=M_Pl vector — upper envelope of 1-loop charged matter)
    c4f = [r for r in s4["uv_controls"] if "4f" in r["name"]][0]
    tb3_4f = c4f["abs_tilde_beta3"]
    a3_4f = c4f["abs_a3_Muv2"]

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.5, 4.55))
    fig.subplots_adjust(wspace=0.25)

    # --- Panel (a): Pure-birefringence W^3 ---
    x1 = np.logspace(np.log10(1.5), np.log10(120.0), 600)
    dphi_sw_as = (C_schw_w3 * tb3_L10) * np.log(math.sqrt(3.0) * x1) / (x1**3)
    dphi_sw_lo = (C_schw_w3 * tb3_L10 / math.sqrt(3.0)) * np.log(x1) / (x1**3)
    dphi_rn_as = (C_extrn_hyb * tb3_L10) * np.log(2.0 * x1) / (x1**3)
    dphi_rn_lo = (C_extrn_hyb * tb3_L10 * 0.5) * np.log(x1) / (x1**3)
    dphi_klt_as = (C_schw_w3 * tb3_klt) * np.log(math.sqrt(3.0) * x1) / (x1**3)
    dphi_klt_lo = (C_schw_w3 * tb3_klt / math.sqrt(3.0)) * np.log(x1) / (x1**3)
    dphi_4f_as = (C_schw_w3 * tb3_4f) * np.log(math.sqrt(3.0) * x1) / (x1**3)

    ax1.axhspan(1.0, 2e3, color=C_VERM, alpha=0.07, zorder=0)
    ax1.axhline(1.0, color=C_DARK, lw=1.2, ls="--", zorder=2)

    ax1.loglog(x1, dphi_sw_as, color=C_BLUE, lw=2.1, label=r"$L=10$ CEMZ Schw. asymp. ($x_{\mathrm{crit}}=14.71$)")
    ax1.loglog(x1, dphi_sw_lo, color=C_BLUE, lw=1.8, ls="--", label=r"$L=10$ CEMZ Schw. local ($x_{\mathrm{crit}}=11.10$)")
    ax1.loglog(x1, dphi_rn_as, color=C_TEAL, lw=2.0, label=r"$L=10$ CEMZ ExtRN hyb. asymp. ($x_{\mathrm{crit}}=9.25$)")
    ax1.loglog(x1, dphi_rn_lo, color=C_TEAL, lw=1.7, ls="--", label=r"$L=10$ CEMZ ExtRN hyb. local ($x_{\mathrm{crit}}=6.29$)")
    ax1.loglog(x1, dphi_klt_as, color=C_AMBER, lw=2.0, label=r"Control 3: Bosonic KLT asymp. ($x_{\mathrm{crit}}=3.46$)")
    ax1.loglog(x1, dphi_klt_lo, color=C_AMBER, lw=1.5, ls=":", label=r"Control 3: Bosonic KLT local ($x_{\mathrm{crit}}=2.18$)")
    ax1.loglog(x1, dphi_4f_as, color=C_PURP, lw=1.8, ls="-.", label=r"Control 4f: 1-Loop $W^\pm$ ($e=1,m=M_{\mathrm{Pl}}$)")

    # Mark critical points on Delta Phi = 1
    xcs = [
        (cr["Schw W^3 (asymptotic w<=M_UV)"]["x_crit"], C_BLUE),
        (cr["Schw W^3 (local w_loc<=M_UV)"]["x_crit"], C_BLUE),
        (cr["ExtRN W^3 hyb (asymptotic w<=M_UV)"]["x_crit"], C_TEAL),
        (cr["ExtRN W^3 hyb (local w_loc<=M_UV)"]["x_crit"], C_TEAL),
        (3.4575987, C_AMBER),
    ]
    for xv, col in xcs:
        ax1.scatter([xv], [1.0], color=col, edgecolor="black", s=34, zorder=6)

    ax1.axvline(15.0, color=C_BLUE, lw=0.85, ls=":", alpha=0.7)
    ax1.text(16.2, 65.0, r"Macroscopic EFT" + "\n" + r"$x \geq 15$: $\Delta\Phi < 1$" + "\n" + r"(Lean Thm. 4b)",
             fontsize=8.0, color=C_BLUE, bbox=dict(boxstyle="round,pad=0.25", fc="white", ec=C_BLUE, alpha=0.9))
    ax1.text(24.0, 1.45, r"Resolvable ($\Delta\Phi \geq 1$)", fontsize=8.3, color=C_VERM, fontweight="bold")
    ax1.text(1.75, 2.2e-8, r"Controls 1 (Type II) & 2 (Het. KK): $\tilde\beta_3=0 \Rightarrow \Delta\Phi_{W^3}\equiv 0$",
             fontsize=7.4, color=C_GRAY, bbox=dict(boxstyle="round,pad=0.18", fc="white", ec="none", alpha=0.88))

    ax1.set_xlim(1.5, 120.0)
    ax1.set_ylim(1e-8, 2.0e3)
    ax1.set_xlabel(r"Black-hole EFT hierarchy $x = r_{\mathrm{ph}} M_{\mathrm{UV}}$")
    ax1.set_ylabel(r"Pure-Birefringence Phase Advance $\Delta\Phi_{W^3}(x)$")
    ax1.set_title(r"(a) Cubic Weyl $W^3$ vs. $L=10$ CEMZ Positivity ($\sim x^{-3}\ln x$)")
    ax1.grid(True, which="major")
    ax1.legend(loc="lower left", bbox_to_anchor=(0.0, 0.075), fontsize=7.2, frameon=True, framealpha=0.95, edgecolor="#CCCCCC")

    # --- Panel (b): Uncompensated alpha_3 WFF ---
    x2 = np.logspace(np.log10(1.5), np.log10(450.0), 600)
    a3_sw_as = (C_schw_a3 * a3_L10) * np.log(math.sqrt(3.0) * x2) / x2
    a3_sw_lo = (C_schw_a3 * a3_L10 / math.sqrt(3.0)) * np.log(x2) / x2
    a3_rn_as = (C_extrn_a3 * a3_L10) * np.log(2.0 * x2) / x2
    a3_rn_lo = (C_extrn_a3 * a3_L10 * 0.5) * np.log(x2) / x2
    a3_het_as = (C_schw_a3 * a3_het) * np.log(math.sqrt(3.0) * x2) / x2
    a3_het_lo = (C_schw_a3 * a3_het / math.sqrt(3.0)) * np.log(x2) / x2
    a3_4f_lo = (C_schw_a3 * a3_4f / math.sqrt(3.0)) * np.log(x2) / x2

    ax2.axhspan(1.0, 1e2, color=C_VERM, alpha=0.07, zorder=0)
    ax2.axhline(1.0, color=C_DARK, lw=1.2, ls="--", zorder=2)

    ax2.loglog(x2, a3_rn_as, color=C_TEAL, lw=2.0, label=r"$L=10$ ExtRN uncomp. asymp. ($x_{\mathrm{crit}}=270.9$)")
    ax2.loglog(x2, a3_sw_as, color=C_BLUE, lw=2.1, label=r"$L=10$ Schw. asymp. ($x_{\mathrm{crit}}=206.6$)")
    ax2.loglog(x2, a3_rn_lo, color=C_TEAL, lw=1.7, ls="--", label=r"$L=10$ ExtRN uncomp. local ($x_{\mathrm{crit}}=98.8$)")
    ax2.loglog(x2, a3_sw_lo, color=C_BLUE, lw=1.8, ls="--", label=r"$L=10$ Schw. local ($x_{\mathrm{crit}}=91.7$)")
    ax2.loglog(x2, a3_het_as, color=C_VERM, lw=1.9, ls=":", label=r"Control 2: Het. KK asymp. ($x_{\mathrm{crit}}=9.81$)")
    ax2.loglog(x2, a3_het_lo, color=C_VERM, lw=2.2, label=r"Control 2: Het. KK local (peak $0.736 < 1$)")
    ax2.loglog(x2, a3_4f_lo, color=C_PURP, lw=1.8, ls="-.", label=r"Control 4f: 1-Loop $W^\pm$ local ($e=1,m=M_{\mathrm{Pl}}$)")

    # Critical markers on Delta Phi = 1
    xcs2 = [
        (cr["Schw a3 WFF (asymptotic w<=M_UV)"]["x_crit"], C_BLUE),
        (cr["Schw a3 WFF (local w_loc<=M_UV)"]["x_crit"], C_BLUE),
        (cr["ExtRN a3 WFF uncomp (asymptotic w<=M_UV)"]["x_crit"], C_TEAL),
        (cr["ExtRN a3 WFF uncomp (local w_loc<=M_UV)"]["x_crit"], C_TEAL),
        (9.81, C_VERM),
    ]
    for xv, col in xcs2:
        ax2.scatter([xv], [1.0], color=col, edgecolor="black", s=34, zorder=6)

    # Mark local peak of Heterotic KK at x = e
    peak_het = (C_schw_a3 * a3_het / math.sqrt(3.0)) / math.e
    ax2.scatter([math.e], [peak_het], color=C_VERM, edgecolor="black", s=40, marker="^", zorder=6)
    ax2.annotate(
        f"Het. KK local peak\n{peak_het:.3f} < 1 (at $x=e$)",
        xy=(math.e, peak_het),
        xytext=(3.4, 0.032),
        fontsize=8.0,
        color=C_VERM,
        arrowprops=dict(arrowstyle="->", color=C_VERM, lw=0.9),
    )
    ax2.text(2.1, 32.0, r"Resolvable ($\Delta\Phi \geq 1$)", fontsize=8.3, color=C_VERM, fontweight="bold")
    ax2.text(1.75, 4.2e-6, r"Controls 1 (Type II) & 3 (Bosonic KLT): $\alpha_3=0 \Rightarrow \Delta\Phi_{\alpha_3}\equiv 0$",
             fontsize=7.4, color=C_GRAY, bbox=dict(boxstyle="round,pad=0.18", fc="white", ec="none", alpha=0.88))

    ax2.set_xlim(1.5, 450.0)
    ax2.set_ylim(2.5e-6, 1.2e2)
    ax2.set_xlabel(r"Black-hole EFT hierarchy $x = r_{\mathrm{ph}} M_{\mathrm{UV}}$")
    ax2.set_ylabel(r"Uncompensated $\alpha_3 WFF$ Phase Advance $\Delta\Phi_{\alpha_3}(x)$")
    ax2.set_title(r"(b) Contrast: Uncompensated $\alpha_3 WFF$ ($\sim x^{-1}\ln x$)")
    ax2.grid(True, which="major")
    ax2.legend(loc="lower left", bbox_to_anchor=(0.0, 0.075), fontsize=7.1, frameon=True, framealpha=0.95, edgecolor="#CCCCCC")

    out_path = FIG_DIR / "fig3_cemz_shapiro_controls.pdf"
    fig.savefig(out_path)
    plt.close(fig)
    return out_path


def main() -> None:
    configure_style()
    paths = [make_fig1(), make_fig2(), make_fig3()]
    for p in paths:
        print(f"Generated {p} ({p.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
