# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Factorization length growth in singular arithmetical congruence monoids (Chapman et al., Question 3.8)

## Original statement

    An atom of $M_{a,b}$ is an element other than $1$ that cannot be written as a product of two elements of $M_{a,b}$ greater than $1$. For each positive integer $n$, consider all factorizations of $x^n$ into a finite multiset of atoms. In a factorization $x^n=u_1^{z_1}\cdots u_k^{z_k}$, the atoms $u_i$ are distinct and the multiplicities $z_i$ are positive. Write $\ell^M_0(x^n)$ for the maximum of $k$, $\ell^m_1(x^n)$ for the minimum of $\sum_{i=1}^k z_i$, and $\ell^m_\infty(x^n)$ for the minimum of $\max_i z_i$. Each extremum is taken separately over all factorizations.
    
    Determine the growth of these three functions as $n\to\infty$. Let $\omega(t)$ count the distinct prime divisors of $t$, and put $r=\omega(x)$ and $q=\omega(d)$. Show that
    $$\ell^M_0(x^n)=\Theta\!\left(n^{(r-1)/r}\right).$$
    Both $\ell^m_1(x^n)$ and $\ell^m_\infty(x^n)$ are $\Theta(n)$ if $q=1$ and $\Theta(1)$ if $q\ge 2$. The bounds apply for all sufficiently large positive integers $n$ for each fixed $a,b,x$.

## Source or original work

    Spencer Chapman, Eli B. Dugan, Shadi Gaskari, Emi Lycan, Sarah Mendoza De La Cruz, Christopher O’Neill, and Vadim Ponomarenko. Some asymptotic results on p-lengths of factorizations for numerical semigroups and arithmetical congruence monoids. arXiv:2411.17010v1 (2024). DOI 10.48550/arXiv.2411.17010. §3, Question 3.8, printed p. 11 (PDF p. 11).

## Definitions and assumptions

    Let $a,b\ge 1$ be integers with $a^2\equiv a\pmod b$, and suppose $d=\gcd(a,b)>1$. The singular arithmetical congruence monoid is $M_{a,b}=\{1\}\cup\{y\in\mathbb Z_{\ge 1}:y\equiv a\pmod b\}$ under multiplication. Fix $x\in M_{a,b}$ with $x>1$.
