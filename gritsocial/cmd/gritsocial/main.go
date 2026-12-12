package main

import (
	"context"
	"fmt"
	"log/slog"
	"os"
	"os/signal"
	"syscall"

	gritsocial "https://github.com/zahranzarook/grit-studio/tree/main/gritsocial"
	"https://github.com/zahranzarook/grit-studio/tree/main/gritsocial"
	"https://github.com/zahranzarook/grit-studio/tree/main/gritsocial"
	"https://github.com/zahranzarook/grit-studio/tree/main/gritsocial"
)

const usage = `gritsocial %s

  gritsocial              start the server (the same as: gritsocial serve)
  gritsocial version      print the version
  gritsocial where        print the address, the data folder and the settings it reads
  gritsocial mcp          the MCP server over stdio, bridged to a running server (needs GRITSOCIAL_MCP_TOKEN)
  gritsocial agents ...   agent setup: install, manifest
`

func serve() error {
	cfg, err := config.Load()
	if err != nil {
		return err
	}
	log := slog.New(slog.NewTextHandler(os.Stderr, &slog.HandlerOptions{Level: slog.LevelInfo}))
	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()
	deps, modules, err := server.Build(ctx, cfg, gritsocial.Dist(), gritsocial.Notice(), log)
	if err != nil {
		return err
	}
	defer deps.Store.Close()
	return app.Run(ctx, deps, modules)
}

func where() error {
	cfg, err := config.Load()
	if err != nil {
		return err
	}
	fmt.Printf("address   http://%s\ndata      %s\ndatabase  %s\nkey file  %s\n\nsettings read from the environment:\n", cfg.Addr, cfg.DataDir, cfg.DBPath(), cfg.KeyFile)
	for _, v := range config.Vars {
		state := "default"
		if os.Getenv(v.Name) != "" {
			state = "set"
		}
		fmt.Printf("  %-24s %-8s %s\n", v.Name, state, v.Help)
	}
	return nil
}

func main() {
	verb := "serve"
	if len(os.Args) > 1 {
		verb = os.Args[1]
	}
	var err error
	switch verb {
	case "serve":
		err = serve()
	case "version", "--version", "-v":
		fmt.Printf("gritsocial %s\n", app.Version)
	case "where":
		err = where()
	case "mcp":
		err = serveMCP()
	case "agents":
		err = agents(os.Args[2:])
	case "help", "--help", "-h":
		fmt.Printf(usage, app.Version)
	default:
		fmt.Fprintf(os.Stderr, "gritsocial: unknown command %q\n\n", verb)
		fmt.Fprintf(os.Stderr, usage, app.Version)
		os.Exit(2)
	}
	if err != nil {
		fmt.Fprintln(os.Stderr, "gritsocial:", err)
		os.Exit(1)
	}
}
