# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Girard and Gour’s Binegativity Upper Bound at Fixed Negativity and Concurrence

## Original statement

    For every two-qubit density matrix $\rho$ with fixed negativity $N(\rho)=\nu$ and concurrence $C(\rho)=c$ such that $c^2+\nu^2>0$, does the upper inequality of Girard and Gour’s Eq. (9) hold?
    $$
    N_2(\rho)\ \le\ \frac{\nu}{2}\,\frac{(c+\nu)^2}{c^2+\nu^2}.
    $$

## Source or original work

    Mark W. Girard and Gilad Gour, The binegativity of two qubits, arXiv:1701.02724v3, 10 February 2017. DOI 10.48550/arXiv.1701.02724. p. 3, “Properties of and bounds for the binegativity,” Eq. (9), right-hand inequality, and Fig. 3.

## Definitions and assumptions

    The state $\rho$ is a positive semidefinite matrix of trace one on $\mathbb C^2\otimes\mathbb C^2$. The operation $\Gamma$ is partial transpose on the second qubit, $(\rho^\Gamma)_{ij,kl}=\rho_{il,kj}$. For Hermitian $X$, let $X_-$ be its positive semidefinite spectral negative part, obtained by replacing each eigenvalue $\lambda$ by $\max(0,-\lambda)$. The definitions are
    $$
    N(\rho)=2\operatorname{Tr}[(\rho^\Gamma)_-],\qquad
    N_2(\rho)=\operatorname{Tr}[(\rho^\Gamma)_-]+2\operatorname{Tr}\!\left[\bigl(((\rho^\Gamma)_-)^\Gamma\bigr)_-\right].
    $$
    For a unit vector $\psi$, set $C(\psi)=2|\psi_{00}\psi_{11}-\psi_{01}\psi_{10}|$. For a density matrix, $C(\rho)$ is the infimum of $\sum_i p_i C(\psi_i)$ over all finite ensembles $\rho=\sum_i p_i|\psi_i\rangle\langle\psi_i|$ with unit vectors $\psi_i$, nonnegative weights $p_i$, and $\sum_i p_i=1$. The denominator condition omits the pair $(c,\nu)=(0,0)$, which is the separable case for two qubits and has $N_2(\rho)=0$.
