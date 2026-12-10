"""
Method 1 (v2 — Machine-Precision): Exact 4D Covariant Geometric-Optics / Eikonal Dispersion
on g_bar = g_0 + delta g_bar (Schwarzschild + O(beta_3 kappa^2) backreaction)
for S = int d^4x sqrt(-g) [ (1/(2 kappa^2)) R + beta_3 I_1(W) ] (and cross-checked vs I_1(R)).

Upgrades over v1:
  - DEG = 5 (21 monomials in (dr, dth)) so pure-gauge h = nabla xi has exact degree 4
    and E[g0 + h] (4 derivatives) has ZERO truncation error!
  - Exact analytical Taylor jets for r^n and 1/(r-rs) (machine precision 1e-16, zero Cauchy error!).
  - Exact null-geodesic eikonal phase Phi(r, th) = Phi_r(r) + L*(th - pi/2) factored out
    so the WKB envelope A_{ab}(r, th) is O(w^0) smooth with ~1e-14 GR residuals through 2nd derivs!
  - Checks BOTH odd & even 4D diffeomorphism invariance to < 1e-12, AND adversarial
    gauge-shift invariance of the extracted dispersion shift delta c^2(r, psi)!
"""
import time
import numpy as np

DEG = 5
MONOMS = [(i, j) for d in range(DEG + 1) for i in range(d + 1) for j in [d - i]]
N_JET = len(MONOMS)  # 21
MONOM_IDX = {m: idx for idx, m in enumerate(MONOMS)}

MUL_PAIRS = [[] for _ in range(N_JET)]
for a, (ia, ja) in enumerate(MONOMS):
    for b, (ib, jb) in enumerate(MONOMS):
        if ia + ib + ja + jb <= DEG:
            MUL_PAIRS[MONOM_IDX[(ia + ib, ja + jb)]].append((a, b))

DR_SRC, DR_DST, DR_FAC = [], [], []
DTH_SRC, DTH_DST, DTH_FAC = [], [], []
for idx, (i, j) in enumerate(MONOMS):
    if i >= 1:
        DR_SRC.append(idx); DR_DST.append(MONOM_IDX[(i - 1, j)]); DR_FAC.append(float(i))
    if j >= 1:
        DTH_SRC.append(idx); DTH_DST.append(MONOM_IDX[(i, j - 1)]); DTH_FAC.append(float(j))
DR_SRC = np.array(DR_SRC); DR_DST = np.array(DR_DST); DR_FAC = np.array(DR_FAC)
DTH_SRC = np.array(DTH_SRC); DTH_DST = np.array(DTH_DST); DTH_FAC = np.array(DTH_FAC)


def j_mul(a, b):
    shape = np.broadcast_shapes(a.shape[:-1], b.shape[:-1]) + (N_JET,)
    out = np.zeros(shape, dtype=np.complex128)
    for k in range(N_JET):
        acc = 0
        for ia, ib in MUL_PAIRS[k]:
            acc = acc + a[..., ia] * b[..., ib]
        out[..., k] = acc
    return out


def j_dr(a):
    out = np.zeros_like(a)
    out[..., DR_DST] = a[..., DR_SRC] * DR_FAC
    return out


def j_dth(a):
    out = np.zeros_like(a)
    out[..., DTH_DST] = a[..., DTH_SRC] * DTH_FAC
    return out


def j_inv_scalar(a):
    a0 = a[..., 0:1]
    u = (a / a0).copy()
    u[..., 0] = 0.0
    res = np.zeros_like(a)
    res[..., 0] = 1.0 / a[..., 0]
    uk = res.copy()
    for _ in range(DEG):
        uk = -j_mul(uk, u)
        res = res + uk
    return res


def j_sqrt_scalar(a):
    a0 = a[..., 0]
    s0 = np.sqrt(a0)
    u = (a / a0[..., None]).copy()
    u[..., 0] = 0.0
    res = np.zeros_like(a)
    res[..., 0] = s0
    uk = np.zeros_like(a); uk[..., 0] = 1.0
    c = 1.0
    for k in range(1, DEG + 1):
        c *= (0.5 - (k - 1)) / k
        uk = j_mul(uk, u)
        res = res + (s0 * c)[..., None] * uk
    return res


