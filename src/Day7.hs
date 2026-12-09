module Day7 (unpuzzle, puzzle) where

import Data.List.NonEmpty (NonEmpty (..))

{- https://x.com/typememetics/status/2129761563447890269
Advent of Types - day 7 🎄

It's time to up the difficulty!

data Puzzle i o = forall s. Puzzle s (s -> i -> (o, s))

Given finite, non-empty types i and o:

1. Find an observationally equivalent representation without existential types.

2. Implement conversions in both directions and prove their round-trip laws.

3. Derive a necessary and sufficient condition for a behavior to admit a finite hidden state.

4. Prove that the smallest finite-state representation of any such behavior is unique up to isomorphism.

5. Construct an inhabitant of `Puzzle Bool Bool` that cannot be represented using any finite state type.

Rules: Any sufficiently expressive typed language. No unsafe operations, partial functions, classical axioms, golang, or other forms of cheating.

Crazy bonus round: Implement a verified algorithm that transforms any finite-state inhabitant into its smallest observationally equivalent representation.

Truth in Types, Safety in Thought.
-}

data Puzzle i o = forall s. Puzzle s (s -> i -> (o, s))

newtype Unpuzzle i o = Unpuzzle (NonEmpty i -> o)

unpuzzle :: Puzzle i o -> Unpuzzle i o
unpuzzle (Puzzle s0 next) = Unpuzzle (fst . go)
  where
    go (i :| is) = case is of
      [] -> next s0 i
      i' : is' -> next s i
        where
          (_, s) = go (i' :| is')

puzzle :: Unpuzzle i o -> Puzzle i o
puzzle (Unpuzzle f) = Puzzle [] next
  where
    next prevs i = (f (i :| prevs), i : prevs)
