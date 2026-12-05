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
