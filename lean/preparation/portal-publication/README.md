# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bhoria–Eyyunni–Santra Question 3 on the overpartition threshold identity

## Original statement

    An overpartition of $n$ is a partition of $n$ in which the first occurrence of each part size may independently be overlined. Let $\mathcal{O}_n$ be the set of all overpartitions of $n$. For $o\in\mathcal{O}_n$, let $S(o)$ be its set of overlined sizes, $L(o)$ its largest part, and $m_r(o)$ the total multiplicity of size $r$, including its overlined occurrence if present. Set $L(o)=0$ for the empty overpartition. For a positive integer $k$, define the threshold count
    $$
    U_k(n)=\sum_{o\in\mathcal{O}_n}\#\{r\in\mathbb{Z}:1\le r\le L(o),\ m_r(o)<k\}.
    $$
    Absent sizes in this interval count because their multiplicity is zero. Let $T(n)$ be the total number of part occurrences across $\mathcal{O}_n$, and let
    $$
    N_j(n)=\sum_{o\in\mathcal{O}_n}\bigl(m_j(o)-\mathbf{1}_{\{j\in S(o)\}}\bigr)
    $$
    be the total number of nonoverlined occurrences of size $j$.
    
    Question 3 asks for a concise overpartition analogue of Theorem 2.9. Prove the following finite identity, which gives such an analogue:
    $$
    U_k(n)=T(n)-2\sum_{j=k}^n(-1)^{j-k}N_j(n).
    $$
    The equality is in $\mathbb{Z}$, with an empty sum when $k>n$. The target also includes $n=0$ using the empty overpartition convention.

## Source or original work

    Subhash Chand Bhoria, Pramod Eyyunni, and Subhrangsu Santra, On the number of missing integers in partitions, arXiv:2604.12557v1, 14 April 2026. §4, Question 3, p. 17. DOI 10.48550/arXiv.2604.12557.

## Definitions and assumptions

    The threshold $k$ is a positive integer and $n$ is a nonnegative integer. Every legal choice of overlining is included.
