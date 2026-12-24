# Do symmetric Toeplitz permanents distinguish all first rows except at orders two and four?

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Stefano Spezia’s distinct permanent counts for symmetric Toeplitz matrices

https://raw.githubusercontent.com/oeis/oeisdata/1e1949b90910bdfb004d00629912506087e5a27a/seq/A369/A369831.seq

Paper 6b2d284e5291bc5a93a970c5 / 7 / root

SHA-256: 733052244b717d23a725ee82c8d172c49ca50e9dd996070b8438510e15a7d077

Stefano Spezia, OEIS A369831, revision twelve, line six, conjectured exponential generating function, with definition on line three and programs on lines seven through eleven.

%N A369831 a(n) is the number of distinct values of the permanent of an n X n symmetric Toeplitz matrix using the integers 1 to n.
%H A369831 Wikipedia, <a href="https://en.wikipedia.org/wiki/Toeplitz_matrix">Toeplitz Matrix</a>.
%F A369831 a(n) <= A000142(n).
%F A369831 Conjectured e.g.f.: 1/(1 - x) - x^2/2 - x^4/24.
%t A369831 a[n_] := CountDistinct[Table[Permanent[ToeplitzMatrix[Part[Permutations[Range[n]],i]]], {i, n!}]]; Join[{1}, Array[a,9]]
%o A369831 (Python)
%o A369831 from itertools import permutations
%o A369831 from sympy import Matrix
%o A369831 def A369831(n): return len({Matrix([p[i:0:-1]+p[:n-i] for i in range(n)]).per() for p in permutations(range(1,n+1))}) # _Chai Wah Wu_, Feb 12 2024
