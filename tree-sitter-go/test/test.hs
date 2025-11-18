import TreeSitter.Language as TS
import TreeSitter.Go (tree_sitter_go)

main :: IO ()
main = do
  count <- TS.ts_language_symbol_count tree_sitter_go
  print count