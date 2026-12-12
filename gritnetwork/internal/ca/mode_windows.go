//go:build windows

package ca

import (
	"fmt"

	"https://github.com/zahranzarook/grit-studio/tree/main/gritnetwork"
)

// checkKeyMode refuses a key file that other users on this computer could read.
func checkKeyMode(path string) error {
	if err := userfile.Check(path); err != nil {
		return fmt.Errorf("ca: %w", err)
	}
	return nil
}
