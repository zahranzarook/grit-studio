package gritsocial

import (
	"embed"
	"io/fs"
)

//go:embed all:web/dist
var dist embed.FS

//go:embed NOTICE
var notice string

//go:embed all:.claude/skills/gritsocial-harness
var skills embed.FS

func Skills() fs.FS {
	sub, err := fs.Sub(skills, ".claude/skills/gritsocial-harness")
	if err != nil {
		panic(err)
	}
	return sub
}

func Dist() fs.FS {
	sub, err := fs.Sub(dist, "web/dist")
	if err != nil {
		panic(err)
	}
	return sub
}

func Notice() string {
	return notice
}
