# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Espinosa-García et al.'s Conjecture 1 on wheel-graph extinction sets

## Original statement

    Let $W_n=K_1\vee C_{n-1}$ be the wheel graph with $n$ vertices, and let $\mathcal E(W_n)$ denote its extinction set for the synchronous graph cellular automaton specified below. Is it true that
    
    $$\mathcal E(W_n)=\{3\}\cup\{R\in\mathbb Z_{>0}:R\ge n-1\}$$
    
    for every even integer $n\ge 12$, and that
    
    $$\mathcal E(W_n)=\{4\}\cup\{R\in\mathbb Z_{>0}:R\ge n-1\}$$
    
    for every odd integer $n\ge 17$?

## Source or original work

    Manuel A. Espinosa-García, Ana Paulina Figueroa, Julián A. Fresán-Figueroa, Gerardo L. Maldonado, and L. Ariadna Sánchez-Solís, Extinction thresholds in a graph-based model of HIV infection dynamics, arXiv:2608.00340v1 (31 July 2026), DOI 10.48550/arXiv.2608.00340. §4, Conjecture 1, p. 14 (both parity cases), and §2, p. 3, equation (1) and the definition of the extinction set.

## Definitions and assumptions

    The graph is finite, simple and connected. In $W_n$, vertex $0$ is adjacent to every other vertex, and vertices $1,\ldots,n-1$ form a cycle. At each nonnegative integer time $t$, a state is a function $f_t:V(W_n)\to\{0,1,2\}$, with the three labels 0 (healthy), 1 (infected) and 2 (dead). Admissible initial states are all functions $f_0:V(W_n)\to\{0,1\}$, regarded as states taking values in $\{0,1,2\}$. The replacement parameter $R$ is a positive integer. Write $d_{t,I}(v)=|\{u\in N(v): f_t(u)=1\}|$. All vertices update simultaneously according to equation (1) of the source:
    
    $$f_{t+1}(v)=\begin{cases}0 & f_t(v)=0,\ d_{t,I}(v)=0,\\0 & f_t(v)=2,\ d_{t,I}(v)<R,\\1 & f_t(v)=0,\ d_{t,I}(v)\ge 1,\\1 & f_t(v)=2,\ d_{t,I}(v)\ge R,\\2 & f_t(v)=1.\end{cases}$$
    
    Let $0_{W_n}$ denote the state identically zero. The extinction set is
    
    $$\mathcal E(W_n)=\{R\in\mathbb Z_{>0}:\forall f_0:V(W_n)\to\{0,1\},\ \exists t\in\mathbb Z_{\ge 0},\ f_t=0_{W_n}\}.$$
    
    Here $f_t$ is the evolution from $f_0$ with parameter $R$. The state $0_{W_n}$ is fixed by the update, so reaching it at some time is sufficient for extinction.
