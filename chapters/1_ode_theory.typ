#import "../config.typ":*
// align block equations
#show math.equation.where(block: true): pad.with(left: 1cm)
#show math.equation.where(block: true): set align(left)

// do not line break inline math
#show math.equation.where(block: false): box

// definitions, theorems, ...
#show: setup-frames

= Theory for Ordinary differential equations 

Befor anything we have to state what problems we are going to be trying to solve. We will focus on solving ordinary differential equations with initial condition. As an initial value problem for a system of first order ODEs
#numbered_eq($
y_1^' = f_1 (x, y_1, ..., y_m),\
y_2^' = f_2 (x, y_1, ..., y_m),\
dots.v\
y_m^' = f_m (x, y_1, ..., y_m), quad x in chevron.l a, b chevron.r,
$)
we will understand finding the $m$ functions $y_1, y_2, ..., y_m$ of the variable $x$, defined, continuous and continuously differentiable on the interval $chevron.l a, b chevron.r$, that solve the equations and for which it holds that
#numbered_eq(
$
y_1(xi) = eta_1, med y_2(xi) = eta_2, med ..., med y_m(xi) = eta_m,
$)<initial_condition>
where $(eta_1, eta_2, ..., eta_m)$ is an $m$-dimensional vector of values and $xi$ is a defined point in $chevron.l a, b chevron.r$, usually the left boundary point. The additional condition #ref(<initial_condition>) is often named the initial condition.


#lemma[][Every ordinary differential equation of order $m$ can be restated as a system of equations of order 1.]

#proof[][
Suppose the ODE
$
y^(\(m\)) = f(x, y, y^', y^'', ..., y^(\(m-1\))).
$
Define new variables
$
y_1 := y,\
y_2 := y_1^' quad (eq.triple y^''),\
dots.v\
y_m := y_(m-1)^' quad (eq.triple y^(\(m-1\))).
$
Now we have got the system
$
y_1^' = y_2,\
y_2^' = y_3,\
dots.v\
y_m^' = f(x, y_1, y_2, ..., y_m) 
$
that is equal to the original equation.
]

Because of this lemma we are stating the initial value problem without any loss of generality.

For simplicity we will usually use only one equation
#numbered_eq(
$
y^' = f(x, y), quad y(a) = eta,
$)<first_order_ode>
but the generalization to a system is usally simple.

== Solution existence and uniqueness

To prove existence and uniqueness of a solution for the initial value problem we have to first define some terms and state some theorems/lemmas.

#theorem[][
The metric space of continuous functions equipped with the usual metric $(cal(C)(chevron.l a,b chevron.r), varrho)$ is Cauchy complete.
]

#proof[][...]

#definition[Contracting map][
Suppose $(X, varrho)$ to be a metric space. A map $T: X mapsto X$ is called contracting if there 
exists $c < 1$ such that $varrho(T(x), T(y)) lt.eq c varrho(x,y)$ for all $x, y in X.$
]

#definition[fixed point][
Suppose $T: X mapsto X.$ A fixed point is a point $x in X$ such that $T(x) = x.$
]

#lemma[][If $T: X mapsto X$ is a contracting map, then $T$ can have at most one fixed point.] 

#proof[][

Proof by contradiction

Suppose $y_1, y_2 in X, med y_1 eq.not y_2$ and
$
T(y_1) = y_1, quad T(y_2) = y_2.
$
Then from definition
$
varrho(T(y_1), T(y_2)) lt.eq c varrho(y_1, y_2)
$
but because $y_1$ and $y_2$ are fixed points 
$
varrho(y_1, y_2) lt.eq c varrho(y_1, y_2)
$
using the information that $c < 0$ we can see that
$
varrho(y_1, y_2) = 0 imply y_1 eq y_2 quad arrow.zigzag
$
from the definition of a metric.
]