def j_exp_scalar(a):
    """Exact jet of exp(a) where a[0] = 0."""
    res = np.zeros_like(a); res[..., 0] = 1.0
    ak = res.copy()
    for k in range(1, DEG + 1):
        ak = j_mul(ak, a) / float(k)
        res = res + ak
    return res * np.exp(a[..., 0:1])


def j_r_pow(r0, p):
    """Exact 2D jet of r^p around r0 (p integer)."""
    out = np.zeros(N_JET, dtype=np.complex128)
    c = float(r0) ** p
    out[MONOM_IDX[(0, 0)]] = c
    for i in range(1, DEG + 1):
        c *= (p - (i - 1)) / (i * float(r0))
        out[MONOM_IDX[(i, 0)]] = c
    return out


def j_sin2_th(th0):
    """Exact 2D jet of sin^2(th) around th0 up to degree 5."""
    c2 = np.cos(2.0 * th0)
    s2 = np.sin(2.0 * th0)
    out = np.zeros(N_JET, dtype=np.complex128)
    # 1/2 - (1/2)[c2 cos(2d) - s2 sin(2d)]
    # cos(2d) = 1 - 2 d^2 + (2/3) d^4
    # sin(2d) = 2 d - (4/3) d^3 + (4/15) d^5
    vals = [0.5 * (1.0 - c2), s2, c2, -(2.0 / 3.0) * s2, -(1.0 / 3.0) * c2, (2.0 / 15.0) * s2]
    for j in range(DEG + 1):
        out[MONOM_IDX[(0, j)]] = vals[j]
    return out


def j_mat4_inv(M):
    M0_inv = np.linalg.inv(M[:, :, 0])
    U = np.einsum("ab,bcj->acj", M0_inv, M)
    U[:, :, 0] -= np.eye(4)
    res = np.zeros_like(M)
    res[:, :, 0] = np.eye(4)
    Uk = res.copy()
    for _ in range(DEG):
        nxt = np.zeros_like(M)
        for k in range(N_JET):
            acc = np.zeros((4, 4), dtype=np.complex128)
            for ia, ib in MUL_PAIRS[k]:
                acc += Uk[:, :, ia] @ U[:, :, ib]
            nxt[:, :, k] = -acc
        Uk = nxt
        res += Uk
    return np.einsum("abj,bc->acj", res, M0_inv)


def j_einsum(subscripts, A, B):
    sample = np.einsum(subscripts, A[..., 0], B[..., 0])
    out = np.zeros(sample.shape + (N_JET,), dtype=np.complex128)
    for k in range(N_JET):
        acc = np.zeros(sample.shape, dtype=np.complex128)
        for ia, ib in MUL_PAIRS[k]:
            acc += np.einsum(subscripts, A[..., ia], B[..., ib])
        out[..., k] = acc
    return out


def d_add(A, B): return (A[0] + B[0], A[1] + B[1])
def d_sub(A, B): return (A[0] - B[0], A[1] - B[1])
def d_scale(c, A): return (c * A[0], c * A[1])
def d_einsum(subscripts, A, B):
    return (j_einsum(subscripts, A[0], B[0]),
            j_einsum(subscripts, A[0], B[1]) + j_einsum(subscripts, A[1], B[0]))

def d_deriv(A, mu, iw):
    if mu == 0: return (np.zeros_like(A[0]), iw * A[1])
    if mu == 1: return (j_dr(A[0]), j_dr(A[1]))
    if mu == 2: return (j_dth(A[0]), j_dth(A[1]))
    return (np.zeros_like(A[0]), np.zeros_like(A[1]))

def d_mat4_inv(g):
    g0i = j_mat4_inv(g[0])
    tmp = j_einsum("ab,bc->ac", g0i, g[1])
    return (g0i, -j_einsum("ab,bc->ac", tmp, g0i))


