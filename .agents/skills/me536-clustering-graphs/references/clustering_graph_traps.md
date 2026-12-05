# Weeks 7–8 Reference: Clustering, Graphs & RANSAC

## k-Means Geometry
- Forms $\binom{k}{2}$ perpendicular bisector decision boundaries (Voronoi cells).
- Fails on: concentric rings, elongated parallel clouds, strongly unbalanced cluster sizes.
- Always check whether initialization samples *random data points* vs *random points in bounding box* (empty-cluster risk).

## Linkage Criteria (Hierarchical)
- **Single:** $\min d(a, b)$ — captures non-convex chains/letters, sensitive to noise bridges.
- **Complete:** $\max d(a, b)$ — compact clusters, sensitive to outliers.
- **Average:** mean pairwise distance across clusters.
- **Ward:** minimizes increase in within-cluster sum of squared errors.

## Graph Laplacian Properties ($L = D - A$)
- Symmetric positive semi-definite ($x^T L x = \sum_{(i,j)\in E} w_{ij}(x_i - x_j)^2 \ge 0$).
- Row sums equal $0 \implies \mathbf{1}$ is always an eigenvector with $\lambda_1 = 0$.
- Multiplicity of $\lambda = 0$ equals the number of connected components.
- $\lambda_2$ (algebraic connectivity) and $v_2$ (Fiedler vector) give the relaxed minimum cut.

## RANSAC Iteration Formula
$$N = \left\lceil \frac{\ln(1 - p)}{\ln(1 - (1 - e)^s)} \right\rceil$$
- $p$: desired probability of at least one outlier-free sample (e.g., `0.99` or `0.999`)
- $e$: outlier ratio
- $s$: minimum sample size to fit model (`2` for 2D line, `3` for 3D plane)
