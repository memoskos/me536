---
name: me536-svd-dimred
description: Performs ME 536 Weeks 5-6 SVD, rank-k approximation, 90% energy truncation, Gavish-Donoho denoising, Moore-Penrose pseudoinverse, centered PCA, CUR decomposition, LDA vs PCA comparison, and high-dimensional data recovery in Colab. Use for SVD, dimensionality reduction, denoising, pseudoinverse, CUR, eigenfaces, or affine-subspace centering tasks. Do not use for basic QR/projections (use me536-linalg-subspaces) or graph/clustering methods (use me536-clustering-graphs).
---

# ME 536 — SVD, Pseudoinverse, PCA, CUR & LDA (Weeks 5–6)

## Decision Tree

1. **Need SVD decomposition / low-rank compression / outer-product layers?**
   - Use economy SVD: `U, s, Vt = np.linalg.svd(M, full_matrices=False)`.
   - $M = \sum_{i=1}^r \sigma_i u_i v_i^T = U C$ where $C = \Sigma V^T$ holds the coordinates in basis $U$.
   - **90% Energy Rule (verified Weeks 5 slide 44):** Uses **squared** singular values $E(\Sigma) = \sum \sigma_i^2$ (`energy_k(s, 0.90)`).
   - Error norms: $\|M - M_k\|_2 = \sigma_{k+1}$ and $\|M - M_k\|_F = \sqrt{\sum_{i>k} \sigma_i^2}$ (`rank_k(M, k)`).
2. **Noisy data — how to pick true rank automatically?**
   - Use **Gavish–Donoho optimal hard threshold** (unknown noise): `gd_rank(M)` and `SVD536(Mn)`.
3. **Solving non-square or rank-deficient `Ax = b`?**
   - Use Moore–Penrose pseudoinverse $A^+ = V \Sigma^+ U^T$ (`pinv_solve(A, b)`).
   - Overdetermined ($m > n$): minimizes $\|Ax - b\|_2$ (least squares).
   - Underdetermined ($m < n$): finds exact solution with minimum $\|x\|_2$ (minimum norm).
4. **Data lies on an affine subspace (not passing through origin, e.g., circle in $\mathbb{R}^{50}$)?**
   - **MUST center rows first:** `mu = M.mean(axis=1, keepdims=True); Mc = M - mu`.
   - Without centering, an extra singular value appears just to encode the mean shift!
   - Use `coords_2d(M, k=2, center=True)` or `read_text(M, center=True)` for 4-orientation plotting.
5. **Need interpretable basis from actual data columns/rows or missing-entry completion?**
   - Use **CUR decomposition** ($M \approx C U^{-1} R$ or $C W^+ R$): `cur(M, cols, rows)`, `cur_fill_row(...)`, or leverage-score `CUR536(Mn, k)`.
6. **Multiple labeled classes — SVD/PCA separates poorly?**
   - PCA maximizes total variance (unsupervised) and can merge classes. Switch to **LDA** (`sklearn.discriminant_analysis.LinearDiscriminantAnalysis`, remember `M.T`!).

## Core Colab Recipes

### 1. SVD Diagnostics + Scree & Cumulative Energy Plot

```python
import numpy as np
import matplotlib.pyplot as plt

def svd_report(M, center=False, energy_target=0.90):
    """Full ME 536 SVD diagnostic report for d x n matrix M (columns = points)."""
    X = np.asarray(M, dtype=float)
    if center:
        X = X - X.mean(axis=1, keepdims=True)
    U, s, Vt = np.linalg.svd(X, full_matrices=False)

    # Energy based on squared singular values (Weeks 5 slide 44)
    cum_energy = np.cumsum(s**2) / np.sum(s**2)
    k_energy = int(np.searchsorted(cum_energy, energy_target - 1e-12) + 1)

    # Gavish-Donoho threshold (unknown noise level)
    beta = min(X.shape) / max(X.shape)
    omega = 0.56 * beta**3 - 0.95 * beta**2 + 1.82 * beta + 1.43
    tau = omega * np.median(s)
    k_gd = int(np.sum(s > tau))

    nz = s[s > 1e-12]
    cond = nz[0] / nz[-1] if len(nz) > 0 else np.inf
    print(f"Shape={X.shape}, center={center}, cond={cond:.3g}, k({energy_target:.0%})={k_energy}, k(GD)={k_gd}, tau={tau:.4g}")

    fig, axes = plt.subplots(1, 2, figsize=(10, 3.5))
    axes[0].semilogy(s, 'o-'); axes[0].axhline(tau, color='r', ls='--', label=f'GD tau={tau:.2g}')
    axes[0].set_title('Singular Values (log)'); axes[0].legend()
    axes[1].plot(cum_energy, 'o-'); axes[1].axhline(energy_target, color='g', ls='--')
    axes[1].set_title('Cumulative Energy (sum sigma^2)'); axes[1].set_ylim(0, 1.05)
    plt.tight_layout(); plt.show()
    return U, s, Vt, k_energy, k_gd
```

### 2. Circle in $\mathbb{R}^{50}$ Quiz Verification Pattern

```python
# Generate 100 points on a radius-R circle embedded in R^50 with affine shift
rng = np.random.default_rng(0)
theta = np.linspace(0, 2 * np.pi, 100, endpoint=False)
circle_2d = 2.0 * np.vstack([np.cos(theta), np.sin(theta)])      # 2 x 100
Q, _ = np.linalg.qr(rng.standard_normal((50, 2)))                # 50 x 2 orthonormal
shift = rng.standard_normal((50, 1)) * 5.0                       # Affine offset
M = Q @ circle_2d + shift                                        # 50 x 100

# Uncentered has 3 nonzero singular values; centered drops to 2!
s_raw = np.linalg.svd(M, compute_uv=False)
Mc = M - M.mean(axis=1, keepdims=True)
U, s_c, Vt = np.linalg.svd(Mc, full_matrices=False)
C2 = np.diag(s_c[:2]) @ Vt[:2, :]  # Recovered 2D coordinates
print("Top 4 singular values (raw):     ", np.round(s_raw[:4], 4))
print("Top 4 singular values (centered):", np.round(s_c[:4], 4))
```

See `references/svd_cur_patterns.md` for SVD vs CUR trade-offs and pseudoinverse formulas.
