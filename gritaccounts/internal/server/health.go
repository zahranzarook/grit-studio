package server

import (
	"net/http"

	"github.com/zahranzarook/grit-studio/gritaccounts/internal/app"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/httpx"
)

type health struct{}

func (health) ID() string { return "health" }

type healthBody struct {
	Status  string `json:"status"`
	App     string `json:"app"`
	Version string `json:"version"`
}

func (health) Mount(r *httpx.Router, d *app.Deps) error {
	r.HandleFunc("GET /api/health", func(w http.ResponseWriter, _ *http.Request) {
		httpx.JSON(w, http.StatusOK, healthBody{Status: "ok", App: "gritaccounts", Version: app.Version})
	})
	return nil
}
