# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do symmetric Toeplitz permanents distinguish all first rows except at orders two and four?

## Original statement

    For each integer $n\ge 0$, let $p=(p_0,\ldots,p_{n-1})$ run over the permutations of $1,\ldots,n$. Define the symmetric Toeplitz matrix $T(p)$ by $T(p)_{ij}=p_{|i-j|}$ for $0\le i,j<n$. At order zero use the empty permutation and the empty matrix. Write $\operatorname{per} T=\sum_{\sigma\in S_n}\prod_{i=0}^{n-1}T_{i,\sigma(i)}$, with empty permanent $1$. Let $a(n)$ count the distinct values of $\operatorname{per} T(p)$.
    
    Is it true that for every integer $n\ge0$,
    $$a(n)+\mathbf{1}_{n=2}+\mathbf{1}_{n=4}=n!,$$
    where an indicator is one when its subscript condition holds and zero otherwise? Equivalently, is the following identity of formal power series over $\mathbb{Q}$ valid?
    $$\sum_{n\ge0}a(n)\frac{x^n}{n!}=\frac{1}{1-x}-\frac{x^2}{2}-\frac{x^4}{24}.$$

## Source or original work

    Stefano Spezia proposed the generating function and supplied the original enumeration. Chai Wah Wu added a second algorithm. Sudharsan Rajendiran formalized the definitions in Open Math Agents. Contributor dvelkow verified the small orders and reduced the question to injectivity from order five onward.

## Definitions and assumptions

    Use each integer from one through the order exactly once in the first row. Entries at equal distances from the main diagonal agree. Include the empty matrix.