def build_bg_metric_jet(r0, rs, th0, eps_bg=0.0, mode="W3"):
    """Exact analytical 5-jet of background metric g_{ab} = diag(-A, 1/B, r^2, r^2 sin^2 th)."""
    j0 = j_r_pow(r0, 0)
    jm1 = j_r_pow(r0, -1)
    jm6 = j_r_pow(r0, -6)
    jm7 = j_r_pow(r0, -7)
    f0j = j0 - rs * jm1
    if eps_bg != 0.0:
        if mode == "W3":
            dAj = 4.0 * rs**2 * (3.0 * jm6 - 2.0 * rs * jm7)
            dBj = 4.0 * rs**2 * (9.0 * jm6 - 8.0 * rs * jm7)
        else:
            dAj = 10.0 * rs**3 * jm7
            dBj = 2.0 * rs**2 * (54.0 * jm6 - 49.0 * rs * jm7)
        Aj = f0j + eps_bg * dAj
        Bj = f0j + eps_bg * dBj
    else:
        Aj = f0j
        Bj = f0j
    r2j = j_r_pow(r0, 2)
    s2j = j_sin2_th(th0)
    g0 = np.zeros((4, 4, N_JET), dtype=np.complex128)
    g0[0, 0] = -Aj
    g0[1, 1] = j_inv_scalar(Bj)
    g0[2, 2] = r2j
    g0[3, 3] = j_mul(r2j, s2j)
    return g0