#definition[Cauchy sequence][
Given a metric space $(X, varrho)$, a sequence ${x_n}$ of elements of $X$ is Cauchy if
$
forall epsilon > 0 med exists N "such that" forall n,m > N quad varrho(x_n, x_m) < epsilon
$
]

#theorem[][
If $(X, varrho)$ is a Cauchy complete space and $T: X mapsto X$ is a contracting map, then $T$ has a unique fixed point.
]

#proof[][
Let $x_0 in X$ be a fixed point of $T.$ We claim that ${T^n (x)}$ converges to a fixed point $T^n (x) arrow.r x_infinity " for " n arrow.r infinity.$

+ First lets show that the sequence ${x_n}$ is Cauchy and thus convergent in $X.$

  To do that we have to show that we can make $varrho(T^n (x), T^m (x))$ as small as we want.
  Define $m := n + k.$
  $
  varrho(T^n (x), T^m (x)) = varrho(T^n (x), T^(n+k) (x)) = varrho(T(T^(n-1)(x)), T(T^(n-1+k) (x))) lt.eq\
  lt.eq c varrho(T^(n-1)(x), T^(n-1+k) (x)) lt.eq dots lt.eq c^n varrho(x, T^k (x))
  $
  Now we would like to limit $varrho(x, T^k (x))$ because $c^n$ already goes to zero with $n.$ Via triangual inequality
  $
  varrho(x, T^k (x)) lt.eq varrho(x, T (x)) + varrho(T (x), T^2 (x)) + dots + varrho(T^(k-1) (x), T^k (x)) lt.eq\
  lt.eq varrho(x, T(x)) + c varrho(x, T(x)) + dots + c^(k-1) varrho(x, T(x))=\
  = varrho(x, T(x)) ( 1 + c + c^2 + dots + c^(k-1))
  $
  but the ... in parentheses is just the sum of a geometric series thus
  $
  varrho(x, T^k (x)) lt.eq 1/(1-c) varrho(x, T(x)).
  $
  So we can finally write
  $
  varrho(T^n (x), T^m (x)) lt.eq c^n 1/(1-c) varrho (x, T(x)),
  $
  for any $x$ we pick $varrho(x , T(x))$ is just a constant, thus we have showed that the sequence $T^n (x)$ is Cauchy for all $x in X.$

+ Secondly, we need to show that the series converges to a fixed point.

  We already know that the sequence is convergent so denote the limit
  $
  lim_(n arrow.r infinity) T^n (x) = x_infinity.\
  T(T^n (x)) = T^(n+1) (x) arrow.r x_infinity
  $
  We can easily see that
  $
  varrho(T(x_infinity), T^(n+1) (x)) = varrho(T(x_infinity), T(T^n (x))) lt.eq c varrho(x_infinity, T^n (x))
  $
  And since $T^n (x) arrow.r x_infinity$ as $n arrow.r infinity$
  $
  varrho(x_infinity, T^n (x)) arrow.r 0 imply varrho(T(x_infinity), T^(n+1) (x)) arrow.r 0 " and thus " T^(n+1) (x) arrow.r T(x_infinity).
  $
  But also $T^(n+1) (x) arrow.r x_infinity$, thus
  $
  T^n (x_infinity) = x_infinity
  $
]

#theorem[Picard-Lindelöf][
Consider the initial value problem
$
y^' = f(y(x),x),\
y(x_0) = eta,
$
where $f: RR^n times I mapsto RR^n$, $I subset.eq RR$ is an open interval containing $x_0$, and $eta in RR^n$. And assume that $f$ is continuous and L-Lipschitz in the first argument.
Then there exists $delta > 0$ such that there is a unique solution to the initial value problem
on the interval $chevron.l -delta, delta chevron.r .$]

#proof[][
Rewrite the equation into its integral form
$
y(x)-y(x_0) = integral_(x_0)^x f(y(s), s) dif s,
$
plugging in the initial condition gives
$
y(x) = eta + integral_(x_0)^x f(y(s), s) dif s.
$
If a continuous function $y$ satisfies this integral equation, then the continuity of $f$ and the fundamental theorem of calculus imply
$
y^' = f(y(x), x).
$
Moreover evaluating $y$ at $x_0$ gives $y(x_0) = eta$, thus the IVP is equivalent to the integral equation.

