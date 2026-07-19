module Main where

import Data.Function ((&))
import Data.Word (Word8)
import qualified Streamly.Console.Stdio as Stdio
import Streamly.Data.Array (Array)
import qualified Streamly.Data.Array as Array
import qualified Streamly.Internal.Data.Array as Array
import qualified Streamly.Data.Stream as Stream
import Streamly.Data.Stream (Stream)
import qualified Streamly.Data.Fold as Fold
import qualified Streamly.System.Command as Command

main :: IO ()
main = do
  waylandPaste <- Command.toBytes "wl-paste --no-newline"
                    & Stream.handle (\(_ :: Command.ProcessFailure) -> pure Stream.nil)
                    & Stream.fold Array.create
  tmuxPaste    <- Command.toBytes "tmux show-buffer"
                    & Stream.handle (\(_ :: Command.ProcessFailure) -> pure Stream.nil)
                    & Stream.fold Array.create
  if Array.length waylandPaste == 0 || waylandPaste == tmuxPaste
  then
    Command.toChunks "tmux paste-buffer -p"
      & Stream.fold Stdio.writeChunks
  else do
    Array.read waylandPaste
      & Command.pipeBytes "tmux load-buffer - "
      & Stream.fold Fold.drain
    Command.toChunks "tmux paste-buffer -p"
      & Stream.fold Stdio.writeChunks
