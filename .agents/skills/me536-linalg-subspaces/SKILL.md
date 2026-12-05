---
name: me536-linalg-subspaces
description: Implements and visualizes ME 536 Weeks 3-4 Linear Algebra operations in Colab: change of basis (v = Ep), four fundamental subspaces, Ax=b solvability, orthogonal projection matrices, Gram-Schmidt and QR decomposition (M = QR), vector/matrix norms (l1, l2, l_inf, Frobenius), principal angles, and Sylvester rank bounds. Use for Weeks 3-4 math problems, basis/projection exercises, or 2D/3D subspace Plotly visualizations. Do not use for SVD/PCA (use me536-svd-dimred) or clustering/graphs (use me536-clustering-graphs).
---

# ME 536 — Linear Algebra, Subspaces, Projections & QR (Weeks 3–4)

## Decision Tree

1. **Express vector `v` in a new basis `E = [b1, b2, ...]`?**
   - Remember: $v = E p \implies p = E^{-1} v$ (point stays fixed, ruler changes).
   - Use `coords(E, v)` (or `np.linalg.solve(E, v)` for square invertible `E`, `np.linalg.lstsq` otherwise).
   - Warning: `E @ v` applies a *linear transformation* to `v`; do not confuse with change of basis!
2. **Classify solutions of `Ax = b` or inspect subspaces?**
   - Use `axb(A, b)` and `subspaces(M)`.
   - Verify Rank-Nullity: $\text{rank}(A) + \dim N(A) = n$ (columns).
3. **Project `b` onto `C(A)` / solve Least Squares?**
   - Full column rank: $P = A(A^T A)^{-1} A^T$.
   - Rank-deficient safe version: $P = A A^+$ (`proj(A)`).
   - If columns of $A$ are orthonormal ($Q^T Q = I$): $P = Q Q^T$.
   - Always check orthogonality of residual: `np.allclose(A.T @ (b - p), 0)`.
4. **Orthogonalize columns (`M = QR`)?**
   - For conceptual step-by-step teaching: implement Classical/Modified Gram-Schmidt explicitly with inner products $\langle v_j, u_i \rangle$ and verify `Q.T @ Q ≈ I`, `Q @ R ≈ M`, `R` upper-triangular.
   - For production / numerical stability (Week 3 slide note on Householder): use `np.linalg.qr(M, mode='reduced')` or `scipy.linalg.qr(M, mode='economic')`.
5. **Compare two subspaces `col(A)` and `col(B)`?**
   - Use `principal_angles(A, B)` (computes `arccos(svd(QA.T @ QB))`).
6. **Generate noisy points on a 2D plane in $\mathbb{R}^3$ (Week 3 Plotly exercise)?**
   - Use the recipe below with `plotly.graph_objects` for interactive 3D inspection in Colab.

## Core Colab Recipes

### 1. Gram-Schmidt & QR Verification (Explicit + NumPy)

```python
import numpy as np

def gram_schmidt_qr(M):
    """
    Classical Gram-Schmidt QR decomposition for M (d x n, full column rank).
    Returns orthonormal Q (d x n) and upper-triangular R (n x n) such that M = Q @ R.
    """
    M = np.asarray(M, dtype=float)
    d, n = M.shape
    Q = np.zeros((d, n), dtype=float)
    R = np.zeros((n, n), dtype=float)

    for j in range(n):
        u = M[:, j].copy()  # Start with original column v_j
        for i in range(j):
            # Projection coefficient of v_j onto already-orthonormal q_i
            R[i, j] = np.dot(Q[:, i], M[:, j])
            u = u - R[i, j] * Q[:, i]  # Remove shadow along q_i
        R[j, j] = np.linalg.norm(u, 2)
        if R[j, j] < 1e-12:
            raise ValueError(f"Column {j} is linearly dependent; cannot normalize.")
        Q[:, j] = u / R[j, j]

    # Verification assertions
    assert np.allclose(Q.T @ Q, np.eye(n), atol=1e-10), "Q is not orthonormal!"
    assert np.allclose(Q @ R, M, atol=1e-10), "QR reconstruction failed!"
    return Q, R
```

### 2. Noisy Data on a Plane Spanned by `v1, v2` in $\mathbb{R}^3$ (Plotly)

```python
import numpy as np
import plotly.graph_objects as go

def generate_plane_data(N=200, v1=None, v2=None, noise_std=0.05, seed=42):
    """Generate N points in R^3 (shape 3 x N) on span(v1, v2) with optional Gaussian noise."""
    rng = np.random.default_rng(seed)
    v1 = rng.standard_normal(3) if v1 is None else np.asarray(v1, float)
    v2 = rng.standard_normal(3) if v2 is None else np.asarray(v2, float)
    B = np.column_stack([v1, v2])  # 3 x 2 basis matrix
    coeffs = rng.uniform(-2, 2, size=(2, N))
    D = B @ coeffs + noise_std * rng.standard_normal((3, N))
    return D, B

D, B = generate_plane_data(N=250, noise_std=0.08)
fig = go.Figure(data=[go.Scatter3d(x=D[0], y=D[1], z=D[2], mode='markers', marker=dict(size=3))])
fig.update_layout(title="Noisy Points on a 2D Subspace in R^3", scene_aspectmode='data')
fig.show()
```

See `references/linalg_formulas.md` for exact formulas, norm unit-ball geometry, and exam traps.
