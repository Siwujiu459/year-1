# Lecture 1

In mathematics, a function associates an output value for each value in the input.
In haskell, we like to give function names, and they must start with a lowercase letter.
```haskell
succ :: Integer -> Integer  --types have capital letter
succ x = x + 1
```

We can use ghci to evaluate this function at a value.
```text
ghci> succ 41
42
ghci> :q -- quits ghci
```

# Arithmetic expressions
2 + 3,  7 - 10, 4 * 5
Haskell will by default evaluate them using an Integer type, which size is limited by available memory rather than a fixed number of bits.
We should be able to tell haskell which numbers to use and we do this with a type annotation:
t :: type
We distinguish between the values 42 :: Int, 42 :: Word, 42 :: Integer

Other types exist with better performance, but limit accuracy.
Other examples of numeric types:
Int 64 bits (-2 ^ 63 ~ 2 ^ 63 - 1)
Word 64 bits (0 ~ 2 ^ 64 - 1)
Integer unbounded bits (whole numbers)
Float 32 bits (-3.4 * 10 ^ 38 ~ 3.4 * 10 ^ 38, limited significant digits, representable values are generally spaced farther apart at larger magnitudes)
Double 64 bits (still limited significant digits，but more than float)
Rational (fractions)

# Boolean expressions
Boolean values are:
```haskell
True :: Bool
False :: Bool
```
We can use boolean to explore the relationships between numbers.
We can also combine boolean expressions.
```haskell
3 < 5 && 5 < 4  --False
3 < 5 || 5 < 4  --True
```
Haskell will reject nonsense such as 1 + False

# Declarations
We can declare values using "=".
```haskell
--hiker is the identifier (a variable that does not vary)
hiker :: Integer
hiker = 42
```
We can define functions.
```haskell
two :: Int -> Int
two _ = 2  --The underscore says accept any Int argument and ignore it.
```

# Multiple arguments
Function can also be given "multiple" arguments:
```haskell
area :: Int -> Int -> Int
area w h = w * h
```
```text
ghci> area 3 5
15
```
We can also define new operations.
```haskell
(%) :: Int -> Int -> Int
x % y = x `mod` y  --the `` transform a function of two arguments into a binary operation of those arguments
```

# Pattern matching
Sometimes we must scrutinise the input to decide what to do next.
```haskell
dirac :: Int -> Int
dirac 0 = 1
dirac n = 0
```
The system uses the first equation that matches, starting from the top then left to right.
```haskell
--"short-circuiting" exploits pattern-matching behavior to obtain a faster definition
(^^) :: Bool -> Bool -> Bool
False ^^ _ = False
_ ^^ x = x
-- an alternative way
(^^) :: Bool -> Bool -> Bool
True ^^ x = x
_ ^^ _ = False
```
Both of these return after fewer pattern matching but the second is slightly better because no binding is needed in the second method.

# Conditionals and guards
Pattern matching works well if there are not too many cases. If however we need a predicate we use a conditional or a guard.
```haskell
abs :: Int -> Int
abs x
  | x > 0 = x
  | otherwise = - x
```
We can also mix guards with pattern matching.
```haskell
sign :: Int -> Int
sign 0 = 0
sign x
  | x < 0 = -1
  | otherwise = 1
```
