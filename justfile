default:
    @just --list

# Run hoogle
docs:
    echo http://127.0.0.1:8888
    hoogle serve -p 8888 --local

# Run cabal repl
repl *ARGS:
    cabal repl {{ ARGS }}

# Run once
run *ARGS:
    cabal run aoc2025 -- {{ARGS}}

# Run ghcid -- auto-recompile and run `main` function
watch *ARGS:
    ghcid --command="cabal repl exe:aoc2025" -T ":main {{ARGS}}"

test:
  cabal test

test-watch:
  ghcid --command="cabal repl aoc2025-test" --test=":main"
