# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beccaria–Hagendorf first-site density limit for the shortened type-one staggered chain

## Original statement

    Define the normalized probability of occupation of the first site by
    $$\rho_n^{(1)}(y)=\frac{\langle\Psi_n(y),c_1^\dagger c_1\Psi_n(y)\rangle}{\|\Psi_n(y)\|^2}.$$
    For every fixed positive real coupling $y$, prove or disprove the conjecture that the thermodynamic limit exists and satisfies
    $$\lim_{n\to\infty}\rho_n^{(1)}(y)=
    \begin{cases}
    \dfrac{1+44y^2-8y^4-(1+8y^2)^{3/2}}{32y^2},&0< y\le1,\\[6pt]
    \dfrac{1+12y^2-8y^4+8y(y^2-1)^{3/2}}{16y^2},&y\ge1.
    \end{cases}$$
    Both expressions give $5/16$ at $y=1$. At $y=0$ the ground state described in the source occupies the first site, and the weak-coupling expression has removable limit $1$. For negative real coupling the occupation density is even in $y$, as follows from the diagonal sign transformation of the occupation basis under reversal of the coupling described in the source. Thus the complete real-parameter formulation uses the displayed formula at $|y|$ and the value $1$ at zero. The assertion concerns the limit along all positive integers $n$, for every fixed coupling and any choice of nonzero zero-energy ground-state representatives. The source observes that the weak-coupling expression agrees with the conjectured boundary density for a chain of length $3n$.

## Source or original work

    Beccaria and Hagendorf, 2012, A staggered fermion chain with supersymmetry on open intervals, Section Four dot One dot Three, printed page fifteen. The authors explicitly conjecture the infinite-system boundary density from scale-free series.

## Definitions and assumptions

    For each positive integer $n$, take an open chain of $N=3n-1$ sites numbered from $1$ to $N$ and the occupation-number basis of spinless fermions. Admissible words $a=(a_1,\ldots,a_N)\in\{0,1\}^N$ satisfy $a_j a_{j+1}=0$ for $1\le j<N$. The ground state is in the sector $\sum_{j=1}^N a_j=n$. The fermionic annihilation operator $c_j$ removes an occupied fermion with sign $(-1)^{\sum_{i<j}a_i}$ and acts as zero on an empty site, with creation given by its Hilbert adjoint. Put $P_j=1-c_j^\dagger c_j$ and $P_0=P_{N+1}=1$ for the inaccessible empty boundary sites. The dressed operators $d_j=P_{j-1}c_jP_{j+1}$ preserve nearest-neighbour exclusion. For a fixed real parameter $y$, take staggering I,
    $$\lambda_{3p-2}=y,\qquad \lambda_{3p-1}=1,\qquad \lambda_{3p}=y,$$
    for $1\le p\le n$ at the sites that exist in the chain, and set
    $$Q_n(y)=\sum_{j=1}^N\lambda_j d_j,\qquad H_n(y)=Q_n(y)Q_n(y)^\dagger+Q_n(y)^\dagger Q_n(y).$$
    Let $\Psi_n(y)$ be a nonzero zero-energy ground state in the specified particle sector. By positivity, $H_n(y)\Psi_n(y)=0$ is equivalent to $Q_n(y)\Psi_n(y)=Q_n(y)^\dagger\Psi_n(y)=0$. Section Two dot One of the source gives the existence and uniqueness up to scale for nonzero couplings, and Section Four dot One dot One determines the zero-coupling state.
