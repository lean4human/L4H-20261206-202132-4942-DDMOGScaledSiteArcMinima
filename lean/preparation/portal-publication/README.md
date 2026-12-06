# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eventual arc minima for site counts divisible by three

## Original statement

    Every unshifted weighted attachment occupying $s$ sites has at least $3s$ internal ornament arcs. For each integer $r\ge 1$ put $A=15r-14$ and $B=16r-15$. If $3B\le n<4A$ and $16B\le n+k$, an edgeless base of order $n$ admits a $3r$-site ornament of order $k$ with exactly $9r$ internal arcs. In the zero-site boundary case, the edgeless ornament attains zero arcs for every pair of base and ornament orders.

## Source or original work

    Roza Aceska, McKailyn Lort, Allison Ripperger and Zach Wilcher (2026), Questions of minimality for DDMOGs and cycle ornaments, Question 1.11, arXiv:2611.10196v1. The precise restricted result and its upstream Lean proof are recorded in trureturing.

## Definitions and assumptions

    The finite oriented graphs use the unshifted weighted join. The base labels are $1,\ldots,n$ and the ornament labels are $n+1,\ldots,n+k$. A nonzero ornament weight determines a cross arc at the base label equal to its magnitude. The joined graph must have a DDM labeling. The zero-site boundary case lies outside the positive-site question in the paper.
