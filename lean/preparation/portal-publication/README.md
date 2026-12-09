# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhan–Gupta–Hillery Conjecture 1 on Dicke-state optimality for detector sensors

## Original statement

    In the tensor-product eigenbasis of $U$, let $S_k$ be the set of basis words with exactly $k$ occurrences of $u_+$. For two fixed distinct sensor positions, let $R_k$ and $L_k$ count the words in $S_k$ whose entries at those positions agree and differ, respectively. Choose any $\ell\in\{0,\ldots,n\}$ minimizing
    $$
    \frac{R_k+\cos(2\theta)L_k}{R_k+L_k}
    \quad\text{over }k\in\{0,\ldots,n\}.
    $$
    Take the initial state $\varphi$ with squared amplitudes $1/\binom{n}{\ell}$ on $S_\ell$ and zero elsewhere. The amplitudes on $S_\ell$ may have any phases. The equal-phase choice is a Dicke state in this basis.
    
    For an arbitrary normalized initial pure state $\psi$, let $\psi_i=(I^{\otimes i}\otimes U\otimes I^{\otimes(n-i-1)})\psi$ be the state when sensor $i$ fires, where $0\le i<n$. Its optimal error probability is
    $$
    P(\psi,U)=1-\max_{\{M_i\}}\frac1n\sum_{i=0}^{n-1}\langle\psi_i,M_i\psi_i\rangle,
    $$
    where the maximum is over all global POVMs with one outcome per sensor, $M_i\succeq 0$ and $\sum_iM_i=I$. Does every proposed $\varphi$ satisfy $P(\varphi,U)\le P(\psi,U)$ for every normalized pure initial state $\psi$?

## Source or original work

    Caitao Zhan, Himanshu Gupta, and Mark Hillery, Optimizing Initial State of Detector Sensors in Quantum Sensor Networks, arXiv:2306.17401v6 (8 August 2024). Journal record in ACM Transactions on Quantum Computing 5(2), Article 10 (2024), DOI 10.1145/3655028. Section 5, Conjecture 1, p. 10 of arXiv v6. Section 2 (pp. 2–3) gives the model, and Section 4, Theorem 2 and Observation 1 (pp. 6–7), gives the threshold and the counts. Section 6, Eqs. (17)–(20), specifies the minimum-error POVM objective.

## Definitions and assumptions

    Let $n\ge 3$. Exactly one of the $n$ qubit sensors fires, each with prior probability $1/n$. Firing applies the same one-qubit unitary $U$, with eigenvalues $e^{\pm i\theta}$ and orthonormal eigenvectors $u_\pm$, at the firing position. Put $q=\lceil n/2\rceil$ and $T=\frac12\arccos(-(q-1)/q)$. Use radians and take $\theta\in(0,T]\cup[\pi-T,\pi)$.
