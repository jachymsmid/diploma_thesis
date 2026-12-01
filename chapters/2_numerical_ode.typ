#import "../config.typ":*
// align block equations
#show math.equation.where(block: true): pad.with(left: 1cm)
#show math.equation.where(block: true): set align(left)

// do not line break inline math
#show math.equation.where(block: false): box

// definitions, theorems, ...
#show: setup-frames

= Numerical methods for ODEs (initial value problems)

== General one-step method

The methods we are focusing on are discrete one step methods. Meaning we are solving the equations on a finite set of points $x_n, n = 0,1,...,N$ inside the interval $chevron.l a,b chevron.r$ spaced with the integration step $h_n > 0$, that need not be constant.
The discretization then looks like
$
x_n = x_(n-1) + h_n , quad  n = 0,1,...,N " such that " x_0 = a " and " x_N = b.
$
For simplicity we will usually use constant integration step $forall i (h_i = h)$, then the discretization gets simplified to
$
x_n = a + n h, quad n = 0,1,...,N " such that " x_0 = a " and " x_N = b.
$

Denote by $Y_n$ the approximate solution at point $x_n$. We compute every consequent $Y_(n+1)$ using the reccurent formula
#numbered_eq($
Y_(n+1) = Y_n + h Phi(x_n, Y_n, h).
$)<general_method>

#definition[Global error][
Let $y$ be the exact solution and $Y_n$ be the approximate numerical solution in the node $x_n$. The global error is defined as
$
e_n = Y_n - y(x_n).
$]

The global error might be interpreted as the max norm of the global error vector, or as its final value.

#definition[Convergence][
Suppose that $y$ is the exact solution. We say that a general one step method with the step $h$ and ... $Phi$ is convergent if
$
forall x in chevron.l a,b chevron.r thick : thick lim_(h arrow.r 0^+) Y_n = y(x), quad x_n = x
$
]

#definition[Convergence][
Denote by $e(h)$ the maximal approximation error of a method with step $h$
$
e(h) = max_(n) abs(e_n)
$
We say that the method is convergent if
$
lim_(h arrow.r 0^+)e(h) = 0.
$
]

#lemma[][
Let $A,B gt.eq 0, N gt.eq 1$ and suppose the following
$
abs(xi_(n+1)) lt.eq A abs(xi_n) + B, quad n = 0, 1, dots, N-1
$
Then $abs(xi_n)$ can be bound with
$
abs(xi_n) lt.eq A^n abs(xi_0) + cases((A^n-1)/(A-1)B quad &: quad A eq.not 1,B n &: quad A = 1)
$
]<lemma1>

#proof[][

Start with
$
abs(xi_(1)) lt.eq A abs(xi_0) + B\
abs(xi_(2)) lt.eq A abs(xi_1) + B lt.eq A (A abs(xi_0) + B) + B\
abs(xi_(3)) lt.eq A abs(xi_2) + B lt.eq A (A (A abs(xi_0) + B) + B) + B = A^3 abs(x_0) + A^2 B + A B + B.
$
Generalize for $n$
$
abs(xi_n) lt.eq A^n abs(xi_0) + B sum_(i = 0)^(n-1) A^i.
$
From the formula for a sum of a geometric series
$
abs(xi_n) lt.eq A^n abs(xi_0) + cases((A^n-1)/(A-1)B quad &: quad A eq.not 1,B n &: quad A = 1)
$
]

#definition[Local truncation error][
The local truncation error $tau(y,h)$ is an error we would make if we plugged into the #ref(<general_method>, supplement: "formula") exact values and computed one step. We write
$
tau(x_(i+1),h) = tau_(i+1)(h) := (y(x_(i+1)) - y(x_i))/h - Phi (x_i, y(x_i), h).
$
]

#definition[][
Let $y$ be the exact solution to the IVP on the interval $J$ and let $x,x+h in J.$ The exact relative ... is defnied as
$
Delta(x,y(x),h) = (y(x+h)+y(x))/h
$
]

