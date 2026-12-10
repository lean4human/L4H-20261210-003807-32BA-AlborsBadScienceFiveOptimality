# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimality of the five-dimensional bad science matrix of Albors et al.

## Original statement

    For a real five-by-five matrix with unit Euclidean row lengths, define the bad science functional
    
    $$\beta(A)=\frac{1}{32}\sum_{x\in\{-1,1\}^5}\|Ax\|_\infty,$$
    
    where the sum ranges over the 32 sign vectors. Albors et al. ask whether the following candidate is optimal.
    
    $$
    A_* = \frac{1}{2\sqrt{3}}\begin{pmatrix}
    2 & 2 & 0 & 0 & 2 \\
    -2 & 2 & 0 & 2 & 0 \\
    -2 & 0 & 0 & -2 & 2 \\
    0 & -\sqrt{3} & \sqrt{3} & \sqrt{3} & \sqrt{3} \\
    0 & \sqrt{3} & \sqrt{3} & -\sqrt{3} & -\sqrt{3}
    \end{pmatrix}.
    $$
    
    The candidate has unit rows and its value is $\beta(A_*)=(2+3\sqrt{3})/4$. Prove that for every real five-by-five matrix $A$ with unit Euclidean row lengths,
    
    $$\beta(A)\le\beta(A_*).$$

## Source or original work

    Alex Albors, Hisham Bhatti, Lukshya Ganjoo, Raymond Guo, Dmitriy Kunisky, Rohan Mukherjee, Alicia Stepin, and Tony Zeng, On the Structure of Bad Science Matrices, arXiv:2408.00933v2 (20 January 2025). §1.4 (Extremizers), p. 3, the displayed five-by-five matrix and “We do not know whether this matrix is indeed optimal.” The functional and row normalization are defined in §1, p. 1.

## Definitions and assumptions

    An admissible matrix is any $A\in\mathbb{R}^{5\times5}$ with $\sum_{j=1}^5 A_{ij}^2=1$ for every $i\in\{1,\ldots,5\}$. The sign vectors are counted uniformly. For $y\in\mathbb{R}^5$, $\|y\|_\infty=\max_{1\le i\le 5}|y_i|$.
