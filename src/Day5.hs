module Day5 (puzzle, unpuzzle) where

type Puzzle a b = forall r. ((a -> r) -> r) -> (b -> r) -> r

puzzle :: (a -> b) -> Puzzle a b
puzzle f y k = y (k . f)

unpuzzle :: Puzzle a b -> (a -> b)
unpuzzle p a = p ($ a) id

-- puzzle and unpuzzle are the inverses? No!

-- Firstly, unpuzzle . puzzle = id:

-- forall f :: a -> b,
-- unpuzzle (puzzle f)
-- = unpuzzle (\y k -> y (k . f))
-- = \a -> (\y k -> y (k . f)) ($ a) id
-- = \a -> ($ a) (id . f)
-- = \a -> f a
-- = f

-- ,but unpuzzle . puzzle /= id:

-- forall p :: Puzzle a b,
-- puzzle (unpuzzle p)
-- = puzzle (\a -> p ($ a) id)
-- = \y k -> y (k . (\a -> p ($ a) id))
-- = \y k -> y (\a -> k (p ($ a) id))
-- = \y k a -> y (k (p ($ a) id)) ... ?

-- It is because unpuzzle is not an injective:
-- Puzzle () ()
-- ~ forall r. (() -> r) -> r) -> (() -> r) -> r
-- ~ forall r. (r -> r) -> r -> r
-- ~ ω
-- , but () -> () is unique.
