# Lecture 3

# Lambda abstraction
What is a function?
```text
f :: a -> b
f x = y
```
To isolate the f, we use a lambda abstraction:
```text
f :: a -> b
f = λx -> y
```
Consider the difference between
```haskell
add :: Int -> Int -> Int
add x y = x + y
```
```haskell
plus :: (Int, Int) -> Int
plus (x, y) = x + y
```
The definition of add allows for partial application:
```text
add x y = x + y
add x = λy -> x + y
-- They are completely equal.
```
The type of add x is Int -> Int, so notice:
```text
add :: Int -> Int -> Int
add x :: Int -> Int
add x y :: Int
```
In other words, this works because a -> b -> c = a -> (b -> c).
We can define 
```text
add = λx -> (λy -> x + y)
    = λx y -> x + y
```
Currying makes the following observation:
```text
curry :: ((a, b) -> c) -> (a -> b -> c)
curry f x y = f (x, y)
-- alternative way to define curry:
curry f = λx y -> f (x, y)

uncurry :: (a -> b -> c) -> ((a, b) -> c)
uncurry g (x, y) = g x y
uncurry g = λ(x, y) -> g x y
```

# Datatypes
In haskell, many datatypes are declared. 
For instance, Bool is declared as follows:
```haskell
-- if you use the definition in real-world, haskell compiler would complain since Bool is already defined.
data Bool where
  True :: Bool
  False :: Bool
```
You can use this to define your own datatypes:
```haskell
data Day where
  Monday :: Day
  Tuesday :: Day
  -- ...
```
You can use this type like any other and define functions by pattern matching:
```haskell
-- Note: a definition using a guard can't be done because == on Day does not yet exist. Using == to compare Day values requires an Eq Day instance.
weekend :: Day -> Bool
weekend Monday = False
weekend Tuesday = False
-- ...
weekend Saturday = True
weekend Sunday = True
```
Alternative notation for new data is:
```haskell
data Day = Monday | Tuesday | Wednesday | Thursday | Friday | Saturday | Sunday
```
We can also have recursive data structure.
```haskell
data Natural where
  Zero :: Natural
  Succ :: Natural -> Natural
  deriving (Show, Eq)
-- clearly Zero :: Natural, and so does Succ Zero :: Natural
```

# Type classes
A type class describes a family of operations indexed by a type.
e.g.
```haskell
-- This is already defined in haskell.
class Eq a where
  (==) :: a -> a -> Bool
  (/=) :: a -> a -> Bool
```
We can make Natural an instance of this class.
```haskell
-- Alternatively, omit Eq from the deriving clause and define the instance manually:
instance Eq Natural where
  (==) :: Natural -> Natural -> Bool
  Zero == Zero = True
  Succ m == Succ n = m == n
  _ == _ = False
```
Another class is the Num class.
```haskell
-- This is already defined in haskell.
class Num a where
  (+) :: a -> a -> a
  (*) :: a -> a -> a
  (-) :: a -> a -> a
  -- ...
  fromInteger :: Integer -> a
```

# Lists
Pairs are heterogeneous collections and lists are homogeneous collections of unbounded length. Order matters.
```text
[1, 2, 3] :: [Int]
[1.2, 3.2] :: [Float]
[True, False, True] :: [Bool]
[[], [1], [1, 2]] :: [[Int]]
[] :: [Int]
[] :: [Bool]
[] :: [Float]
[] :: [[Int]]
-- [1, True,] is not allowed.
```
```text
ghci> :t []
[] :: [a]
```

# List comprehension
A list can be given a range:
```text
  [1 .. 10] :: [Int]
= [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
nats = [0 ..] :: [Int]  -- it would represent the natural numbers
```
We can also construct lists from lists.
The Pythaogorean numbers are all the whole numbers such that a^2 + b^2 = h^2
```haskell
pyt :: [(Int, Int, Int)]
pyt = [(a, b, h) | h <- [1 ..], b <- [1 .. h], a <- [1 .. b], a ^ 2 + b ^ 2 == h ^ 2]
```

# Type synonyms
A type synonym gives an alternative name to an existing type.
```haskell
type Nat = Word
```
Alternatively, we might want to name pairs of equal types, like points e.g. (x, y) :: Point Int
```haskell
type Point a = (a, a)
```
So we can define
```haskell
dist :: Floating a => Point a -> Point a -> a
dist (x0, y0) (x1, y1) = sqrt ((x0 - x1) ^ 2 + (y0 - y1) ^ 2)
```
