We can define a monomorphic list of ints like this:
```haskell
data ListInt where
  Empty :: ListInt
  Cons :: Int -> ListInt -> ListInt
-- This allows us to write the following values:
Empty :: ListInt
Cons 5 Empty :: ListInt
Cons 3 (Cons 5 Empty) :: ListInt
isEmpty :: ListInt -> Bool
isEmpty Empty = True
isEmpty _ = False
```
We want lists that work for any type, so lists are defined in the Prelude like this:
```haskell
-- The built-in list type has the following constructors.
data [a] where
  [] :: [a]
  (:) :: a -> [a] -> [a]
```
We have seen that [3, 4, 5] :: [Int]. 
This is syntactic sugar for 3 : (4 : (5 : []))
So we could write 3 : 4 : 5 : [] = 3 : 4 : [5] = 3 : [4, 5] = [3, 4, 5]
In 3 : 4 : 5 : [], 3 is the head of the list. The rest are the tail of the list.
We could define some very naughty functions on lists.
```haskell
head :: [a] -> a
head (x : xs) = x
tail :: [a] -> [a]
tail (x : xs) = xs
```
These are dangerous because head [] and tail [] cause an error.
```haskell
isEmpty :: [a] -> Bool
isEmpty [] = True
isEmpty _ = False
```
Another definition:
```haskell
isSingle :: [a] -> Bool
isSingle [_] = True
isSingle _ = False

--The following definition is still dangerous: [] and [a] are not valid inputs.
second :: [a] -> a
second (x : y : zs) = y
```
The sum function adds all the values in a list:
```haskell
sum :: [Int] -> Int
sum [] = 0
sum (x : xs) = x + sum xs
```
The length of a list:
```haskell
length :: [a] -> Int
length [] = 0
length (x : xs) = 1 + length xs
```
The append function sticks two lists together:
```text
[1, 2, 3] ++ [4, 5, 6] = [1, 2, 3, 4, 5, 6]
```
We define this using pattern matching:
```haskell
(++) :: [a] -> [a] -> [a]
(++) [] ys = ys
(++) (x : xs) ys = x : (xs ++ ys)
```
Suppose we have a list xs of k elements. 
The function "take n" will take the first n elements of the list.
The function "drop n" will drop the first n elements of the list.
```text
take 3 ['h', 'e', 'l', 'l', 'o'] = ['h', 'e', 'l']
drop 3 ['h', 'e', 'l', 'l', 'o'] = ['l', 'o']
```
To define take and drop, we do so with recursion:
```haskell
-- The following definitions assume that the count or index is non-negative.
take :: Int -> [a] -> [a]
take _ [] = []
take 0 _ = []
take n (x : xs) = x : take (n - 1) xs

drop :: Int -> [a] -> [a]
drop _ [] = []
drop 0 l = l
drop n (x : xs) = drop (n - 1) xs
```
The bangbang function is written as !! and extracts an element from a list.
```text
[3, 1, 4, 1, 5] !! 0 = 3
[3, 1, 4, 1, 5] !! 2 = 4
```
```haskell
-- The following definitions assume that the count or index is non-negative.
(!!) :: [a] -> Int -> a
(!!) (x : _) 0 = x
(!!) (x : xs) n = xs !! (n - 1)
(!!) _ _ = error "!! : naughty."
```

# Accumulating parameters
Suppose we want to reverse the elements in a list:
```text
reverse [3, 4, 5] = [5, 4, 3]
```
```haskell
reverse :: [a] -> [a]
reverse [] = []
reverse (x : xs) = reverse xs ++ [x]
```
This has poor performance because consider:
```text
  reverse [x1, x2, x3, ..., xn]
= (([xn] ++ ... ++ [x3]) ++ [x2]) ++ [x1]
It would retraverse many times.
```
Better:
```haskell
reverse' :: [a] -> [a]
reverse' xs = go xs []
  where go :: [a] -> [a] -> [a]
        go [] l = l
        go (x : xs) l = go xs (x : l)
```

# Mapping
Sometimes, we want to apply a function to a whole list:
e.g. transform all characters into number codes.
```text
ord :: Char -> Int
ord 'a' = 97
...
['a', 'b', 'c'] -> [97, 98, 99]
```
We define map as follows:
```haskell
map :: (a -> b) -> [a] -> [b]
map f [] = []
map f (x : xs) = f x : (map f xs)