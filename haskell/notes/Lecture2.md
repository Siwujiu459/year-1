# Lecture 2

# Recursion
A definition can make use of itself in the body of a function.
```haskell
fact :: Integer -> Integer
fact 0 = 1
fact n = n * fact (n - 1)
```
Using an identifier on its right hand side is also possible for other values
```haskell
infinity :: Integer
infinity = infinity + 1
```

# Evaluation
Evaluation is the process of generating / reducing to a value from an expression.
Evaluation essentially has two extreme but consistent ways of processing when evaluating f x.
```haskell
square :: Integer -> Integer
square x = x * x
```
```haskell
two :: a -> Integer
two _ = 2
```
- Applicative evaluation: the argument x is evaluated first, then f is applied to the result.
```text
  square (1 + 2)
= square 3  -- arithmetic
= 3 * 3  -- definition of square
= 9  -- arithmetic
```
```text
  two infinity
= two (infinity + 1)  -- definition of infinity
= two ((infinity + 1) + 1)  -- definition of infinity
= ...
```
- Normal evaluation: the function f is evaluated first then x is evaluated if would be.
```text
  square (1 + 2)
= (1 + 2) * (1 + 2)  -- definition of square
= 3 * (1 + 2)  -- arithmetic
= 3 * 3  -- arithmetic
= 9  -- arithmetic
```
```text
  two infinity
= 2  -- definition of two
```
Church Rosser tells us if they terminate, then the two evaluation strategies will agree. If the expression can terminate, normal evaluation will find it.

# Tail recursion
The Collatz conjecture states that collatz terminates with 1 for every positive integer input.
```haskell
collatz :: Integer -> Integer
collatz 1 = 1
collatz n
  | n <= 0 = error "collatz undefined for non-positive integers"
  | even n = collatz (n `div` 2)
  | otherwise = collatz (3 * n + 1)
```
This is tail recursive because no computation is required after collatz computes the recursive call.

# Tuples
Some computations can output multiple values at the same time.
```haskell
-- calculation of square roots a*x^2 + b*x + c = 0
roots :: Double -> Double -> Double -> (Double, Double)
roots a b c = ((-b + d) / e, (-b - d) / e)
  where d = sqrt (b * b - 4 * a * c)
        e = 2 * a
```
We can also set the values of a pair in the where clause: 
```text
(d, e) = (..., ...)
```
The pairs do not need to have the same type.
```text
(42, True) :: (Int, Bool)
(3.1, 7) :: (Float, Integer)
```
Pairs/ tuples are values so they can be a pair too:
```text
((42, True), 3.1) :: ((Int, Bool), Float)
(42, (True, 3.1)) :: (Int, (Bool, Float))
(42, True, 3.1) :: (Int, Bool, Float)
-- They are not the same type.
```
Haskell supports the empty tuple () and tuples with two or more elements. 
Parentheses around a single expression do not create a tuple.
```text
() :: ()  -- this is called "unit"
(True) :: Bool
```
Tuples can be passed as parameters to functions.
```haskell
dist :: (Float, Float) -> (Float, Float) -> Float
dist (x0, y0) (x1, y1) = sqrt ((x0 - x1) ^ 2 + (y0 - y1) ^ 2)
```

# Polymorphism
Some functions work over a range of different types.
e.g. the identities function returns the value it is given:
```haskell
-- In order to have an id function that works for all types, we can write:
id :: a -> a
id x = x
```
Then the following works: 
```text
id 42 = 42
```
Other parametric polymorphic functions include:
```haskell
const :: a -> b -> a
const x y = x
-- This always returns the first value.
```
```haskell
($) :: (a -> b) -> a -> b
f $ x = f x
```
```haskell
(.) :: (b -> c) -> (a -> b) -> (a -> c)
(g . f) x = g (f x)
```
