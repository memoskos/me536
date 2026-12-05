# Weeks 5–6 Reference: SVD, Pseudoinverse & CUR

## Symmetric Matrices & SVD Connection
- For any $M \in \mathbb{R}^{d \times n}$:
  - $M^T M = V (\Sigma^T \Sigma) V^T$ (right singular vectors $V$ = eigenvectors of $M^T M$).
  - $M M^T = U (\Sigma \Sigma^T) U^T$ (left singular vectors $U$ = eigenvectors of $M M^T$).
  - Non-zero singular values: $\sigma_i = \sqrt{\lambda_i}$.
- Condition number: $\kappa(M) = \sigma_{\max} / \sigma_{\min}$ (large $\kappa$ = ill-conditioned, amplifies noise).

## Pseudoinverse ($A^+$)
- Given $A = U \Sigma V^T$, form $\Sigma^+$ by transposing $\Sigma$ and inverting every non-zero $\sigma_i \mapsto 1/\sigma_i$.
- $A^+ = V \Sigma^+ U^T$.
- Projection onto $C(A)$ is $A A^+ = U_r U_r^T$; projection onto $C(A^T)$ is $A^+ A = V_r V_r^T$ (which becomes SIM in Week 8!).

## SVD vs CUR Summary (Week 6 Slides)
| Aspect | SVD ($U \Sigma V^T$) | CUR ($C U^{-1} R$ / $C W^+ R$) |
|---|---|---|
| Uniqueness | Unique (up to sign flips) | Not unique (depends on sampled cols/rows) |
| Basis | Abstract orthonormal vectors | Actual data columns & rows (interpretable) |
| Sparsity | Destroys sparsity ($U, V$ dense) | Preserves sparsity |
| Missing entries | Requires imputation/iteration | Can fill broken rows/cols from complete submatrix |
| Noisy data | Gavish–Donoho truncation | Leverage-score oversampling (`CUR536`) |