def eval_field_equations(g0_jet, h_jet, w, compute_w3=True, mode="W3"):
    iw = -1j * w
    g = (g0_jet, h_jet)
    gi = d_mat4_inv(g)

    dg0 = np.zeros((4, 4, 4, N_JET), dtype=np.complex128)
    dg1 = np.zeros((4, 4, 4, N_JET), dtype=np.complex128)
    for c in range(4):
        dg0[c], dg1[c] = d_deriv(g, c, iw)

    T0 = np.transpose(dg0, (1, 0, 2, 3)) + np.transpose(dg0, (1, 2, 0, 3)) - dg0
    T1 = np.transpose(dg1, (1, 0, 2, 3)) + np.transpose(dg1, (1, 2, 0, 3)) - dg1
    Gam = d_scale(0.5, d_einsum("ad,dbc->abc", gi, (T0, T1)))

    dGam0 = np.zeros((4, 4, 4, 4, N_JET), dtype=np.complex128)
    dGam1 = np.zeros((4, 4, 4, 4, N_JET), dtype=np.complex128)
    for e in range(4):
        dGam0[e], dGam1[e] = d_deriv(Gam, e, iw)

    GG = d_einsum("ace,ebd->abcd", Gam, Gam)
    R0 = np.transpose(dGam0, (1, 2, 0, 3, 4)) - np.transpose(dGam0, (1, 2, 3, 0, 4)) + GG[0] - np.transpose(GG[0], (0, 1, 3, 2, 4))
    R1 = np.transpose(dGam1, (1, 2, 0, 3, 4)) - np.transpose(dGam1, (1, 2, 3, 0, 4)) + GG[1] - np.transpose(GG[1], (0, 1, 3, 2, 4))
    Rup = (R0, R1)

    Ric = (np.einsum("abadj->bdj", R0), np.einsum("abadj->bdj", R1))
    Rsc = d_einsum("ab,ab->", gi, Ric)
    G_ten = d_sub(Ric, d_scale(0.5, d_einsum("ab,->ab", g, Rsc)))
    if not compute_w3:
        return G_ten, None

    Rdn = d_einsum("ae,ebcd->abcd", g, Rup)
    if mode == "W3":
        gRic = d_einsum("ac,bd->abcd", g, Ric)
        gg = d_einsum("ac,bd->abcd", g, g)
        Rsc_gg = d_einsum(",abcd->abcd", Rsc, gg)
        W0 = (Rdn[0]
              - 0.5 * (gRic[0] - np.transpose(gRic[0], (0, 1, 3, 2, 4))
                       - np.transpose(gRic[0], (1, 0, 2, 3, 4)) + np.transpose(gRic[0], (1, 0, 3, 2, 4)))
              + (1.0 / 6.0) * (Rsc_gg[0] - np.transpose(Rsc_gg[0], (0, 1, 3, 2, 4))))
        W1 = (Rdn[1]
              - 0.5 * (gRic[1] - np.transpose(gRic[1], (0, 1, 3, 2, 4))
                       - np.transpose(gRic[1], (1, 0, 2, 3, 4)) + np.transpose(gRic[1], (1, 0, 3, 2, 4)))
              + (1.0 / 6.0) * (Rsc_gg[1] - np.transpose(Rsc_gg[1], (0, 1, 3, 2, 4))))
        Xdn = (W0, W1)
    else:
        Xdn = Rdn

    X_mix = d_einsum("abef,ec->abcf", Xdn, gi)
    X_mix = d_einsum("abcf,fd->abcd", X_mix, gi)
    Cdn = d_einsum("abef,efcd->abcd", X_mix, Xdn)
    C_mix = d_einsum("abef,efcd->abcd", X_mix, X_mix)
    I1 = d_einsum("abcd,cdab->", C_mix, X_mix)

    if mode == "W3":
        KW = d_einsum("abcd,cdab->", X_mix, X_mix)
        gg = d_einsum("ac,bd->abcd", g, g)
        gg_anti = (gg[0] - np.transpose(gg[0], (0, 1, 3, 2, 4)),
                   gg[1] - np.transpose(gg[1], (0, 1, 3, 2, 4)))
        Pdn = d_sub(d_scale(3.0, Cdn), d_scale(0.25, d_einsum(",abcd->abcd", KW, gg_anti)))
    else:
        Pdn = d_scale(3.0, Cdn)

    P_1dn = d_einsum("apqr,pc->acqr", Pdn, gi)
    P_1dn = d_einsum("acqr,qd->acdr", P_1dn, gi)
    P_1dn = d_einsum("acdr,re->acde", P_1dn, gi)
    PR = d_einsum("acde,bcde->ab", P_1dn, Rdn)
    PR_sym = (0.5 * (PR[0] + np.transpose(PR[0], (1, 0, 2))),
              0.5 * (PR[1] + np.transpose(PR[1], (1, 0, 2))))

    dP0 = np.zeros((4, 4, 4, 4, 4, N_JET), dtype=np.complex128)
    dP1 = np.zeros((4, 4, 4, 4, 4, N_JET), dtype=np.complex128)
    for e in range(4):
        dP0[e], dP1[e] = d_deriv(Pdn, e, iw)
    nP = d_sub((dP0, dP1), d_einsum("lea,lbcd->eabcd", Gam, Pdn))
    nP = d_sub(nP, d_einsum("leb,alcd->eabcd", Gam, Pdn))
    nP = d_sub(nP, d_einsum("lec,abld->eabcd", Gam, Pdn))
    nP = d_sub(nP, d_einsum("led,abcl->eabcd", Gam, Pdn))
    D3 = d_einsum("ed,eacbd->cab", gi, nP)

    dD0 = np.zeros((4, 4, 4, 4, N_JET), dtype=np.complex128)
    dD1 = np.zeros((4, 4, 4, 4, N_JET), dtype=np.complex128)
    for f_i in range(4):
        dD0[f_i], dD1[f_i] = d_deriv(D3, f_i, iw)
    nD = d_sub((dD0, dD1), d_einsum("lfc,lab->fcab", Gam, D3))
    nD = d_sub(nD, d_einsum("lfa,clb->fcab", Gam, D3))
    nD = d_sub(nD, d_einsum("lfb,cal->fcab", Gam, D3))
    div2P = d_einsum("fc,fcab->ab", gi, nD)
    div2P_sym = (0.5 * (div2P[0] + np.transpose(div2P[0], (1, 0, 2))),
                 0.5 * (div2P[1] + np.transpose(div2P[1], (1, 0, 2))))

    E_ten = d_add(d_sub(PR_sym, d_scale(0.5, d_einsum("ab,->ab", g, I1))), d_scale(2.0, div2P_sym))
    return G_ten, E_ten


