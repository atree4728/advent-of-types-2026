module Day8 (puzzle) where

{- https://x.com/typememetics/status/2130123950533628183
🎄 Advent of Types - day 8

Implement:

puzzle :: ((a -> b) -> c) -> (a -> (b -> c) -> b) -> c

Rules:

1. Total and polymorphic.

2. No recursion, undefined, or unsafeCoerce.

3. No additional type constraints.

Spicy bonus: Prove that at least one of the two arguments must be used more than once in every β-normal, η-long implementation.
-}

puzzle :: ((a -> b) -> c) -> (a -> (b -> c) -> b) -> c
puzzle f g = f (\a -> g a (f . const))
