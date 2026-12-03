-- | (c)^(a + b) ~ c^a c^b
module Day3 (puzzle, inverse) where

{- https://x.com/typememetics/status/2128309243451244549

🎄 Advent of Types - day 3

Type theory puzzle every day!

Given the following signature in Haskell:

puzzle :: (Either a b -> c) -> (a -> c, b -> c)

Your challenge:

1. Implement the function.
2. Implement its inverse.
3. Prove that both compositions yield the identity.
4. Identify the mathematical law behind this isomorphism.

Any sufficiently typed language is welcome.
No unsafe operations, no partial functions, no golang, no cheating.

Truth in Types, Safety in Thought. Happy Advent of Types!
-}

puzzle :: (Either a b -> c) -> (a -> c, b -> c)
puzzle f = (f . Left, f . Right)

inverse :: (a -> c, b -> c) -> (Either a b -> c)
inverse (ca, cb) = \case
  Left a -> ca a
  Right b -> cb b
