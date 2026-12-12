# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Caro–Škrekovski–Zarb Problem 52 on whether the least degree spread is nondecreasing in the minimum degree of maximal planar graphs

## Original statement

    Consider every $k\in\mathbb{N}$ and every $n\in\mathbb{N}$ for which all three classes of maximal planar graphs on $n$ vertices with minimum degree exactly $3$, $4$, or $5$ are nonempty. Does the following inequality hold?
    
    $$\operatorname{MP}(n,3,k)\leq \operatorname{MP}(n,4,k)\leq \operatorname{MP}(n,5,k).$$

## Source or original work

    Yair Caro, Riste Škrekovski and Christina Zarb. Spreads of degrees in maximal planar graphs – an exposition. 2026. Section Five, Problem 52.

## Definitions and assumptions

    Let $G$ be a finite simple graph and let $k\in\mathbb{N}$, including zero. Define its degree spread parameter by
    
    $$\operatorname{sp}(G,k)=\max_{p\in\mathbb{N}}\bigl|\{v\in V(G): p\leq \deg_G(v)\leq p+k\}\bigr|.$$
    
    A graph is maximal planar if it is planar and adding any missing edge makes it nonplanar. For $\delta\in\{3,4,5\}$, let $\operatorname{MP}(n,\delta,k)$ be the minimum of $\operatorname{sp}(G,k)$ over maximal planar graphs $G$ with exactly $n$ vertices and minimum degree exactly $\delta$.
