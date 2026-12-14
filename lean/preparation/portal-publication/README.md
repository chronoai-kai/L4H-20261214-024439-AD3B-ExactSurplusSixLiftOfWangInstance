# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact Surplus-Six Lift of Wang’s PMMS Instance

## Original statement

    Let $W$ be Wang’s positive integer additive weight matrix in the row and column order recorded in Appendix C.6 of Wu, Hou and Dong.
    
    $$
    W=\begin{pmatrix}
    4703&39948&16687&48865&89337&171359&177245&187496&264359\\
    58827&9195&99687&40617&49755&144753&199135&194389&203642\\
    63340&9132&99455&58774&67906&122166&190130&171985&217114
    \end{pmatrix}.
    $$
    
    An allocation $A=(A_i)$ is a complete labelled partition of the goods, with empty bundles allowed. For weight matrix $w$ write $v_i(T)=\sum_{g\in T}w_{ig}$. For a pool $S$, the two-way maximin share is
    $$
    \mu_i^2(S)=\max_{T\subseteq S}\min\bigl\{v_i(T),v_i(S\setminus T)\bigr\}.
    $$
    The PMMS score of $A$ is the minimum over ordered pairs $i\ne j$ of $\min\{1, v_i(A_i)/\mu_i^2(A_i\cup A_j)\}$, where a zero benchmark contributes $1$. Write $\rho(w)$ for the maximum of this score over complete allocations.
    
    The base satisfies $\rho(W)=87151/88293$. For every integer $n>3$, does there exist a positive integer additive weight matrix $w$ on $n$ agents and $m=n+6$ goods that restricts to $W$ on the first three agents and first nine goods and has $\rho(w)=87151/88293$?

## Source or original work

    Haoyu Wu, Zhe Hou and Jin Song Dong, Sharp Nonexistence Threshold and Constant-Surplus Lifting for Pairwise Maximin Share, arXiv:2612.14349v1 (2026). Section 5.1, closing sentence, PDF page 7. Table 2, page 12. Appendix C.6, page 15.

## Definitions and assumptions

    The base rows rank the nine goods strictly and give three distinct orders. Table 2 and Appendix C.6 report a unique labelled maximizer. In source row order, the three sufficient cut thresholds in Lemma 3 are $938661/943364$, $900433/909628$ and $217189/219472$. Each exceeds $q=87151/88293$. Theorem 6, using the third row, certifies the weaker interval $q\le \rho(w)\le 217189/219472$ at this surplus. Corollary 2 obtains the separate exact optima $78/79$, $5340614/5410783$ and $73418961428898171/74384579640240188$ from other bases. Strict rankings and full row rank of the larger profile are conditions of a separate question in Section 6.
