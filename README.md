# ME 536 — Antigravity Agent Skills

Public Agent Skills package for **ME 536 (Design of Intelligent Machines)** covering Weeks 1–9, syllabus coding rules, and Colab/Drive integration.

## Included Skills (`.agents/skills/`)

| Skill | Scope |
|---|---|
| `me536-colab-scaffold` | Colab + Drive setup, `me536_toolkit.py` bridge, syllabus coding rules |
| `me536-linalg-subspaces` | Weeks 3–4: Change of basis, 4 fundamental subspaces, projection, Gram-Schmidt/QR, norms, principal angles |
| `me536-svd-dimred` | Weeks 5–6: Economy SVD, rank-k, 90% energy, Gavish–Donoho, pseudoinverse, PCA/centering, CUR, LDA |
| `me536-clustering-graphs` | Weeks 7–8: k-means, hierarchical/dendrogram, scaling, Mahalanobis, Graph Laplacian, SIM, spectral, RANSAC |
| `me536-search-algorithms` | Week 9: BFS, DFS, UCS, A*, Dijkstra, Bellman-Ford, Floyd-Warshall, MST, Minimax |

## Quick Load in Google Colab

Clone the repository and install globally or into `/content`:

```python
!git clone https://github.com/memoskos/me536-antigravity-skills.git /content/me536-antigravity-skills
!bash /content/me536-antigravity-skills/install_skills.sh --global
```

Or install into a specific workspace directory:

```python
!bash /content/me536-antigravity-skills/install_skills.sh --workspace /content
```

## Local Installation (macOS / Linux)

```bash
git clone https://github.com/memoskos/me536-antigravity-skills.git
cd me536-antigravity-skills
bash install_skills.sh --global
```

For detailed Turkish setup instructions and the Colab `me536_toolkit.py` mount cell, see [README_KURULUM.md](README_KURULUM.md).