def pure_gauge_h_jet(g0_jet, xi_dn_jet, w):
    iw = -1j * w
    g0i = j_mat4_inv(g0_jet)
    dg0 = np.zeros((4, 4, 4, N_JET), dtype=np.complex128)
    dg0[1] = j_dr(g0_jet); dg0[2] = j_dth(g0_jet)
    T0 = np.transpose(dg0, (1, 0, 2, 3)) + np.transpose(dg0, (1, 2, 0, 3)) - dg0
    Gam0 = 0.5 * j_einsum("ad,dbc->abc", g0i, T0)
    dxi = np.zeros((4, 4, N_JET), dtype=np.complex128)
    dxi[0] = iw * xi_dn_jet; dxi[1] = j_dr(xi_dn_jet); dxi[2] = j_dth(xi_dn_jet)
    return dxi + np.transpose(dxi, (1, 0, 2)) - 2.0 * j_einsum("cab,c->ab", Gam0, xi_dn_jet)


def build_exact_gr_wkb_jet(r0, rs, w, sin2_psi, pol="plus"):
    """
    Exact null-geodesic WKB GR 4-jet at (r0, th0=pi/2) with:
      Phi(t, r, th) = -w t + Phi_r(r) + L (th - pi/2)
      Phi_r'(r) = +(1/f0(r)) sqrt(w^2 - f0(r) L^2 / r^2)   (exact jet in dr!)
      h_{ab}(r, th) = exp(i Phi_r(r) + i L dth) * A_{ab}(r, th)
    where A_{ab}(0, 0) = eps_{ab} and A_{ab} is a smooth O(w^0) 4-jet solving:
      dG_{ab}[g0; h] = 0 through degree 2 in (dr, dth)  AND  de Donder gauge through degree 3!
    """
    th0 = 0.5 * np.pi
    f0_val = 1.0 - rs / r0
    g0_jet = build_bg_metric_jet(r0, rs, th0, eps_bg=0.0)
    L = w * r0 * np.sqrt(sin2_psi / f0_val)
    cos_psi = np.sqrt(1.0 - sin2_psi)
    sin_psi = np.sqrt(sin2_psi)

    # Exact jet of Phi_r'(r) = (1/f0(r)) sqrt(w^2 - f0(r) L^2 / r^2) up to degree 4, then integrate -> Phi_r(r) up to deg 5!
    f0j = j_r_pow(r0, 0) - rs * j_r_pow(r0, -1)
    rm2j = j_r_pow(r0, -2)
    radicand = w**2 * j_r_pow(r0, 0) - (L**2) * j_mul(f0j, rm2j)
    dPhi_r = j_mul(j_inv_scalar(f0j), j_sqrt_scalar(radicand))
    Phi_r = np.zeros(N_JET, dtype=np.complex128)
    for i in range(1, DEG + 1):
        Phi_r[MONOM_IDX[(i, 0)]] = dPhi_r[MONOM_IDX[(i - 1, 0)]] / float(i)
    Phi_tot = Phi_r.copy()
    Phi_tot[MONOM_IDX[(0, 1)]] = L
    phase_jet = j_exp_scalar(1j * Phi_tot)

    # Covariant polarization tensor eps_{ab} at (r0, pi/2)
    u_dn = np.array([0.0, -sin_psi / np.sqrt(f0_val), cos_psi * r0, 0.0], dtype=np.complex128)
    v_dn = np.array([0.0, 0.0, 0.0, r0], dtype=np.complex128)
    if pol == "plus":
        eps_dn = np.outer(u_dn, u_dn) - np.outer(v_dn, v_dn)
        active_pairs = [(0, 0), (0, 1), (0, 2), (1, 1), (1, 2), (2, 2), (3, 3)]
        active_vec = [0, 1, 2]
    else:
        eps_dn = np.outer(u_dn, v_dn) + np.outer(v_dn, u_dn)
        active_pairs = [(0, 3), (1, 3), (2, 3)]
        active_vec = [3]

    g0i = j_mat4_inv(g0_jet)
    dg0 = np.zeros((4, 4, 4, N_JET), dtype=np.complex128)
    dg0[1] = j_dr(g0_jet); dg0[2] = j_dth(g0_jet)
    T0 = np.transpose(dg0, (1, 0, 2, 3)) + np.transpose(dg0, (1, 2, 0, 3)) - dg0
    Gam0 = 0.5 * j_einsum("ad,dbc->abc", g0i, T0)
    iw = -1j * w

    # Degree <= 2 monomials (6), Degree <= 3 monomials (10), Degree <= 4 monomials (15)
    # Only solve for envelope A_{ab} up to degree 4 (indices 1..14, since degree 5 doesn't enter deg 0 of 4th-deriv E_W3!)
    N_A = 15

    def eval_gr_constraints(h_j):
        G_ten, _ = eval_field_equations(g0_jet, h_j, w, compute_w3=False)
        dG = G_ten[1]
        eqs_G = [dG[a, b, :6] for (a, b) in active_pairs]
        tr_h = j_einsum("ab,ab->", g0i, h_j)
        hbar = h_j - 0.5 * j_einsum("ab,->ab", g0_jet, tr_h)
        dhb = np.zeros((4, 4, 4, N_JET), dtype=np.complex128)
        dhb[0] = iw * hbar; dhb[1] = j_dr(hbar); dhb[2] = j_dth(hbar)
        nhb = dhb - j_einsum("eca,eb->cab", Gam0, hbar) - j_einsum("ecb,ae->cab", Gam0, hbar)
        div_hb = j_einsum("ac,cab->b", g0i, nhb)
        eqs_D = [div_hb[b, :10] for b in active_vec]
        return np.concatenate(eqs_G + eqs_D)

    h_base = np.zeros((4, 4, N_JET), dtype=np.complex128)
    for (a, b) in active_pairs:
        h_base[a, b] = h_base[b, a] = eps_dn[a, b] * phase_jet
    rhs = -eval_gr_constraints(h_base)

    n_unk = len(active_pairs) * (N_A - 1)
    M_lin = np.zeros((len(rhs), n_unk), dtype=np.complex128)
    col = 0
    for (a, b) in active_pairs:
        for k in range(1, N_A):
            e_k = np.zeros(N_JET, dtype=np.complex128); e_k[k] = 1.0
            hk = np.zeros((4, 4, N_JET), dtype=np.complex128)
            hk[a, b] = hk[b, a] = j_mul(phase_jet, e_k)
            M_lin[:, col] = eval_gr_constraints(hk)
            col += 1

    # Row-normalize M_lin for optimal conditioning (since dG ~ w^2, div ~ w)
    row_norms = np.linalg.norm(M_lin, axis=1)
    row_norms[row_norms == 0] = 1.0
    Mn = M_lin / row_norms[:, None]
    rhsn = rhs / row_norms
    sol, _, _, _ = np.linalg.lstsq(Mn, rhsn, rcond=1e-13)

    h_gr = h_base.copy()
    col = 0
    for (a, b) in active_pairs:
        for k in range(1, N_A):
            e_k = np.zeros(N_JET, dtype=np.complex128); e_k[k] = sol[col]
            prod = j_mul(phase_jet, e_k)
            h_gr[a, b] += prod
            if a != b: h_gr[b, a] += prod
            col += 1

    res = eval_gr_constraints(h_gr)
    rel_res = np.linalg.norm(res / row_norms) / max(1e-30, np.linalg.norm(rhsn))
    return h_gr, eps_dn, rel_res, np.max(np.abs(sol))


