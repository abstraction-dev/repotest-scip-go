# repotest-scip-go

Name-resolution test cases for the Abstraction engine's `repotest`, taken from
the snapshot tests of [sourcegraph/scip-go](https://github.com/sourcegraph/scip-go)
(Apache-2.0, see `LICENSE`). This is a hard test: every case is a corner of Go
that an indexer once got wrong.

- Each top-level folder is one case. They were separate modules in scip-go
  (`sg/<case>`) and are one module `sg` here, so imports keep their paths.
  `testdata/` was renamed `testcases/`, because Go skips folders named
  `testdata`.
- The expected answer for each file is `testdata/expected/<case>/<file>`: the
  same code with a comment under each name saying what it defines or what it
  refers to, for example `// ^^^ reference github.com/golang/go/src go1.22 fmt/`.
- Two imports can't resolve here: `C` (cgo) and `github.com/example/original`
  (`replace-directives` replaces it with a module that declares another path).
  `pr222` reads `pr258`'s `deplib`, because both used the same module path.
