# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Companion formula $T(n,n+1)=n!$

## Original statement

    With $T(n,k)$ as in the edge-collision ratio target (the number of length-$k$ walks $(x_0,\dots,x_k)$ from the fixed vertex $v$ in the complete looped digraph on $n$ labeled vertices whose first $k-1$ edges are distinct, whose last edge repeats an earlier edge, and which visit every vertex): for every $n\ge1$ and every vertex $v$, $T(n,n+1)=n!$.

## Source or original work

    Mathesis: oeis-a396659-edge-collision-ratio, version 4.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23885974-proof-of-arkadeep-dutta-s-edge-collision-ratio-conjecture-oeis-a396659/blob/4ec427dc48ef2b4775b4b27afd22286e0341dc49/versions/v4/manuscript/note.tex
    Statement location: quote_1: bytes 2653..2774 sha256 3b06b4197f099232e58f9b85ee4ba01a52acbac568edc75b5233fa288ad9344f
    Mathesis target: mathesis-papers/10.5281-zenodo.23885974-proof-of-arkadeep-dutta-s-edge-collision-ratio-conjecture-oeis-a396659/direct-08f777e56653f3b7744fc8d2
    Source SHA-256: f98c351ccc52e0d9c83f326882e871cfd2b560b8e1bf443d0967060cdbc0f418
    Target SHA-256: 1fe87f392b4bdc5808b367ad47c82c0c45f1666c2dbfaa0e169a754cdee122ed
    Public package SHA-256: f3633b04e488e09829b8406d1b552dc18a41005b2c038f065079c3bcc84757d3

## Definitions and assumptions

    definitions: $T(n,k)$ as in c1: number of length-$k$ walks $(x_0,\dots,x_k)$ from the fixed vertex $v$ in the complete looped digraph on $n$ labeled vertices whose first $k-1$ edges are distinct, whose last edge repeats an earlier edge, and which visit every vertex.
    
    domains: $n\in\mathbb N$, $v\in V=\{0,\dots,n-1\}$.
    
    quantifiers: For all $n\ge1$, for all $v\in V$.
    
    assumptions: $n\ge1$.
    
    boundaries: $n=1$ included: only the loop, walk $(v,v,v)$, $T(1,2)=1=1!$. $n=0$ excluded (no vertex).
    
    nonvacuity: Any $n\ge1$ with a vertex $v$; e.g. $n=1$ gives $T(1,2)=1$ as the source notes ($E_1(v)=T(1,2)=1$).
    
    prerequisites: Elementary: the prefix $(x_0,\dots,x_n)$ covers all vertices with one repeated occurrence $x_n$, giving a permutation starting at $v$ and a free choice of $x_n$.