#definition[Order of accuracy][
We say that a method has an order of accuracy $p$ if there exists $K,h_0 > 0$ such that
$
abs(tau (x,h)) = abs(Delta(x,y,h) - Phi(x,y,h)) lt.eq K h^(p), quad forall x in chevron.l a,b chevron.r, forall h in chevron.l 0, h_0 chevron.r
$
is called the order of the method.
]

#theorem[][Let us have a general one-step method of order $p > 0$, thus for the local approximation error we can write 
$
abs(tau_(n+1)) lt.eq K h^(p).
$
And assume $Phi$ to be
+  defined and continuous on
  $
  cal(D) = \{(x,y,h): x in chevron.l a, b chevron.r, y in (-infinity, infinity), h in chevron.l 0, h_0 chevron.r\}
  $
+ L-Lipschitz in $cal(D)$ in the second argument
  $
  abs(Phi(x,y,h) - Phi(x,y^*,h)) lt.eq L abs(y-y^*).
  $
Then for the total approximation error it can be said that
$
abs(e_n) lt.eq (h^p K)/L (e^(L(x_n -a))-1)
$
for all $h$ small enough.
]

#proof[][
We know that
$
e_0 = y_0 - y(x_0) = 0.
$
We also have the equations
$
y_(n+1) = y_(n) + h Phi(x_n, y_n, h)\
y(x_(n+1)) = y(x_n) + h Phi(x_n, y(x_n), h) + h delta_n,
$
where
$
delta_n = Delta(x_n, y(x_n),h) - Phi(x_n, y(x_n),h),\
Delta(x, y(x),h) = (y(x+h)-y(x))/h
$
Subtracting the second equation from the first
$
y_(n+1) -y(x_(n+1)) = y_(n) - y(x_n)+ h Phi(x_n, y_n, h) - h Phi(x_n, y(x_n), h)-\
quad - h Delta(x_n, y(x_n),h) - h Phi(x_n, y(x_n),h)\
e_(n+1) lt.eq e_n + h L abs(y_n - y(x_n)) - K h^(p+1) = e_n (1+h L) + K h^(p+1) 
$
Using the @lemma1 we obtain
$
e_n &lt.eq (1+h L)^n e_0 + K h^(p+1) ((1+h L)^n -1)/(h L) = K h^(p+1) ((1+h L)^n -1)/(h L)lt.eq\
    &lt.eq K h^(p+1) ((1+h L)^n -1)/(h L) lt.eq K h^p (e^(L h n)-1)/L = K h^p (e^(L(x_n - a))-1)/L
$
Yielding the final bound
$
e_n lt.eq K h^p (e^(L(x_n - a))-1)/L
$
]


#definition[Stability][]

#definition[Consistence][
We say, that a one-step method for the @first_order_ode  is consitent (the discretization reflects the original equation) if
$
Phi(x,y,0) = f(x,y), quad x in chevron.l a,b chevron.r, thick y in RR^n,
$
or equally if the local truncation error approaches zero with the integration step tending to zero
$
tau_i arrow.r 0 " as " h arrow.r 0 quad forall i.
$
]

#theorem[Lax convergence theorem][]

#proof[][]

== Runge-Kutta

For Runge-Kutta methods the function $Phi$ looks like
$
Phi(x,y,h) = sum_(i=1)^s w_i k_i (x,y,h),
$
where
$
k_i (x,y,h) = f(x+alpha_i h, y + h sum_(j=1)^(s)beta_(i j)k_j (x,y,h)).
$
The constants $s, w_i, alpha_i, beta_(i j)$ are choosen such that the method is of target order $p.$
A Runge-Kutta method can be represented using the Butcher tableau. The table contains all the parameters formated like so