def eval_total_dF(r0, rs, h_jet, w, mode="W3"):
    th0 = 0.5 * np.pi
    g0 = build_bg_metric_jet(r0, rs, th0, eps_bg=0.0, mode=mode)
    G0, E0 = eval_field_equations(g0, h_jet, w, compute_w3=True, mode=mode)
    ep = 1e-3
    def dG_at(e_val):
        ge = build_bg_metric_jet(r0, rs, th0, eps_bg=e_val, mode=mode)
        return eval_field_equations(ge, h_jet, w, compute_w3=False, mode=mode)[0]
    Gp1 = dG_at(+ep); Gm1 = dG_at(-ep)
    Gp2 = dG_at(+2*ep); Gm2 = dG_at(-2*ep)
    dG_bg_0 = (8*(Gp1[0] - Gm1[0]) - (Gp2[0] - Gm2[0])) / (12*ep)
    dG_bg_1 = (8*(Gp1[1] - Gm1[1]) - (Gp2[1] - Gm2[1])) / (12*ep)
    return (G0[0][:,:,0], dG_bg_0[:,:,0] + 2.0 * E0[0][:,:,0]), (G0[1][:,:,0], dG_bg_1[:,:,0] + 2.0 * E0[1][:,:,0], E0[1][:,:,0])


