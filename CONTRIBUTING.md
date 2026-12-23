# Contributing

Thanks for helping grow the suite!

## Adding a test case

1. Drop the file in `src/` — use `src/roblox/` for Roblox-only scripts, `src/detections/` for environment-detection scripts, or a category subfolder if it fits one.
2. Add a header comment describing what the case exercises and why it is tricky.
3. Add an entry to `metadata/index.json` with:
   - `file` — path relative to the repository root
   - `category` — one of the top-level categories
   - `difficulty` — `trivial | easy | medium | hard | pathological`
   - `tags` — array of short keywords
   - `description` — one or two sentences
4. Run the validator:
   ```sh
   python tests/validate_syntax.py
   python tests/validate_metadata.py
   ```

## Difficulty guide

Difficulty measures how hard a case is for a parser or decompiler to handle
correctly, not how hard it is to run.

- `trivial` — one tiny construct with no edge cases.
- `easy` — a short, focused single-feature case.
- `medium` — several edge cases, or error, limit, coroutine, or metatable behavior.
- `hard` — deep semantic interactions or a large real-world script.
- `pathological` — intentionally extreme size or deliberately adversarial input.

Rate each case on its own; a category name is not a difficulty.

## Style

- Keep valid cases self-contained and runnable.
- Prefer minimal reproductions over realistic programs.
- One surprising behavior per file.
