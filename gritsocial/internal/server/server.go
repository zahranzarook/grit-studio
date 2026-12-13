package server

import (
	"context"
	"io/fs"
	"log/slog"
	"os"

	"github.com/zahranzarook/grit-studio/gritsocial/internal/account"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/app"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/auth"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/config"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/connector/bluesky"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/connector/discord"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/connector/instagram"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/connector/reddit"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/connector/threads"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/connector/tiktok"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/connector/x"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/connector/youtube"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/contract"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/dockapi"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/elevenlabs"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/events"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/graph"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/hook"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/importer"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/job"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/links"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/mcp"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/media"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/post"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/publish"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/render"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/review"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/script"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/secrets"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/settings"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/static"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/store"
	"github.com/zahranzarook/grit-studio/gritsocial/internal/voice"
)

func Build(ctx context.Context, cfg config.Config, dist fs.FS, notice string, log *slog.Logger) (*app.Deps, []app.Module, error) {
	for _, dir := range []string{cfg.DataDir, cfg.MediaDir(), cfg.RenderDir(), cfg.AudioDir()} {
		if err := os.MkdirAll(dir, 0o700); err != nil {
			return nil, nil, err
		}
	}
	st, err := store.Open(ctx, cfg.DBPath())
	if err != nil {
		return nil, nil, err
	}
	box, err := secrets.Open(cfg.KeyFile, st)
	if err != nil {
		st.Close()
		return nil, nil, err
	}
	hub := events.New()
	queue := job.New(st, hub)
	if err := queue.Recover(ctx); err != nil {
		st.Close()
		return nil, nil, err
	}
	authn := auth.New(st)
	authn.SetDesktopKey(cfg.DesktopKey)
	services := &contract.Services{Auth: authn, Secrets: box, Jobs: queue, Events: hub}
	deps := &app.Deps{Config: cfg, Store: st, Log: log, Dist: dist, Notice: notice, Services: services}

	modules := []app.Module{
		app.Health(),
		auth.Module(authn),
		events.Module(hub),
		job.Module(queue),
	}
	fail := func(err error) (*app.Deps, []app.Module, error) {
		st.Close()
		return nil, nil, err
	}

	settingsSvc, err := settings.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Settings = settingsSvc
	accountSvc, err := account.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Accounts = accountSvc
	postSvc, err := post.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Posts = postSvc
	mediaSvc, err := media.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Media = mediaSvc
	scriptSvc, err := script.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Scripts = scriptSvc
	importSvc, err := importer.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Importer = importSvc
	modules = append(modules,
		settings.Module(settingsSvc),
		account.Module(accountSvc),
		post.Module(postSvc),
		media.Module(mediaSvc),
		script.Module(scriptSvc),
		importer.Module(importSvc),
	)

	speechSvc, err := elevenlabs.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Speech = speechSvc
	voiceSvc, err := voice.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Voice = voiceSvc
	renderSvc, err := render.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Rendering = renderSvc
	reviewSvc, err := review.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Reviews = reviewSvc
	modules = append(modules,
		elevenlabs.Module(speechSvc),
		voice.Module(voiceSvc),
		render.Module(renderSvc),
		review.Module(reviewSvc),
	)

	mcpSvc, err := mcp.New(deps)
	if err != nil {
		return fail(err)
	}
	dockSvc, err := dockapi.New(deps)
	if err != nil {
		return fail(err)
	}
	modules = append(modules, mcp.Module(mcpSvc), dockapi.Module(dockSvc))

	hookSvc, err := hook.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Hooks = hookSvc
	linkSvc, err := links.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Links = linkSvc
	publishSvc, err := publish.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Publish = publishSvc
	for _, c := range []contract.Connector{
		x.New(), youtube.New(), discord.New(), instagram.New(), threads.New(), reddit.New(), tiktok.New(), bluesky.New(),
	} {
		publishSvc.Register(c)
	}
	recipeSvc, err := graph.New(deps)
	if err != nil {
		return fail(err)
	}
	services.Recipes = recipeSvc
	modules = append(modules, hook.Module(hookSvc), links.Module(linkSvc), publish.Module(publishSvc), graph.Module(recipeSvc))

	modules = append(modules, static.Module())
	return deps, modules, nil
}
