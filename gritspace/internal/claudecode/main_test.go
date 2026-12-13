package claudecode

import (
	"os"
	"testing"

	"github.com/zahranzarook/grit-studio/gritspace/internal/agentlookup/testguard"
)

func TestMain(m *testing.M) { os.Exit(testguard.Run(m)) }
