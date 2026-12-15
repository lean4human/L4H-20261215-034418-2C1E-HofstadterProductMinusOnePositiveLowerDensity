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

## Source attribution

Authors: Douglas Hofstadter

Location: Paul Erdős, Problems and results on combinatorial number theory III, 1977, printed p. 71, PDF p. 29. The question begins “Another of his problems”.

Douglas Hofstadter posed the question and Paul Erdős recorded it in 1977. Samuel Korsky’s 2026 Theorem 1 proves the positive lower bound. The fixed lower-density Lean file credits ChatGPT 5.6 Pro and Samuel Korsky for the informal work and Codex and Boris Alexeev for the formalization. The later Palomar entry credits Dominik Opwis for the natural-density result. Formal Conjectures also credits Claude for the linked formal proof.

Previous manuscript commit: `2332b33f3cfe29093fc857b69e785eaf4c52e6d0`

## 中文题名

霍夫施塔特乘积减一数列的正下密度

## 中文题面

从整数 $2$ 和 $3$ 出发。每轮保留此前得到的所有数，并对其中每对互异的数 $a,b$ 加入 $ab-1$。记 $A$ 为各轮中得到的所有数构成的集合。$A$ 的下渐近密度是否为正？等价地，是否存在实常数 $c>0$，使所有充分大的正整数 $N$ 均满足下式？
$$
\lvert A\cap\{1,\ldots,N\}\rvert\ge cN
$$

## 中文假设

初始集合恰为 $\{2,3\}$，每次使用的两个数满足 $a\ne b$。生成值都是正整数。在区间 $\{1,\ldots,N\}$ 内，同一个值只计一次。

## 中文来源说明

道格拉斯·霍夫施塔特提出，保罗·埃尔德什记载于《组合数论的问题与结果 III》，收录于 Springer 1977 年出版的 Number Theory Day，Lecture Notes in Mathematics 第 626 卷，第 43 至 72 页，原题见印刷第 71 页。对应埃尔德什问题第 424 题和 OEIS A005244。
