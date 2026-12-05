---
name: me536-clustering-graphs
description: Implements ME 536 Weeks 7-8 clustering, feature scaling, Mahalanobis distance, graph Laplacian analysis, Shape Interaction Matrix (SIM), spectral clustering, and RANSAC in Colab. Use for k-means, hierarchical clustering, dendrograms, 81-city MDS, graph adjacency/Laplacian, Fiedler partitioning, subspace clustering (SIM), or outlier-robust RANSAC fitting. Do not use for graph pathfinding/search algorithms like BFS/Dijkstra/A* (use me536-search-algorithms).
---

# ME 536 — Clustering, Graphs, Spectral, SIM & RANSAC (Weeks 7–8)

## Algorithm Selection Decision Tree

- **Compact, roughly spherical clusters & `k` known:** Use **k-means** (`kmeans_labels(M, k)`). Check elbow curve for `k` and run multiple initializations (`n_init >= 10`) because k-means converges to local minima.
- **Need hierarchy / unknown `k` / pairwise distance matrix (e.g., 81 Turkish cities):** Use **Hierarchical Clustering** (`hier_labels`, `dendro`). Compare `single` (chaining, good for connected letters/rings), `complete` (compact), `average`, and `ward`.
- **Features on different physical scales (e.g., weight vs height):** Apply **Min-Max** (`minmax(M)`) or **Z-score** (`zscore(M)`) before Euclidean distances; use **Mahalanobis distance** (`mahalanobis(x, M)`) when features are correlated or elliptical.
- **Non-convex shapes (concentric rings, moons) or graph-structured data:** Build similarity/adjacency matrix $W$ (e.g., sigmoid $f_s$ on distances) $\rightarrow$ **Graph Laplacian** $L = D - W$ $\rightarrow$ **Spectral Clustering** (`laplacian_info`, `spectral_labels`).
- **Intersecting linear subspaces (e.g., crossing lines, plane + line):** Use **Shape Interaction Matrix** $\text{SIM} = V_r V_r^T = M^+ M$ (`shape_interaction(M, r)`). Apply matrix power / thresholding (Theorem 3) before clustering.
- **Fitting a geometric model (line/plane) under heavy outliers:** Use **RANSAC** (`ransac_N(e, s, p)` for iteration count, `ransac_plane(P, thr)`).

## Critical ME 536 Pitfalls to Avoid

1. **Transpose Trap:** `M` is `d x n` (columns = points). Always pass `M.T` to `KMeans`, `linkage`, or `pdist`!
2. **Signed vs. Unsigned Incidence Matrix (Week 8 Slide Note):**
   - For undirected graphs, $L = D - A = J_{\text{signed}}^T J_{\text{signed}}$ requires each edge row in $J$ to have one `+1` and one `-1`.
   - Using unsigned `{+1, +1}` produces the signless Laplacian $D + A$, NOT $D - A$!
3. **Similarity vs. Distance Reading:** In weighted graph cuts, high weight = high *similarity* (strong connection). If given a *distance* matrix, convert to similarity (e.g., reversed sigmoid or Gaussian kernel $\exp(-d^2 / 2\sigma^2)$) before forming $L = D - W$.

## Core Colab Recipes

### 1. Graph Laplacian, Component Count & Fiedler Partition

```python
import numpy as np

def analyze_laplacian(W, tol=1e-8):
    """Compute unnormalized Laplacian L = D - W, component count, and Fiedler split."""
    W = np.asarray(W, dtype=float)
    D = np.diag(W.sum(axis=1))
    L = D - W
    evals, evecs = np.linalg.eigh(L)  # Symmetric -> real sorted eigenvalues
    n_components = int(np.sum(np.abs(evals) < tol))
    fiedler_val = evals[1] if len(evals) > 1 else None
    fiedler_vec = evecs[:, 1] if len(evals) > 1 else None
    print(f"Eigenvalues: {np.round(evals, 4)}")
    print(f"Connected components (# zero eigenvalues): {n_components}")
    if fiedler_vec is not None:
        print(f"Fiedler split (v2 > 0): {(fiedler_vec > 0).astype(int)}")
    return L, evals, evecs
```

### 2. Shape Interaction Matrix (SIM) for Subspace Clustering

```python
import numpy as np
from sklearn.cluster import KMeans

def sim_subspace_cluster(M, r, k_clusters, power=1):
    """Cluster columns of M (d x n) living in a union of subspaces via SIM = V_r V_r^T."""
    _, _, Vt = np.linalg.svd(np.asarray(M, float), full_matrices=False)
    Vr = Vt[:r, :].T                     # n x r
    Q = np.abs(Vr @ Vr.T) ** power       # Affinity matrix (0 across independent subspaces)
    np.fill_diagonal(Q, 0.0)
    # Spectral clustering on SIM affinity
    L = np.diag(Q.sum(axis=1)) - Q
    _, V = np.linalg.eigh(L)
    labels = KMeans(n_clusters=k_clusters, n_init=10, random_state=0).fit_predict(V[:, :k_clusters])
    return labels, Q
```

See `references/clustering_graph_traps.md` for RANSAC $N$, k-means decision boundaries, and linkage rules.
