# `me536_toolkit.py` Function Reference

Located in `My Drive/ME536/me536_toolkit.py`. Also auto-downloads `bug_numpy_utils.py`, `me536utils.py`, and `me536utils_getAroom.py` from `bugrakoku/bug_python_utils`.

## Data Loading & Inspection
- `load_npy(name_or_url)` — Downloads from `bugrakoku/data4all` (or full URL) and loads `.npy`.
- `info(M, frac=0.90)` — Prints `d x n`, `rank`, `dim N(M)`, `dim N(M^T)`, top-8 singular values, centered rank/singular values, and energy-rule `k`.
- `read_text(M, center=False, k=(0,1))` — Projects high-D text point cloud to 2D via SVD and plots all 4 sign-flip orientations.
- `kart()` — Prints the compact Turkish quick-reference card.

## Weeks 3–4 (Linear Algebra)
- `coords(B, v)` — Coordinates `x` such that `B x = v` (exact solve or least-squares).
- `proj(A)` — Orthogonal projection matrix `A @ pinv(A)` onto `C(A)`.
- `axb(A, b)` — Classifies `Ax = b` as `unique`, `infinitely many`, or `none`.
- `subspaces(M=None, shape=None, r=None)` — Prints dimensions of all four fundamental subspaces.
- `vnorms(**vecs)` — Prints $\ell_1, \ell_2, \ell_2^2, \ell_\infty$ norms.
- `principal_angles(A, B)` — Principal angles (deg) and intersection dimension between `col(A)` and `col(B)`.
- `rank_AB_bounds(rA, rB, k)` — Sylvester rank inequality bounds for `A (m x k)` and `B (k x n)`.

## Weeks 5–6 (SVD, PinV, CUR, PCA)
- `rank_k(M, k)` — Best rank-`k` approximation + spectral error, Frobenius error, nuclear norm, condition number.
- `energy_k(s, frac=0.90)` — Smallest `k` reaching `frac` of $\sum \sigma_i^2$.
- `gd_rank(M)` — Gavish–Donoho hard-threshold rank estimate (unknown noise).
- `SVD536(Mn)` — Denoised matrix via Gavish–Donoho truncated SVD.
- `coords_2d(M, k=2, center=True)` — PCA-style coordinates `Sigma[:k] Vt[:k]` and basis `U[:, :k]`.
- `pinv_solve(A, b)` — `x = A^+ b` with residual and `||x||` printout.
- `cur(M, cols, rows)`, `cur_fill_row(M, bad_row, good_cols, rows)`, `CUR536(Mn, k)` — Exact and leverage-score CUR.
- `align_2d(D, C)`, `lose_in_highD(S, d=10, noise=0, shift=0)`, `DataFromUnionOfSubspaces(...)` — Subspace embedding & alignment.

## Weeks 7–8 (Clustering, Graphs, SIM, RANSAC)
- `kmeans_labels(M, k)`, `hier_labels(M, k, method='complete')`, `dendro(M, method='complete')`
- `sort_points(M, K=-1)` — Letters-in-Strings alignment + single-linkage clustering.
- `minmax(M)`, `zscore(M)`, `mahalanobis(x, M)` — Feature scaling and Mahalanobis distance.
- `adj_from_edges(edges)`, `laplacian_info(A)` — Adjacency, `L = D - A`, zero eigenvalues, Fiedler split.
- `ideal_similarity(labels)`, `shape_interaction(M, r=None)`, `spectral_labels(W, k)`
- `ransac_N(e, s, p=0.99)`, `ransac_plane(P, thr, N=200)`

## Week 9 (Search)
- `grid_bfs()`, `grid_dfs()`, `grid_ucs()`, `grid_astar()`, `manhattan()`
- `dijkstra(edges, src)`, `bellman_ford(edges, src)`, `floyd_warshall(edges)`, `mst(edges)`, `minimax(P)`
