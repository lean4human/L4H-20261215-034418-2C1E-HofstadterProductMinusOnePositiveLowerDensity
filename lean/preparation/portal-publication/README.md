# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Positive Lower Density of Hofstadter’s Product Minus One Sequence

## Original statement

    Begin with the integers $2$ and $3$. At each round, keep all previously obtained values and adjoin $ab-1$ for every pair of distinct values $a,b$ already obtained. Let $A$ be the set of all values obtained in any round. Does $A$ have positive lower asymptotic density? Equivalently, is there a real constant $c>0$ such that
    $$
    \lvert A\cap\{1,\ldots,N\}\rvert\ge cN
    $$
    for every sufficiently large positive integer $N$?

## Source or original work

    Douglas Hofstadter, as reported by Paul Erdős in Problems and results on combinatorial number theory III, Number Theory Day, Lecture Notes in Mathematics 626, Springer, 1977, pp. 43–72, printed p. 71. Erdős Problem 424 and OEIS A005244.

## Definitions and assumptions

    The construction starts with exactly $\{2,3\}$ and uses only pairs with $a\ne b$. All generated values are positive integers. Count each value once in the initial segment $\{1,\ldots,N\}$.
