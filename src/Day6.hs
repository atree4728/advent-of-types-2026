module Day6 (Puzzle (..), BStream (..), to, from) where

{- https://x.com/typememetics/status/2129395552064311401
🎄 Advent of Types - day 6

data Puzzle = forall s. Puzzle s (s -> s) (s -> Bool)

Challenge:

1. Find a type without existential quantification that is observationally equivalent to `Puzzle`.

2. Implement conversions in both directions.

3. Prove that both round trips preserve observable behavior.

4. Explain why observational equivalence matters here more than structural equality.

Any sufficiently typed language is allowed. No unsafe operations, partial functions, classical axioms, golang or cheating.

Truth in Types, Safety in Thought.
-}

data Puzzle where
  Puzzle :: s -> (s -> s) -> (s -> Bool) -> Puzzle

data BStream = Cons Bool BStream

-- 1. Puzzle ~ BStream
-- 2. to :: Puzzle -> BStream
--    from :: BStream -> Puzzle

to :: Puzzle -> BStream
to (Puzzle zero next gen) = go zero
  where
    go x = Cons (gen x) (go (next x))

shead :: BStream -> Bool
shead (Cons x _) = x

stail :: BStream -> BStream
stail (Cons _ xs) = xs

from :: BStream -> Puzzle
from stream = Puzzle stream stail shead

-- 3. to . from = id.
--    from . to ~ id (observably equvalent)
--    proof: TODO
-- 4. ?
