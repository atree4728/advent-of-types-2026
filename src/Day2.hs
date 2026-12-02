-- | STLC ~ intuitive logic
module Day2 (puzzle1, puzzle2, puzzle3, ifExistsPuzzle2) where

{- https://x.com/typememetics/status/2128008187215323260

🎄 Advent of Types - day 2

Type theory puzzle every day!

Given the following definition:

type Not a = a -> Void

And three function signatures:
puzzle1 :: a -> Not (Not a)
puzzle2 :: Not (Not a) -> a
puzzle3 :: Not (Not (Not a)) -> Not a

Your challenge:

1. Determine which functions can be implemented.
2. Implement them wherever possible.
3. Prove why the remaining function cannot be implemented.
4. Explain what this reveals about classical and constructive logic.

Any sufficiently typed language is welcome.

No unsafe operations, no partial functions, no classical axioms, no golang, no cheating.

Truth in Types, Safety in Thought. Happy Advent of Types!
-}

data Void

type Not a = a -> Void

puzzle1 :: a -> Not (Not a)
puzzle1 a na = na a

puzzle2 :: Not (Not a) -> a
puzzle2 = undefined

puzzle3 :: Not (Not (Not a)) -> Not a
puzzle3 nnna a = nnna (puzzle1 a)

ifExistsPuzzle2 :: Either a (Not a)
ifExistsPuzzle2 = puzzle2 \n -> n (Right (n . Left))