#figure(
  table(
    columns: 6,
    stroke: none,
    table.hline(y: 5, start: 0, end: 6, stroke: black),
    table.vline(x: 1, start: 0, end: 6, stroke: black),
    [$alpha_1$],   [$beta_(1,1)$], [$beta_(1,2)$], [$dots$],      [$beta_(1,s-1)$], [$beta_(1,s)$],
    [$alpha_2$],   [$beta_(2,1)$], [$beta_(2,2)$], [$dots$],      [$beta_(2,s-1)$], [$beta_(2,s)$],
    [$alpha_3$],   [$beta_(3,1)$], [$beta_(3,2)$], [$dots$],      [$beta_(3,s-1)$], [$beta_(3,s)$],
    [$dots.v$],    [$dots.v$],     [$dots.v$],     [$dots.down$], [$dots.v$],       [$dots.v$],
    [$alpha_(s)$], [$beta_(s,1)$], [$beta_(s,2)$], [$dots$],      [$beta_(s,s-1)$], [$beta_(s,s)$],
    [],            [$omega_1$],    [$omega_2$],    [$dots$],      [$omega_(s-1)$],  [$omega_s$],
  ),
  caption: [Butcher tableau for a general R-K method with $s$ stages]
)


=== Explicit Runge-Kutta

For explicit Runge-Kutta methods the matrix $beta_(i j)$ is strictly lower trianugular, and the stages
$
k_1 (x,y,h) &= f(x,y),\
&dots.v\
k_i (x,y,h) &= f(x+alpha_i h, y + h sum_(j=1)^(i-1)beta_(i j)k_j (x,y,h)),\
&dots.v\
k_s (x,y,h) &= f(x+alpha_s h, y + h sum_(j=1)^(s-1)beta_(s j)k_j (x,y,h)).\
$

The Butcher tableau then looks like
#figure(
  table(
    columns: 6,
    stroke: none,
    table.hline(y: 5, start: 0, end: 6, stroke: black),
    table.vline(x: 1, start: 0, end: 6, stroke: black),
    [], [], [], [], [], [],
    [$alpha_2$],   [$beta_(2,1)$], [], [],            [], [],
    [$alpha_3$],   [$beta_(3,1)$], [$beta_(3,2)$], [],           [], [],
    [$dots.v$],    [$dots.v$],     [$dots.v$],     [$dots.down$], [], [],
    [$alpha_(s)$], [$beta_(s,1)$], [$beta_(s,2)$], [$dots$],      [$beta_(s,s-1)$], [],
    [],            [$omega_1$],    [$omega_2$],    [$dots$],      [$omega_(s-1)$], [$omega_s$],
  ),
  caption: [Butcher tableau for an explicit R-K method with $s$ stages]
)

==== Deriving explicit Runge-Kutta method

To choose the coefficients $omega_i, alpha_i, beta_(i j)$ we compare the Taylor series of the solution and the mehod and match the coefficients of corresponding powers of $h.$
This way we obtain equations known as order conditions.

#example[Deriving second order explicit method][

Second order method has global error $O(h^2)$, which corresponds to a local truncation error of $O(h^3).$

The Taylor series expansion of $y(x_i + h) = y(x_(i+1))$ to $O(h^3)$
$
y(x_i + h) = y(x_i) + h y^'(x_i) + h^2/2 y^('')(x_i) + O(h^3)
$
Let $f = f(y(x_i), x_i)$, then because $y^' = f$
$
y(x_i + h) = y(x_i) + h f + h^2/2 y^('')(x_i) + O(h^3)
$
Also we know that $f^('') = f_y f + f_x$, then
#numbered_eq($
y(x_i + h) = y(x_i) + h f + h^2/2 (f_y f + f_x)  + O(h^3)
$)<taylor_ex>

