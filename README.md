# Does the greedy triangle starting at two contain every integer above one?

## Original statement

Form a triangle with rows $r=0,1,\ldots$ and columns $0\le k\le r$. Start with $T(0,0)=2$. Fill each successive row from left to right. At $(r,k)$ choose the least unused positive integer whose greatest common divisor with **each** of the following earlier entries exceeds $1$.

* If $k<r$, include $T(r-1,k)$.
* If $k>0$, include both $T(r-1,k-1)$ and $T(r,k-1)$.

Read the triangle in that order, numbering positions from $1$. The first ten entries are $2,4,6,8,10,12,14,16,18,3$.

For $n\ge 2$, write $I(n)$ for the first position occupied by $n$, and set $I(n)=-1$ if $n$ never occurs.

Does every integer $n\ge 2$ eventually appear? Equivalently, is $I(n)$ positive for every such integer? For example, $I(2)=1$ and $I(3)=10$.

## Source or original work

N. J. A. Sloane recorded the conjecture for Scott R. Shannon’s triangle on June 19. On June 20 Michael S. Branicky stated it in the inverse entry as the absence of missing positions. On June 21 Sloane reworded it as coverage of every integer from two onward. Sudharsan Rajendiran gave two formal statements. The reductions by nixhound and stjordanis require further hypotheses.

## Definitions and assumptions

The common factor may differ for different neighbors. The initial entry is $2$. No upper bound on the row or the integer is assumed.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

First positions in the greedy common factor triangle starting at two

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A397/A397297.seq

Paper 6b2bb6aeca2843b0b39969ec / 7 / root

SHA-256: b9add8d58a5670ba4e6e61e11311e3d130e9e16510c11465a04e4b0426ccf788

Michael S. Branicky, OEIS A397297, revision seven, lines five and six, conjecture in the comment, restating the comment on line twelve of A397219.

%N A397297 Index of n in A397219, or -1 if n never appears.
%C A397297 It is conjectured that every number >= 2 appears in A397219.
