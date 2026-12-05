---
name: me536-colab-scaffold
description: Sets up ME 536 (Design of Intelligent Machines) Google Colab notebooks and Python cells with syllabus-compliant headers, Drive mounting, me536_toolkit.py imports, instructor GitHub utilities, and d-by-n matrix convention checks. Use when creating, refactoring, or auditing any ME 536 .ipynb notebook or Colab script. Do not use for non-ME536 general software projects.
---

# ME 536 Colab & Notebook Scaffold

Use this skill whenever creating or updating a Colab `.ipynb` notebook or Python script for **ME 536 (METU, Prof. A. Buğra Koku)**.

## Mandatory Course Rules (Syllabus Compliance)

1. **AI Prompt Disclosure Header:** Whenever AI helps author code for an assignment, quiz, or project, include a comment block at the top of the cell/file listing the exact prompt(s) used and any external references/URLs.
2. **Crash-Proof Execution:** Never leave unhandled edge cases (empty arrays, mismatched shapes, division by zero, rank-deficient inverses). Prefer `np.linalg.pinv` / `np.linalg.lstsq` over fragile `np.linalg.inv` unless invertibility is explicitly verified.
3. **Comment Density & Naming:** Write meaningful variable names and thorough step-by-step comments explaining *why* each mathematical operation is performed ("almost more comments than code").
4. **Language & Terminology:** Explanations/comments may be Turkish or English per user preference, but keep technical linear algebra / ML terms in **English** (`subspace`, `projection`, `orthonormal`, `Laplacian`, `eigenvalue`, `dendrogram`, etc.).
5. **Matrix Shape Convention (`d x n`):**
   - ME 536 stores data as **$M \in \mathbb{R}^{d 	imes n}$** (**columns = data points**, $d$ = ambient dimension, $n$ = number of points).
   - `scikit-learn` and `scipy.cluster` expect **$n 	imes d$** (rows = data points). Always transpose (`M.T`) at the library boundary and transpose centers back (`.T`).

## Standard Colab Setup Cell

```python
# =============================================================================
# ME 536 — Colab Environment Setup
# AI Prompt Log: <paste exact prompt used here if submitting>
# References: ME 536 Course Notes, bugrakoku/bug_python_utils, me536_toolkit.py
# =============================================================================
import os
import sys
import numpy as np
import matplotlib.pyplot as plt

# Option A: Mount Google Drive and load existing ME536 toolkit
IN_COLAB = 'google.colab' in sys.modules
if IN_COLAB:
    from google.colab import drive
    drive.mount('/content/drive', force_remount=False)
    ME536_DIR = '/content/drive/MyDrive/ME536'
    if os.path.isdir(ME536_DIR) and ME536_DIR not in sys.path:
        sys.path.insert(0, ME536_DIR)

try:
    from me536_toolkit import *
    print("me536_toolkit loaded. Run kart() to print the function reference.")
except ImportError:
    print("me536_toolkit.py not found in path; running standalone NumPy/SciPy mode.")
```

## Decision Tree: Toolkit vs. Standalone Implementation

- **Quick exploration / quiz verification / midterm prep:** Import `me536_toolkit` and reuse its tested helpers (see `references/toolkit_cheatsheet.md`).
- **Homework / conceptual study / oral defense prep:** Write the explicit NumPy implementation first with clear comments, then cross-check the numerical result against `me536_toolkit` using `assert np.allclose(...)`.

## Pre-Submission / Quiz Sanity Checklist

Before finalizing any numerical answer or notebook cell, verify:
- [ ] **Shape check:** Is `M` really `d x n` (columns = points) or did the file load as `n x d`? Print `M.shape`.
- [ ] **Centering check:** Does the data live on an affine subspace (non-zero mean)? Compare `rank(M)` vs `rank(M - M.mean(axis=1, keepdims=True))`.
- [ ] **Indexing check:** Does the question expect 0-based (Python) or 1-based (MATLAB/slide) indices?
- [ ] **Numerical tolerance:** Are near-zero singular/eigenvalues (`~1e-15`) treated as zero?
- [ ] **Determinacy check:** For theoretical rank/solution questions, could the answer be `"cannot be determined"`?

For the full list of already-available functions in `me536_toolkit.py`, read `references/toolkit_cheatsheet.md`.
