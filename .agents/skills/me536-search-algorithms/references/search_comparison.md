# Week 9 Reference: Search Strategy Comparison

| Strategy | Complete? | Optimal? | Time Complexity | Space Complexity |
|---|---|---|---|---|
| **BFS** | Yes (finite $b$) | Yes (if unit step cost) | $O(b^d)$ | $O(b^d)$ |
| **DFS** | No (infinite depth) | No | $O(b^m)$ | $O(b m)$ (current branch only) |
| **UCS** | Yes (step cost $\ge \epsilon > 0$) | Yes | $O(b^{1 + \lfloor C^*/\epsilon \rfloor})$ | $O(b^{1 + \lfloor C^*/\epsilon \rfloor})$ |
| **A*** | Yes | Yes (if $h$ admissible for tree, consistent for graph) | Exponential worst-case | $O(b^d)$ |

## Heuristic Checks for A*
- **Admissible:** $0 \le h(n) \le h^*(n)$ (never overestimates true remaining cost).
  - On the Week 9 grid with 4-neighbors and minimum cell cost `1.0`, **Manhattan distance** $|r_1 - r_2| + |c_1 - c_2|$ is admissible and consistent.
- **Total Search Cost (Week 9 Terminology):**
  - **Path cost (online cost):** Sum of edge/step costs along the returned solution path.
  - **Search cost (offline cost):** Time and memory spent finding the path.
  - **Total cost:** Path cost + Search cost.

## Graph Algorithms & Conceptual Traps
- **DFS stack order:** Neighbors are pushed in reverse `ORDER` (`down, right, up, left` → pushed `left, up, right, down`) so the first neighbor in `ORDER` is popped and expanded first.
- **Dijkstra:** Only valid for non-negative edge weights; negative weights can cause incorrect shortest paths.
- **Bellman-Ford:** Handles negative edge weights and detects negative-weight cycles.
- **Floyd-Warshall:** Finds all-pairs shortest paths (returns the full $|V| \times |V|$ distance matrix).
- **MST (Kruskal / Prim):** On an undirected connected graph, always contains exactly $|V| - 1$ edges and minimizes total tree weight (distinct from a shortest-path tree).

## Minimax
- Payoff matrix $P$: rows = Player A's moves, columns = Player B's responses, entries = Player A's payoff.
- Player A selects $\arg\max_i \min_j P_{i,j}$ (maximizes the guaranteed minimum payoff across rows).