+ Define the Picard operator

  Choose $delta > 0$ such that
  $
  chevron.l h-delta, h+delta chevron.r subset I " and " L delta < 1.
  $
  Denote the interval $chevron.l h-delta, h+delta chevron.r$ with $D.$ Consider the space
  $
  X = cal(C)(D; RR^n)
  $
  equipped with the supremum norm
  $
  norm(y)_infinity = max_(x in D) norm(y(x)).
  $
  The normed space $(X, norm(dot.op)_infinity)$ is a Banach space.

  Define operator $T: X mapsto X$ by
  $
  T y(x) = eta integral_(x_0)^x f(y(s), s) dif s.
  $

  + Proove the operator is well defined

    + $T y$ exists for all $x in D$

      Choose some $y in X$, from the definiotion of $X$ the function $y$ is continuous. The function $f(x, y(x))$ is also continuous, from assumptions.
      Now consider the integrand in the operator
      $
      g(s) := f(s, y(s)),
      $
      we want to show, that it is continuous.

      Define
      $
      phi = D mapsto I times RR^n
      $
      This function is continuous, because
      $
      &s mapsto s quad &"trivialy",\
      &s mapsto y(s) quad &y in X.
      $
      Now
      $
      g(s) = f circle.small phi = f(phi(s)), quad s in D.
      $
      A composition of continuous function is also continuous, thus $g$ is also continuous.

      Every continuous function on a compact interval is integrable, thus $T y$ exists on $D.$

    + $T y$ is continuous

      Recall that
      $
      T y = eta + integral_(x_0)^x f(s, y(s)) dif s.
      $
      Since $f(x, y(x))$ is continuous
      $
      (dif)/(dif x) integral_(x_0)^x f(s, y(s)) dif s = f(x, y(x)).
      $
      Therefore
      $
      (dif)/(dif x) T y = f(x, y(x)), quad x in D.
      $
      Since every differentiable function is continuous, the function $T y$ is continuous.



  + Proove the operator is contracting

    Let $y,z in X.$ For any $x in D$ we have 
    $
    norm(T y (x) - T z (x)) &= norm(integral_(x_0)^x [f(y(s),s) - f(z(s),s)] dif s)\
    &lt.eq abs(integral_(x_0)^x norm(f(y(s),s) - f(z(s),s))dif s)\
    &lt.eq L integral_(min(x_0, x))^(max(x_0, x)) norm(f(y(s),s) - f(z(s),s)) dif s\
    &lt.eq L delta norm(y - z)_infinity.
    $
    Taking the supremum over $x in D$ gives
    $
    norm(T y - T z )_infinity lt.eq L norm(y - z)_infinity.
    $
    Thus the $T: X mapsto X$ is contracting.

  We have shown that the operator $T$ is well defined and contracting.
  Using the Banach fixed point theorem, there exists and is unique a fixed point of the operator $T.$

  Therefore there exists a $y in X$ satisfying
  $
  T y = y.
  $
  From the definition of $T$
  $
  T y = eta + integral_(x_0)^x f(y(s),s) dif s.
  $
  Differentiating we obtain
  $
  dif/(dif x)T y(x) = y^' (x) = f(y(x), x)
  $
  and setting $x =x_0$
  $
  y(x_0) = eta.
  $
  Thus $y$ solves the original IVP and because the fixed point is unique the solution is also unique on the interval $D = chevron.l x_0-delta, x_0+delta chevron.r.$
]

#theorem[Global existence and uniqueness][
If the conditions of the Picard-Lindelof theorem are satisfied, then there exists a unique solution on the whole interval $I.$ 
]

