# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Consiglio–Apollaro–Wieśniak’s closest separable state conjecture for low-branch X-MEMS

## Original statement

    Let $n\ge 2$ be an integer, $N=2^{n-1}$, and $\gamma\in\mathbb C$ satisfy $|\gamma|\le 1/(N+1)$. Index matrices by $x\in\{0,1\}^n$ in binary order, with the first qubit most significant. Write $0^n$ and $1^n$ for the all-zero and all-one words.
    
    The low-branch maximally entangled mixed X-state $\rho=\widetilde X_n(\gamma)$ of (A1)–(A2) has diagonal entries $1/(N+1)$ at all words with first bit zero and at $1^n$, and zero at the other words. Its entries at $(0^n,1^n)$ and $(1^n,0^n)$ are $\gamma$ and $\bar\gamma$, respectively, and all other off-diagonal entries are zero.
    
    Write $S_n(a,b,d)$ for the proposed form (A11). Its diagonal entries at $0^n$ and $1^n$ are $a/2$, at every other word with first bit zero are $b/(N-1)$, and at every other word with first bit one are $(1-a-b)/(N-1)$. Its two opposite-corner entries are $d$ and $\bar d$, and all other off-diagonal entries are zero. The parameters satisfy
    $$
    0\le a\le 1,\qquad 0\le b\le 1,\qquad a+b\le 1,\qquad |d|\le a/2.
    $$
    
    A fully separable state is a finite convex mixture of tensor products of $n$ one-qubit density matrices (positive semidefinite Hermitian matrices of trace one). Set $D(\rho,\sigma)=\operatorname{Tr}((\rho-\sigma)^2)$ on density matrices, the squared Hilbert–Schmidt distance of (1).
    
    Is it true that for every such $n$ and $\gamma$ there exist real $a,b$ and complex $d$ obeying these restrictions such that $\sigma=S_n(a,b,d)$ is fully separable and the following inequality holds for every fully separable state $\tau$?
    
    $$
    D(\rho,\sigma)\le D(\rho,\tau)
    $$
    
    This is the low-branch restriction of the conjecture in Appendix A.3, equation (A11).

## Source or original work

    Mirko Consiglio, Tony J. G. Apollaro and Marcin Wieśniak, A Variational Approach to the Quantum Separability Problem, arXiv:2209.01430v2 (17 November 2022), Phys. Rev. A 106, 062413 (2022), DOI: 10.1103/PhysRevA.106.062413. arXiv:2209.01430v2, Appendix A.3, p. 9, sentence immediately before Eq. (A11) and its parameter restrictions. The low branch is Eqs. (A1), (A2a)–(A2b), p. 8. Section II, p. 2, Eqs. (1)–(5), defines the distance and separability.

## Definitions and assumptions

    $n\in\mathbb{N}$, $n\ge 2$, $N=2^{n-1}$, $\gamma\in\mathbb{C}$ and $|\gamma|\le 1/(N+1)$. In (A11), $a,b\in[0,1]$, $a+b\le 1$, $d\in\mathbb{C}$ and $|d|\le a/2$. Full separability uses the convex mixtures of one-qubit density-matrix products described in the statement.
