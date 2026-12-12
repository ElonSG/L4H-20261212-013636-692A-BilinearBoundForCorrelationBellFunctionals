# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A bilinear bound conjecture for bipartite correlation Bell functionals

## Original statement

    Does the following inequality hold for every choice of dimensions, settings, coefficient matrix, and binary sharp observables in the assumptions?
    
    $$
    \beta_Q^2\le\beta_C^2+
    4\sum_{\substack{1\le x,x'\le n\\x\ne x'}}
     \sum_{\substack{1\le y,y'\le m\\y\ne y'}}
     |M_{xy}M_{x'y'}|\,T^A_{xx'}T^B_{yy'}.
    $$
    
    Both sums run over ordered pairs of distinct settings.

## Source or original work

    Shengjun Wu (2026), Measurement-order dependence bounds uncertainty, contextuality, steering, and Bell nonlocality. Conjecture One in Section Five, subsection B, on printed page eleven. Section Eight on printed page fifteen calls it the main open question.

## Definitions and assumptions

    Let $n,m,d_A,d_B$ be arbitrary positive integers and let $M=(M_{xy})$ be any real $n\times m$ matrix. For each $1\le x\le n$ and $1\le y\le m$, take arbitrary binary sharp observables $A_x$ on $\mathbb C^{d_A}$ and $B_y$ on $\mathbb C^{d_B}$, respectively. Each is a Hermitian involution, so $A_x^*=A_x$, $A_x^2=I_{d_A}$, $B_y^*=B_y$, and $B_y^2=I_{d_B}$.
    
    Define the Bell operator and its quantum and classical bounds as follows. The norm $\|\cdot\|_{\mathrm{op}}$ is the operator norm induced by the Euclidean norm. For these fixed observables, $\beta_Q$ is the maximum of $|\operatorname{Tr}(\rho\mathcal B)|$ over all bipartite density matrices $\rho$.
    
    $$
    \mathcal B=\sum_{x=1}^{n}\sum_{y=1}^{m} M_{xy} A_x\otimes B_y,\qquad
    \beta_Q=\|\mathcal B\|_{\mathrm{op}},\qquad
    \beta_C=\max_{\substack{s\in\{-1,1\}^n\\t\in\{-1,1\}^m}}
    \sum_{x=1}^{n}\sum_{y=1}^{m}M_{xy}s_xt_y.
    $$
    
    For two binary sharp observables $U,V$ on one local space, write $P_a^U=(I+aU)/2$ and $P_b^V=(I+bV)/2$ for the spectral projections, with $a,b\in\{-1,1\}$. Their two Lüders records use the same input density matrix $\rho$ and label outcomes by observable.
    
    $$
    p_{UV}^{\rho}(a,b)=\operatorname{Tr}(\rho P_a^U P_b^V P_a^U),\qquad
    p_{VU}^{\rho}(a,b)=\operatorname{Tr}(\rho P_b^V P_a^U P_b^V).
    $$
    
    The total-variation order score maximizes the total-variation distance of these records over all local density matrices. Theorem One gives its commutator formula.
    
    $$
    T(U,V)=\max_{\rho}\frac12\sum_{a,b\in\{-1,1\}}
    \left|p_{UV}^{\rho}(a,b)-p_{VU}^{\rho}(a,b)\right|
    =\frac14\|UV-VU\|_{\mathrm{op}}.
    $$
    
    Write $T^A_{xx'}=T(A_x,A_{x'})$ and $T^B_{yy'}=T(B_y,B_{y'})$.