#proof[][
In the proof of the Picard-Lindelof theorem we chose $D = chevron.l x_0 - delta, x_0+delta chevron.r$ and defined
$
X = cal(C)(D, RR^n),\
T y = eta + integral_(x_0)^x f(y(s),s) dif s.
$
We established the bound
$
norm(T y - T z)_infinity lt.eq L delta norm(y -z)_infinity.
$
To use the Banach theorem we required $L delta < 1$. But this restricts our interval $D$ on which the solution exists. We would like to get rid of this restriction.

+ Solution existence on an arbitrary compact interval

  Let $J = chevron.l a, b chevron.r, quad a lt.eq x_0 lt.eq b.$

  Consider
  $
  X = cal(C)(J, RR^n),\
  T y = eta + integral_(x_0)^x f(y(s), s) dif s.
  $
  The operator $T$ stays well defined on $X$ by the same argument used in the local existence proof.

  + Equip $X$ with a weighted supremum norm

    Define the weighted supremum norm
    $
    norm(y(x))_alpha = max_(x in J)(e^(-alpha abs(x - x_0)) norm(y(x))), quad alpha > L.
    $
    For any arbitrary $y,z in X$ it holds that
    $
    norm(y-z)_alpha = max_(x in J) e^(-alpha abs(x_0-x)) norm(y-z),
    $
    and for every $x in J$
    $
    e^(-alpha abs(x_0-x)) norm(y-z) lt.eq norm(y-z)_alpha\
    norm(y-z) lt.eq e^(alpha abs(x_0-x)) norm(y-z)_alpha.
    $

    + Show that $(X, norm(dot.op)_alpha)$ is complete

      Define
      $
      R := max_(x in J) abs(x_0 - x).
      $
      For every $x in J$ it holds that
      $
      e^(-alpha R) lt.eq e^(-alpha abs(x-x_0)) lt.eq 1.
      $
      Therefore
      $
      e^(-alpha R) norm(y) lt.eq e^(-alpha abs(x-x_0)) norm(y) lt.eq norm(y).
      $
      Taking the maximum
      $
      max_(x in J) e^(-alpha R) norm(y) lt.eq max_(x in J) e^(-alpha abs(x-x_0)) norm(y) lt.eq max_(x in J) norm(y)\
      e^(-alpha R) norm(y)_infinity lt.eq norm(y)_alpha lt.eq norm(y)_infinity.
      $
      Thus the norms $norm(dot.op)_infinity$ and $norm(dot.op)_alpha$ are equivalent. And because completeness is preserved under norm equivalence, the normed space $(X, norm(dot.op)_alpha)$ is complete.

    + $T$ is a contraction under $norm(dot.op)_alpha$

      Take arbitrary $y,z in X.$ Then
      $
      T y - T z = integral_(x_0)^x f(y,s) - f(z,s) dif s.
      $
      Taking a norm of the expression
      $
      norm(T y - T z) = norm(integral_(x_0)^x f(y,s) - f(z,s) dif s) lt.eq\
      lt.eq integral_(min(x_0,x))^(max(x_0,x)) norm(f(y,s) - f(z,s)) dif s lt.eq\
      lt.eq L integral_(min(x_0,x))^(max(x_0,x)) norm(y-z) dif s\
      lt.eq L integral_(min(x_0,x))^(max(x_0,x)) e^(alpha abs(x_0 - s)) norm(y-z)_alpha dif s=\
      = L norm(y-z)_alpha integral_(min(x_0,x))^(max(x_0,x)) e^(alpha abs(x_0 - s)) dif s=\
      = L norm(y-z)_alpha (e^(alpha abs(x_0-x))-1)/alpha= L/alpha norm(y-z)_alpha (e^(alpha abs(x_0-x))-1).\
      $
      Multiplying by $e^(-alpha abs(x_0-x))$
      $
      e^(-alpha abs(x_0-x)) norm(T y - T z) lt.eq L/alpha norm(y-z)_alpha (1 - e^(-alpha abs(x_0-x))).
      $
      Taking the maximum
      $
      max_(x in J) e^(-alpha abs(x_0-x)) norm(T y - T z) lt.eq max_(x in J) L/alpha norm(y-z)_alpha (1 - e^(-alpha abs(x_0-x)))\
      norm(T y - T z)_alpha lt.eq gamma norm(y -z), quad gamma := L/alpha max_(x in J) (1- e^(-alpha abs(x_0-x))) < 1.
      $
      Thus $T$ is a contraction.

  For every $J subset I$ containing $x_0$ there exists a unique solution to the IVP by the same argument used in the local existence proof.

