# Weeks 3–4 Linear Algebra Formulas & Exam Traps

## Key Equations
- **Change of Basis:** $v = E p \iff p = E^{-1} v$ (columns of $E$ are the new basis vectors).
- **Four Fundamental Subspaces ($M \in \mathbb{R}^{m \times n}$, rank $r$):**
  - Column space $C(M) \subseteq \mathbb{R}^m$, $\dim = r$
  - Left null space $N(M^T) \subseteq \mathbb{R}^m$, $\dim = m - r$ (orthogonal complement of $C(M)$)
  - Row space $C(M^T) \subseteq \mathbb{R}^n$, $\dim = r$
  - Null space $N(M) \subseteq \mathbb{R}^n$, $\dim = n - r$ (orthogonal complement of $C(M^T)$)
- **Orthogonal Projection onto $C(A)$:**
  - $P = A(A^T A)^{-1} A^T = A A^+$
  - Properties: $P^T = P$ (symmetric), $P^2 = P$ (idempotent), residual $e = (I - P)b \perp C(A)$.
- **Sylvester Rank Bounds ($A_{m\times k}, B_{k\times n}$):**
  - $\max(0, r_A + r_B - k) \le \text{rank}(AB) \le \min(r_A, r_B)$.
- **Vector Norms:**
  - $\|x\|_1 = \sum |x_i|$ (diamond unit ball, promotes sparsity)
  - $\|x\|_2 = \sqrt{\sum x_i^2}$ (Euclidean circle/sphere)
  - $\|x\|_\infty = \max_i |x_i|$ (square/cube unit ball)
- **Matrix Norms:**
  - Frobenius: $\|M\|_F = \sqrt{\sum_{i,j} M_{ij}^2} = \sqrt{\sum \sigma_i^2}$
  - Spectral (2-norm): $\|M\|_2 = \sigma_1$
  - Nuclear: $\|M\|_* = \sum \sigma_i$

## Common Exam Traps
1. Confusing $Ev$ (transforming the vector) with $E^{-1}v$ (changing coordinates of the same point).
2. Applying $P = A(A^T A)^{-1}A^T$ when $A$ has linearly dependent columns ($A^T A$ is singular $\rightarrow$ use `A @ pinv(A)` or `Q @ Q.T` via `orth(A)`).
3. Forgetting that $Q^T Q = I$ holds for tall orthonormal $Q$, whereas $Q Q^T = P$ is a projection matrix (NOT $I$ unless $Q$ is square!).
