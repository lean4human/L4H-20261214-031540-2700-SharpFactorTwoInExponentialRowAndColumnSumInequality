# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharpness of the factor two in the exponential row and column sum inequality

## Original statement

    Let $m,n$ be positive integers, let $(\mu_{ij})$ be an $m\times n$ matrix with strictly positive real entries, and let $x>0$ be real. Write $\nu_i=\sum_{j=1}^{n}\mu_{ij}$ for its row sums and $\tau_j=\sum_{i=1}^{m}\mu_{ij}$ for its column sums.
    
    Is two the largest real constant $C$ for which the following inequality holds for every such choice of dimensions, matrix, and $x$?
    
    $$
    \sum_{i=1}^{m} \frac{1}{\exp(x/\nu_i)-1}
    +\sum_{j=1}^{n} \frac{1}{\exp(x/\tau_j)-1}
    \ge C\sum_{i=1}^{m}\sum_{j=1}^{n}\frac{1}{\exp(x/\mu_{ij})-1}.
    $$

## Source or original work

    Feng Qi, Wen-Hui Li, Shu-Bin Yu, Xin-Yu Du, and Bai-Ni Guo. A Ratio of Many Gamma Functions and Its Properties with Applications. First arXiv version, 2019. The third open problem in Section Six, subsection Three, on page eight asks about the inequality in Theorem Three dot One.

## Definitions and assumptions

    The dimensions range independently over the positive integers and include $m=n=1$. Each entry and $x$ range over the strictly positive reals. The same coefficient $C$ is required for all choices.