+ Solution existence on $I$
  
  Take $I subset.eq RR$ and choose
  $
  J_1 subset J_2 subset ... subset I,
  $
  such that
  $
  union.big_k^infinity J_k = I quad "and" quad forall k in NN : x_0 in J_k.
  $
  Denote by $y_k$ the solution on $J_k.$ By uniqueness of the solutions
  $
  y_k = y_m quad "on" J_k inter J_m.
  $
  Define the global solution
  $
  y(x) = y_k (x), quad x in J_k
  $

  + Show that $y$ solves the IVP
    
    Choose $x^* in I$, we can find $k$ such that $x^* in J_k$ on a neighbourhood of $x^*$ the functions $y$ and $y_k$ coincide
    $
    y(x) = y_k (x) quad forall x in U_delta (x^*).
    $
    Therefore
    $
    y^' = y_k^' = f(y(x), x) = f(y_k (x),x),\
    y(x_0) = y_k (x_0) = eta.
    $
    But because $x^*$ was chosen arbitrarily the function $y(x)$ solves the IVP for any $x in I.$

  + Show that $y$ is unique

    Let $y,z in X$ be solutions to the IVP on the interval $I.$ We know that
    $
    y bar.v_J_k = z bar.v_J_k quad forall k in NN.
    $
    But since $limits(union.big)_k J_k = I$
    $
    y(x) = z(x) quad forall x in I.
    $

The function $y(x)$ is thus a unique global solution to the IVP.

]

#lemma[][
Suppose a function $f(y,x),$ where $f: RR^n times RR mapsto RR^n$.
If $(partial f)/(partial y)$ is continuous, then $f$ is L-Lipschitz in $y$ on a compact interval $D subset RR^n times RR.$
]

#proof[][
Denote
$
L := max_((y,x) in D) norm(partial/(partial y)f(y,x)),
$
this value exists, because $D$ is compact and $f$ is continuous. We can also write 
$
norm(partial/(partial y)f(y,x)) lt.eq L quad forall (y,x) in D.
$
Let $D := chevron.l a,b chevron.r times chevron.l c,d chevron.r$. Take some $x in chevron.l c,d chevron.r$ and define
$
g: chevron.l a,b chevron.r mapsto RR^n, quad g(y) := f(x,y).
$
It holds that
$
g^' = (dif)/(dif y) g(y) = (partial)/(partial y)f(x,y)
$

Now apply the mean value theorem. Take $y_1,y_2 in chevron.l a,b chevron.r, y_1 < y_2.$ There exists $xi in chevron.l y_1,y_2 chevron.r$ such that
$
g(y_1) - g(y_2) = g^' (xi) (y_2 - y_1).
$
Substituting for $g$
$
f(y_1, x) - f(y_2, x) = (partial f)/(partial y)(xi, x) (y_2 - y_1).
$
Taking a norm of the expression
$
norm(f(y_1, x) - f(y_2, x)) &= norm((partial f)/(partial y)(xi, x) (y_2 - y_1))\
&lt.eq norm(L (y_2 - y_1)) = L norm(y_2 - y_1)
$
Since the points $x, y_1, y_2$ were chosen arbitrarily and $L$ is independent of their choice, we can conclude that
$
norm(f(y_1, x) - f(y_2, x)) lt.eq L norm(y_2 - y_1).
$
]

