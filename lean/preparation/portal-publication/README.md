# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Girard–Gour conjecture on two-qubit binegativity under LOCC

## Original statement

    Let $\sigma$ be any two-qubit density operator on $\mathbb C^2\otimes\mathbb C^2$. Write $\Gamma$ for partial transpose on Bob's qubit and $X_-$ for the positive semidefinite negative part of a Hermitian $X$, so $X=X_+-X_-$ with $X_+X_-=0$. Define the binegativity by
    
    $$
    N_2(\sigma)=\operatorname{Tr}\bigl[(\sigma^\Gamma)_-\bigr]+2\operatorname{Tr}\bigl[\bigl(((\sigma^\Gamma)_-)^\Gamma\bigr)_-\bigr].
    $$
    
    Girard and Gour conjecture on page 1 that for every such $\sigma$ and every deterministic channel $\mathcal E$ implemented by local operations and classical communication (LOCC) with one output qubit for each party,
    $$
    N_2(\mathcal E(\sigma))\le N_2(\sigma).
    $$
    
    The Lean proposition asserts this inequality for all two-qubit density operators and all finite one-way channels from Alice to Bob of the form below. Every channel so specified is a deterministic LOCC channel with two-qubit output. Hence the general LOCC conjecture implies the Lean proposition, and a counterexample to the Lean proposition refutes the original LOCC conjecture.

## Source or original work

    Mark W. Girard and Gilad Gour, The binegativity of two qubits, arXiv:1701.02724v3. Page 1, equation (1) and the conjectured inequality immediately after it, LOCC clause. The conclusion on p. 4 discusses the evidence and the entanglement-measure question.

## Definitions and assumptions

    Both the input and the output consist of Alice's and Bob's qubits. The input satisfies $\sigma\succeq 0,\quad\operatorname{Tr}\sigma=1$. In the finite one-way Lean model, Alice applies an instrument with finitely many Kraus operators $A_i$ and $\sum_i A_i^\dagger A_i=I_2$. On receiving outcome $i$, Bob applies a channel with finitely many Kraus operators $B_{ij}$ and $\sum_j B_{ij}^\dagger B_{ij}=I_2$. Discarding the outcome record gives the output of the trace-preserving channel
    $$
    \mathcal E(X)=\sum_{i,j}(A_i\otimes B_{ij})X(A_i\otimes B_{ij})^\dagger.
    $$
    The traces of the negative parts are real. Lean uses their real parts and indexes the matrices by $\operatorname{Fin}(2)\times\operatorname{Fin}(2)$.