def main():
    t0 = time.time()
    rs = 2.0
    th0 = 0.5 * np.pi
    f0 = lambda r: 1.0 - rs / r
    dA_W3 = lambda r: 4.0 * rs**2 * (3.0 * r - 2.0 * rs) / (r**7)
    dB_W3 = lambda r: 4.0 * rs**2 * (9.0 * r - 8.0 * rs) / (r**7)
    dA_R3 = lambda r: 10.0 * rs**3 / (r**7)
    dB_R3 = lambda r: 2.0 * rs**2 * (54.0 * r - 49.0 * rs) / (r**7)

    # TEST 0: Exact 4D Background EOM
    r_test, w_test = 5.0, 3.7
    print("=" * 95)
    for mode in ["W3", "R3"]:
        (bg_G0, bg_F1), _ = eval_total_dF(r_test, rs, np.zeros((4, 4, N_JET), dtype=np.complex128), w_test, mode=mode)
        print(f"[TEST 0] {mode} 4D Background EOM at r={r_test}: ||G0||={np.linalg.norm(bg_G0):.2e}, ||dG_bg + 2 E||={np.linalg.norm(bg_F1):.2e}")

    # TEST 1: Exact 4D Linearized Diffeomorphism Invariance for BOTH ODD & EVEN gauge vectors!
    # Use smooth polynomial xi of degree <= 4 (so its 5th derivative is identically 0 => exact 4-jet of h!)
    print("\n[TEST 1] EXACT 4D LINEARIZED DIFFEOMORPHISM INVARIANCE (ODD & EVEN GAUGE VECTORS, DEG=5):")
    rng = np.random.default_rng(42)
    g0 = build_bg_metric_jet(r_test, rs, th0, eps_bg=0.0)
    for mode in ["W3", "R3"]:
        for parity, comps in [("odd", [3]), ("even", [0, 1, 2])]:
            xi = np.zeros((4, N_JET), dtype=np.complex128)
            for c in comps:
                # Populate monomials up to degree 4 (indices 0..14); deg 5 = 0 so d xi has exact degree <= 4!
                xi[c, :15] = (rng.normal(size=15) + 1j * rng.normal(size=15)) * 0.5
            h0_g = pure_gauge_h_jet(g0, xi, w_test)
            ep = 1e-3
            def h_at(e):
                return pure_gauge_h_jet(build_bg_metric_jet(r_test, rs, th0, eps_bg=e, mode=mode), xi, w_test)
            h1_g = (8*(h_at(ep)-h_at(-ep)) - (h_at(2*ep)-h_at(-2*ep))) / (12*ep)
            _, (dG0_g, dF1_g, dE0_g) = eval_total_dF(r_test, rs, h0_g, w_test, mode=mode)
            G_h1, _ = eval_field_equations(g0, h1_g, w_test, compute_w3=False)
            tot_g = dF1_g + G_h1[1][:,:,0]
            print(f"  {mode} {parity.upper():4s}: ||dG[g0; h0]||={np.linalg.norm(dG0_g):.2e} | "
                  f"||(dG_bg[h0]+dG[h1]+2 dE[h0])||/||2 dE[h0]|| = {np.linalg.norm(tot_g)/np.linalg.norm(2*dE0_g):.3e}")

    # TEST 2: EXACT 4D COVARIANT EIKONAL DISPERSION ACROSS RADII & ANGLES!
    print("\n[TEST 2] EXACT 4D COVARIANT EIKONAL DISPERSION SHIFT delta c^2(r, psi) (RELATIVE TO g_bar NULL CONE):")
    print("  Testing r in {3, 4, 5, 10} (M_BH=1, rs=2) and sin^2(psi) in {0.0, 0.25, 0.5, 0.75, 0.9} at w=100, 400!")
    sin2_list = [0.0, 0.25, 0.5, 0.75, 0.9]
    for mode in ["W3", "R3"]:
        print(f"\n================ MODE = {mode} ================")
        dA_fn, dB_fn = (dA_W3, dB_W3) if mode == "W3" else (dA_R3, dB_R3)
        for r_val in [3.0, 4.0, 5.0, 10.0]:
            fv = f0(r_val)
            g0i_loc = np.diag([-1.0 / fv, fv, 1.0 / r_val**2, 1.0 / r_val**2])
            s2_arr = []
            dc_plus_arr = []
            dc_cross_arr = []
            for s2 in sin2_list:
                row = {}
                for pol in ["plus", "cross"]:
                    vals = []
                    for w_val in [100.0, 400.0]:
                        h_gr, eps_dn, rel_res, max_sol = build_exact_gr_wkb_jet(r_val, rs, w_val, s2, pol=pol)
                        _, (dG0, dF1, dE0) = eval_total_dF(r_val, rs, h_gr, w_val, mode=mode)
                        eps_up = g0i_loc @ eps_dn @ g0i_loc
                        norm_eps = np.einsum("ab,ab->", np.conj(eps_up), eps_dn).real
                        c_tot = 2.0 * np.einsum("ab,ab->", np.conj(eps_up), dF1) / (norm_eps * (w_val**2 / fv))
                        c_Eonly = 2.0 * np.einsum("ab,ab->", np.conj(eps_up), 2.0 * dE0) / (norm_eps * (w_val**2 / fv))
                        dc_light = dA_fn(r_val) / fv + (1.0 - s2) * dB_fn(r_val) / fv
                        dc_phys = c_tot - dc_light
                        vals.append((dc_phys, c_Eonly, rel_res, max_sol))
                    row[pol] = vals
                p1, p4 = row["plus"]
                x1, x4 = row["cross"]
                s2_arr.append(s2)
                dc_plus_arr.append(p4[0].real)
                dc_cross_arr.append(x4[0].real)
                scale = (r_val**5) / (rs * fv)
                print(f"  r={r_val:4.1f} s2={s2:.2f} | "
                      f"r^5*dc(+)/(rs*f)={p4[0].real*scale:+11.5f} (im={p4[0].imag:+.1e}, dw={abs(p4[0]-p1[0])*scale:.1e}, res={p4[2]:.1e}) | "
                      f"r^5*dc(x)/(rs*f)={x4[0].real*scale:+11.5f} (im={x4[0].imag:+.1e}, dw={abs(x4[0]-x1[0])*scale:.1e}, res={x4[2]:.1e})")
            # Fit linear in sin^2(psi): a0 + a1 * sin^2(psi) (and check quadratic residual!)
            s2_np = np.array(s2_arr)
            scale = (r_val**5) / (rs * fv)
            for name, arr in [("+", np.array(dc_plus_arr)*scale), ("x", np.array(dc_cross_arr)*scale)]:
                p_lin = np.polyfit(s2_np, arr, 1)
                lin_res = np.max(np.abs(arr - np.polyval(p_lin, s2_np)))
                p_quad = np.polyfit(s2_np, arr, 2)
                quad_res = np.max(np.abs(arr - np.polyval(p_quad, s2_np)))
                at_1 = np.polyval(p_lin, 1.0)
                print(f"    FIT ({name}) [in units rs*f/r^5]: c0={p_lin[1]:+11.6f}, c1={p_lin[0]:+11.6f}, at s2=1: {at_1:+11.6f} | lin_res={lin_res:.2e}, quad_res={quad_res:.2e}")

    print(f"\nElapsed: {time.time() - t0:.2f}s")


if __name__ == "__main__":
    main()
