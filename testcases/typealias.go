package testdata

import (
	"sg/testcases/internal/secret"
)

// Type aliased doc
type SecretBurger = secret.Burger

type BadBurger = struct {
	Field string
}
