# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can process matrices violate the tripartite two-causal bound for the sum of conditional LGYNI terms?

## Original statement

    In the tripartite lazy scenario, parties $A,B,C$ receive binary inputs $x,y,z$ and return binary outputs $a,b,c$. An input of zero forces the corresponding output to be zero. Write $p(abc\mid xyz)$ for the full joint conditional probability. The laziness rule identifies each marginal in equation (6) with the corresponding full probability below.
    
    $$
    \begin{aligned}
    I_2(p)={}&1+2\bigl[p(100\mid100)+p(010\mid010)+p(001\mid001)\bigr]\\
    &-\bigl[p(110\mid110)+p(011\mid011)+p(101\mid101)\bigr].
    \end{aligned}
    $$
    
    Do there exist finite-dimensional local quantum systems, a valid tripartite process matrix, and lazy local instruments that generate a correlation $p$ with $I_2(p)<0$?
    
    Equivalently, can the sum in equation (7) be strictly less than $-1$? Its three terms come from the three pairs of parties. For each pair, add the two single-party probabilities when just the respective party receives input one, then subtract the joint probability that both output one when both receive input one. The third party's input is zero throughout each term.

## Source or original work

    Alastair A. Abbott, Julian Wechs, Fabio Costa and Cyril Branciard, Genuinely Multipartite Noncausality, Quantum 1, 39 (2017). The question is posed in Section 3.2 on page 6. The lazy scenario is defined in Section 3 on page 4. Section 3.1.2 on page 5 gives the inequality and its equivalent sum of conditional terms.

## Definitions and assumptions

    Each party $X\in\{A,B,C\}$ has a finite-dimensional complex quantum input space $X_I$ and output space $X_O$. The six dimensions range independently over all positive integers.
    
    Use the unnormalized Choi matrix convention. For each party, a channel has a positive semidefinite Choi matrix $T^X$ on $X_I\otimes X_O$ with $\operatorname{Tr}_{X_O}T^X=I_{X_I}$. A valid process matrix $W$ is positive semidefinite on the tensor product of all six spaces and satisfies
    $$
    \operatorname{Tr}\bigl[W(T^A\otimes T^B\otimes T^C)\bigr]=1
    $$
    for every triple of local channel Choi matrices.
    
    For each party $X$, each setting $s\in\{0,1\}$, and each outcome $r\in\{0,1\}$, the instrument element $M^X_{r\mid s}$ is a positive semidefinite Choi matrix. For each setting the sum $M^X_{0\mid s}+M^X_{1\mid s}$ is a channel Choi matrix. The single allowed outcome at setting zero is represented by $M^X_{1\mid 0}=0$. The conditional probabilities use the process matrix rule
    $$
    p(abc\mid xyz)=
    \operatorname{Tr}\bigl[W(M^A_{a\mid x}\otimes M^B_{b\mid y}\otimes M^C_{c\mid z})\bigr].
    $$
