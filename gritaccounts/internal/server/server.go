package server

import (
	"context"
	"io/fs"
	"log/slog"

	"github.com/zahranzarook/grit-studio/gritaccounts/internal/agent"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/app"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/auditapi"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/auth"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/billing"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/coa"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/config"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/customers"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/delivery"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/dock"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/export"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/fiscal"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/invoicing"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/items"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/journal"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/payables"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/payments"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/paymentsmade"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/posting"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/printout"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/purchase"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/purchaseflow"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/receivables"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/reports"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/sales"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/salesflow"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/snapshot"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/static"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/stock"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/store"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/suppliers"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/taxrates"
	"github.com/zahranzarook/grit-studio/gritaccounts/internal/templates"
)

type Server struct {
	Deps    *app.Deps
	Modules []app.Module
}

func Build(ctx context.Context, cfg config.Config, log *slog.Logger, st *store.Store, dist fs.FS, instanceID string) (*Server, error) {
	s := &Server{}
	s.Deps = &app.Deps{
		Config: cfg, Store: st, Log: log, Dist: dist, InstanceID: instanceID,
	}
	accounts := auth.New(st, log)
	accounts.SetDesktopKey(cfg.DesktopKey)
	s.Deps.Middleware = append(s.Deps.Middleware, accounts.Middleware)
	s.Modules = []app.Module{
		health{},
		accounts.Module(),
		agent.Module(accounts),
		auditapi.Module(accounts.Audit(), accounts),
		billing.Module(st, accounts),
		coa.Module(st, accounts),
		customers.Module(st, accounts),
		delivery.Module(st, accounts),
		dock.Module(accounts),
		export.Module(),
		printout.Module(),
		fiscal.Module(accounts),
		invoicing.Module(st, accounts),
		items.Module(accounts),
		journal.Module(accounts),
		payments.Module(accounts),
		payables.Module(accounts),
		paymentsmade.Module(accounts),
		posting.Module(st, accounts),
		purchase.Module(accounts),
		purchaseflow.Module(st, accounts),
		receivables.Module(accounts),
		reports.Module(accounts),
		sales.Module(accounts),
		salesflow.Module(st, accounts),
		snapshot.Module(accounts),
		stock.Module(st, accounts),
		suppliers.Module(st, accounts),
		taxrates.Module(accounts),
		templates.Module(accounts),
		static.Module(nil),
	}
	return s, nil
}

func (s *Server) Run(ctx context.Context) error {
	return app.Run(ctx, s.Deps, s.Modules)
}
