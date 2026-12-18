module sg

go 1.26

require (
	github.com/example/dep v0.0.0
	github.com/example/deplib v0.0.0
)

replace (
	github.com/example/dep => ./pr198/dep
	github.com/example/deplib => ./pr258/deplib
)
