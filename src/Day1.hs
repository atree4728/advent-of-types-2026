-- | a * (b + c) = a * b + a * c
module Day1 (distribute, inverse) where

{- https://x.com/typememetics/status/2127593050553942284

🎄 Advent of Types - day 1

Type theory puzzle every day!

Given the following signature:

distribute :: (a, Either b c) -> Either (a, b) (a, c)

Your challenge:
1. Implement the function.
2. Implement its inverse.
3. Prove that both compositions yield the identity.
4. Identify the mathematical law behind this isomorphism.

Any sufficiently typed language is welcome.

No unsafe operations, no partial functions, no golang, no cheating.

Truth in Types, Safety in Thought. Happy Advent of Types!
-}

distribute :: (a, Either b c) -> Either (a, b) (a, c)
distribute (a, e) = case e of
  Left b -> Left (a, b)
  Right c -> Right (a, c)

inverse :: Either (a, b) (a, c) -> (a, Either b c)
inverse = \case
  Left (a, b) -> (a, Left b)
  Right (a, c) -> (a, Right c)
