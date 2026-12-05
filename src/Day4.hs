module Day4 (mkPuzzle) where

import Data.Bool (bool)

type Puzzle a = (a -> a) -> (a -> a) -> a -> a

data Free = F Free | G Free | Pure
  deriving stock (Show)

mkPuzzle :: [Bool] -> forall a. Puzzle a
mkPuzzle bits f g = foldl' (\acc b -> acc . bool f g b) id bits

-- >>> mkPuzzle [True, False, True, True] F G Pure
-- G (F (G (G Pure)))

-- forall a. Puzzle a is isomorphic to [Bool].
-- So observationally distinct total implementations exist countably infinitly.
-- proof: TODO
