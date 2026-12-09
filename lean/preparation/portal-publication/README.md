# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Svinin’s discrete polynomial convolution conjecture (Conjecture 1)

## Original statement

    Use the discrete polynomials for $(h,n)=(1,1)$. For degree $d\ge 0$, the strict-tuple polynomial is
    
    $$T_s^d(i)=\sum_{0\le\lambda_1<\cdots<\lambda_d\le s-1}\prod_{a=1}^{d}u(i+\lambda_a+a-1)$$
    
    The weak-tuple polynomial is
    
    $$S_s^d(i)=\sum_{0\le\lambda_1\le\cdots\le\lambda_d\le s-1}\prod_{a=1}^{d}u(i+\lambda_a+d-a)$$
    
    The degree-zero polynomials are $T_s^0(i)=S_s^0(i)=1$. For $d>0$ and $s\le 0$ both polynomials are zero by the empty-sum convention. Define the alternating convolution by
    
    $$\langle F,G\rangle_s^r(i)=\sum_{j=0}^{r}(-1)^jF_{s+j}^{r-j}(i)G_{s-r+j}^{j}(i+r-j)$$
    
    Prove the following identity with the stated quantifiers.
    
    $$\langle S,T\rangle_s^r(i)=\sum_{j=0}^{r-2}(-1)^ju(i+r-j-2)u(i+s+j)S_{s+j+2}^{r-j-2}(i)T_{s-r+j}^{j}(i+r-j)$$
    
    For $r=1$ the sum on the right is empty.

## Source or original work

    Andrei K. Svinin, On integrals for some class of ordinary difference equations admitting a Lax pair representation, arXiv:1505.06394v2 (17 September 2015). Journal of Physics A: Mathematical and Theoretical 49 (2016), 095201. arXiv:1505.06394v2, §3.4, p. 12, Conjecture 1, Eq. (48). The operation is defined in the same section.

## Definitions and assumptions

    Let $R$ be any commutative ring and $u\colon\mathbb{Z}\to R$ any function. The identity is to hold for every integer $r\ge 1$, every integer $s\ge r-1$ and every $i\in\mathbb{Z}$.
