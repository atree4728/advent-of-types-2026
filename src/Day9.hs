module Day9 (puzzle) where

puzzle :: ((a -> b) -> a) -> ((b -> a) -> b) -> (a, b)
puzzle f g = (f (g . const), g (f . const))
