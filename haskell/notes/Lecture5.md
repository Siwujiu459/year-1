# Lecture 5

We could define a cipher by doing the following:
```haskell
encrypt :: String -> String
encrypt xs = map (chr . succ . ord) xs
-- Applying this function to the maximum representable character causes an error because the incremented code is outside the valid range of chr.
-- It only does one list traversal.
```
We could instead have implemented the above using three maps.
```haskell
encryptslow :: String -> String
encryptslow xs = (map chr . map succ . map ord) xs
-- It produces the same result.
-- It does three list traversals.
```

# Map fusion
By using map fusion, the compiler can optimise the code from encryptslow to encrypt. In general, this is possible because:
```text
map g . map f = map (g . f)
```
We can prove this by induction on the input.

# Filter
We have already seen filters in list comprehension.
```text
[x | x <- xs, p x]
```
We can write:
```haskell
evens :: [Int] -> [Int]
evens xs = [x | x <- xs, even x]
-- where even :: Int -> Bool
```
We can define a filter function.
```text
[3, 1, 2, 4, 5]
-- apply filter even
[2, 4]
```
```haskell
filter :: (a -> Bool) -> [a] -> [a]
filter _ [] = []
filter p (x : xs)
  | p x = x : filter p xs
  | otherwise = filter p xs
```
Some other useful functions:
```haskell
-- It returns true if any value in the list makes the predicate True.
any :: (a -> Bool) -> [a] -> Bool
any _ [] = False
any p (x : xs) = p x || any p xs
```
```haskell
-- This should return True where all values make the predicate True.
all :: (a -> Bool) -> [a] -> Bool
all _ [] = True
all p (x : xs) = p x && all p xs
```
Another useful function is zip:
```haskell
zip :: [a] -> [b] -> [(a, b)]
zip (x : xs) (y : ys) = (x, y) : zip xs ys
zip _ _ = []
```
A slightly more general version:
```haskell
zipWith :: (a -> b -> c) -> [a] -> [b] -> [c]
zipWith f (x : xs) (y : ys) = f x y : zipWith xs ys
zipWith _ _ _ = []
```
We can define zip with zipwith:
```text
zip xs ys = zipWith (\x y -> (x, y)) xs ys
```
or more concisely:
```text
zip = zipWith (\x y -> (x, y))
```
We may also know that 
```text
(,) :: a -> b -> (a, b)
(,) x y = (x, y)
```
so we have:
```text
zip = zipWith (,)
```
We should also implement unzip.
```haskell
unzip :: [(a, b)] -> ([a], [b])
unzip [] = ([], [])
unzip ((x, y) : xys) = (x : xs, y : ys)
  where (xs, ys) = unzip xys
```
Another useful function on lists:
```haskell
-- concat [[3, 4], [5]] = [3, 4, 5]
concat :: [[a]] -> [a]
concat [] = []
concat (xs : xss) = xs ++ concat xss
```

# Fold
Many recursive functions over lists are an example of a fold over that list:
```haskell
sum :: [Int] -> Int
sum [] = []
sum (x : xs) = x + sum xs
```
Given a list xs = [x1, x2, ..., xn] = x1 : x2 : ... : xn : []
```haskell
foldr :: (a -> b -> b) -> b -> [a] -> b
foldr f k [] = k
foldr f k (x : xs) = f x (foldr f k xs)
```
With this we have a shorter definition of sum:
```haskell
sum :: [Int] -> Int
sum = foldr (+) 0
-- Equivalent to: sum xs = foldr (+) 0 xs
-- The final xs can be omitted from both sides.
```
```haskell
product ::  [Int] -> Int
product = foldr (*) 1
```
```haskell
concat :: [[a]] -> [a]
concat = foldr (++) []
```
```haskell
map :: (a -> b) -> [a] -> [b]
map f xs = foldr g [] xs
  where g x ys = f x : ys
```
There is also the concept of fold-map fusion.
```text
foldr f k . map g = foldr (f . g) k
```
We might use this in the following:
```haskell
any :: (a -> Bool) -> [a] -> Bool
any p xs = (or . map p) xs
```
and we may define or as a foldr:
```haskell
or :: [Bool] -> Bool
or xs = foldr (||) False xs
```
We could therefore write the following definition of any:
```haskell
any' :: (a -> Bool) -> [a] -> Bool
any' p = foldr ((||) . p) False
```
It is instructive to prove the fold-map fusion law.
We must show for all xs that:
```text
(foldr f k . map g) xs = (foldr (f . g) k) xs
Base case: []
LHS = (foldr f k . map g) []
    = foldr f k (map g [])
    = foldr f k []
    = k
RHS = (foldr (f . g) k) []
    = k
Inductive case: assume (foldr f k . map g) xs = (foldr (f . g) k) xs
and prove that
(foldr f k . map g) (x : xs) = (foldr (f . g) k) (x : xs)
LHS = foldr f k (map g (x : xs))
    = foldr f k (g x : map g xs)
    = f (g x) (foldr f k (map g xs))
RHS = (f . g) x (foldr (f . g) k xs)
    = f (g x) (foldr (f . g) k xs)
    = f (g x) ((foldr f k . map g) xs)  --by the induction hypothesis
    = f (g x) (foldr f k (map g xs))
```