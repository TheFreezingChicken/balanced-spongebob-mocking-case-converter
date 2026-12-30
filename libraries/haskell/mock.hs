-- SPDX-FileCopyrightText: 2026 The Freezing Chicken
-- SPDX-License-Identifier: AGPL-3.0-only

import MockCase (mockCase)
import System.Environment (getArgs)
import System.IO (BufferMode(LineBuffering), hSetBuffering, stdout)

-- Print one converted record and flush at each newline.
emit :: String -> IO ()
emit text = mockCase text >>= putStrLn

-- Consume input lazily, or join argument words for a single conversion.
main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  args <- getArgs
  case args of
    x:_ | x `elem` ["-h", "--help"] ->
        putStrLn "Usage: mock.hs [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]"
    "--":words' -> emit (unwords words')
    _ | null args || head args `elem` ["-", "-i", "--stdin"] ->
        getContents >>= mapM_ emit . lines
    _ -> emit (unwords args)