Now we want to know the Taylor series exapnsion of the second order method
$
Y(x_(i+1)) = Y(x_i) + h (omega_1 k_1 + omega_2 k_2),\
k_1 = f(Y_i, x_i),\
k_2 = f(Y_i+h beta_(2,1) k_1, x_i + alpha_2 h).
$
Substituting $k_1$ and $k_2$ into $Y_(i+1)$ gives
$
Y(x_(i+1)) = Y(x_i) + h (omega_1 f(Y_i, x_i) + omega_2 f(Y_i+h beta_(2,1) f(Y_i, x_i), x_i + alpha_2 h)),\
$
We need to approximate $f(Y_i+h beta_(2,1) f(Y_i, x_i), x_i + alpha_2 h).$ Using the bivariate Taylor series
$
f(Y_i+h beta_(2,1) f(Y_i, x_i), x_i + alpha_2 h) = f + alpha_2 h f_x + h beta_(2,1) k_1 f_y + (alpha_2^2 h^2)/2 f_(x x) +\
+ alpha_2 beta_(2,1) k_1 h^2 f_(x y) + (h^2 beta_(2,1)^2 k_1^2) f_(y y) + O(h^2) =\
= f + alpha_2 h f_x + h beta_(2,1) f f_y + (alpha_2^2 h^2)/2 f_(x x) + alpha_2 beta_(2,1) f h^2 f_(x y) + (h^2 beta_(2,1)^2 f^2) f_(y y) + O(h^2)
$
Since the expansion will be multiplied by $h$, we only require terms up to $O(h)$ in the expansion of $f$, therefore absorbing them into the remainder
$
f(Y_i+h beta_(2,1) f(Y_i, x_i), x_i + alpha_2 h) = f + alpha_2 h f_x + h beta_(2,1) f f_y + O(h^2)
$
Substituting back to the series
$
Y(x_(i+1)) = Y(x_i) + h (omega_1 f(Y_i, x_i) + omega_2 (f + alpha_2 h f_x + h beta_(2,1) f f_y + O(h^2))) =\
= Y(x_i) + h (omega_1 f + omega_2) f + h^2 omega_2 alpha_2 f_x + h^2 omega_2 beta_(2,1) f_y f + O(h^3)
$
Yielding the final Taylor series of the second order method
#numbered_eq(
$
Y_(x_(i+1)) = Y(x_i) + h (omega_1 + omega_2) f + h^2 omega_2 alpha_2 f_x + h^2 omega_2 beta_(2,1) f_y f + O(h^3)
$
)<taylor_num>

For the method to be of second order we need the @taylor_num and @taylor_ex to be equal. Since $f$ and its partial derivatives are independent, we must match the coefficients in the two equations.

+ Coefficients of $f$
  $
  h f = h (omega_1 + omega_2) f quad imply quad omega_1 + omega_2 = 1
  $

+ Coefficients of $f_x$
  $
  h^2 omega_2 alpha_2 f_x = h^2/2 f_x quad imply quad alpha_2 omega_2 = 1/2
  $

+ Coefficients of $f_y f$
  $
  h^2 omega_2 beta_(2,1) f_y f = h^2/2 f_y f quad imply quad omega_2 beta_(2,1) = 1/2
  $

This gives the following set of order conditions
$
omega_1 + omega_2 = 1,\
alpha_2 omega_2 = 1/2,\
beta_(2,1) = alpha_2.
$
Because this system is under determined, when creating a method we set one constant and compute the others from the order conditions.
]

This approach of comparing series expansions gets increasingly difficult with increasing order and number of stages of the method. The following approach is used insted.

#heading(level: 5, outlined: false, [Deriving explicit R-K methods using rooted trees])


==== Examples of commonly used methods

#heading(level: 5, outlined: false, [Heun's method])

When deriving a second order two stage explicit method we arrived at the order conditions. For Heun's method set $alpha_2 = 1$, then the parameters are
$
alpha_2 = 1, quad beta_(2,1) = 1, quad omega_1 = 1/2, quad omega_2 = 1/2
$
This gives
$
Y_(i+1) = Y_i + h (1/2 k_1 + 1/2 k_2),\
k_1 = f(Y_i, x_i),\
k_2 = f(Y_i + h k_1, x_i + h).
$
Alternatively represented in the Butcher tableau
#figure(
  table(
    columns: 3,
    stroke: none,
    table.hline(y: 2, start: 0, end: 3, stroke: black),
    table.vline(x: 1, start: 0, end: 4, stroke: black),
    [0], [0], [0],  
    [1], [1], [0], 
    [],  [1/2], [1/2],    
  ),
  caption: [Butcher tableau for Heun's method]
)

#heading(level: 5, outlined: false, [RK4 method])

=== Embedded Runge-Kutta

=== Implicit Runge-Kutta

== Symplectic and energy conservative methods

== Special Second order methods

=== Newmark methods
