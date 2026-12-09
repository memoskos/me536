---
name: me536-search-algorithms
description: Implements and traces ME 536 Week 9 uninformed, informed, graph, and adversarial search algorithms in Colab: BFS, DFS, Depth-Limited, Uniform Cost Search (UCS), A*, Dijkstra, Bellman-Ford, Floyd-Warshall, Kruskal/Prim MST, and Minimax. Use for Week 9 grid-search exercises, search tree traces, complexity comparisons, or shortest-path/MST tasks. Do not use for Graph Laplacian or spectral clustering (use me536-clustering-graphs).
---

# ME 536 — Search Algorithms (Week 9)

## Exact Week 9 Slide Conventions (Critical for Traces!)

When reproducing or checking the Week 9 grid-search examples (5x5 grid):
- **Coordinates:** 1-based `(row, col)` from `(1,1)` top-left to `(5,5)` bottom-right.
- **Default slide grid (`me536_toolkit.py`):**
  - `START = (4, 2)`, `GOAL = (1, 4)`
  - `BLOCKED = {(2,3), (3,3), (4,3)}`
  - `COST2 = {(1,2), (1,3), (2,2), (3,2), (4,4), (5,1)}` (cost 2.0; all other cells cost 1.0)
- **Neighbor expansion order:** **4-neighbors (no diagonals), CCW starting from 6 o'clock**:
  1. Down `(1, 0)` → `(r+1, c)`
  2. Right `(0, 1)` → `(r, c+1)`
  3. Up `(-1, 0)` → `(r-1, c)`
  4. Left `(0, -1)` → `(r, c-1)`
- **DFS stack detail:** Push neighbors onto the stack in **reverse** `ORDER` (`reversed(list(nbrs(c)))`) so that the first neighbor in `ORDER` is popped and expanded first.
- **Operator rule:** Successor function `S(x)` must avoid unpassable cells and repeated states.

## Graph Algorithm Traps & Minimax Rules

- **BFS / UCS / A\*:**
  - **BFS (FIFO):** Guarantees minimum number of steps on unweighted graphs.
  - **UCS:** Expands by path cost $g(n)$; optimal for non-negative edge costs.
  - **A\*:** Expands by $f(n) = g(n) + h(n)$. When every step cost is $\ge 1$, **Manhattan distance** is admissible (never overestimates true remaining cost).
- **Dijkstra:** Works **only** with non-negative edge weights; can return wrong results if any edge weight is negative.
- **Bellman-Ford:** Handles negative edge weights and detects negative cycles.
- **Floyd-Warshall:** Computes all-pairs shortest paths between every pair of vertices.
- **MST (Kruskal / Prim):** On an undirected connected graph, always has exactly $|V| - 1$ edges and minimizes total spanning weight (**not** a shortest-path tree).
- **Minimax:** In payoff matrix `P`, rows = Player A's actions, columns = Player B's replies, entries = A's payoff. Player A maximizes the worst-case payoff: **maximum of row minima** ($\max_i \min_j P_{i,j}$).

## Decision Tree: Which Algorithm?

| Problem Type | Algorithm | Toolkit Function |
|---|---|---|
| Unweighted shortest path (fewest steps) | **BFS** (queue / FIFO) | `grid_bfs(s, g)` |
| Low memory, any path (may loop if graph not tracked) | **DFS** (stack / LIFO) | `grid_dfs(s, g)` |
| Non-negative step/edge costs, no heuristic | **UCS / Dijkstra** (priority queue on $g(n)$) | `grid_ucs()` / `dijkstra(edges, src)` |
| Non-negative costs + admissible heuristic $h(n)$ | **A*** (priority queue on $f(n)=g(n)+h(n)$) | `grid_astar()` |
| Graph with negative edge weights | **Bellman-Ford** | `bellman_ford(edges, src)` |
| All-pairs shortest paths | **Floyd-Warshall** | `floyd_warshall(edges)` |
| Connect all nodes with minimum total weight | **MST (Kruskal / Prim)** | `mst(edges, algorithm='kruskal')` |
| Two-player zero-sum payoff matrix | **Minimax** | `minimax(P)` |

## Colab Grid Visualization Recipe

```python
import numpy as np
import matplotlib.pyplot as plt

def plot_grid_search(path, expanded, n=5, blocked={(2,3),(3,3),(4,3)}, cost2={(1,2),(1,3),(2,2),(3,2),(4,4),(5,1)}, title="Search"):
    """Visualize 1-based ME 536 grid, expanded order, and final path."""
    grid = np.ones((n, n))
    for r, c in cost2: grid[r-1, c-1] = 0.75
    for r, c in blocked: grid[r-1, c-1] = 0.15

    fig, ax = plt.subplots(figsize=(5, 5))
    ax.imshow(grid, cmap='gray', vmin=0, vmax=1)
    for idx, (r, c) in enumerate(expanded):
        ax.text(c-1, r-1, str(idx), ha='center', va='center', color='tab:blue', fontsize=9)
    if path:
        ys = [r-1 for r, _ in path]
        xs = [c-1 for _, c in path]
        ax.plot(xs, ys, '-o', color='tab:red', lw=2.5, ms=7, label='Path')
    ax.set_xticks(range(n)); ax.set_xticklabels(range(1, n+1))
    ax.set_yticks(range(n)); ax.set_yticklabels(range(1, n+1))
    ax.set_title(f"{title} | steps={len(path)-1}, expanded={len(expanded)}")
    ax.grid(True, color='black', alpha=0.25); ax.legend(); plt.show()
```

See `references/search_comparison.md` for completeness, optimality, and time/space complexities.
