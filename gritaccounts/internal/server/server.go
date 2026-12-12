package server

import (
	"context"
	"io/fs"
	"log/slog"

	"github.com/nodemode-ai/gritaccounts/internal/agent"
	"github.com/nodemode-ai/gritaccounts/internal/app"
	"github.com/nodemode-ai/gritaccounts/internal/auditapi"
	"github.com/nodemode-ai/gritaccounts/internal/auth"
	"github.com/nodemode-ai/gritaccounts/internal/billing"
	"github.com/nodemode-ai/gritaccounts/internal/coa"
	"github.com/nodemode-ai/gritaccounts/internal/config"
	"github.com/nodemode-ai/gritaccounts/internal/customers"
	"github.com/nodemode-ai/gritaccounts/internal/delivery"
	"github.com/nodemode-ai/gritaccounts/internal/dock"
	"github.com/nodemode-ai/gritaccounts/internal/export"
	"github.com/nodemode-ai/gritaccounts/internal/fiscal"
	"github.com/nodemode-ai/gritaccounts/internal/invoicing"
	"github.com/nodemode-ai/gritaccounts/internal/items"
	"github.com/nodemode-ai/gritaccounts/internal/journal"
	"github.com/nodemode-ai/gritaccounts/internal/payables"
	"github.com/nodemode-ai/gritaccounts/internal/payments"
	"github.com/nodemode-ai/gritaccounts/internal/paymentsmade"
	"github.com/nodemode-ai/gritaccounts/internal/posting"
	"github.com/nodemode-ai/gritaccounts/internal/printout"
	"github.com/nodemode-ai/gritaccounts/internal/purchase"
	"github.com/nodemode-ai/gritaccounts/internal/purchaseflow"
	"github.com/nodemode-ai/gritaccounts/internal/receivables"
	"github.com/nodemode-ai/gritaccounts/internal/reports"
	"github.com/nodemode-ai/gritaccounts/internal/sales"
	"github.com/nodemode-ai/gritaccounts/internal/salesflow"
	"github.com/nodemode-ai/gritaccounts/internal/snapshot"
	"github.com/nodemode-ai/gritaccounts/internal/static"
	"github.com/nodemode-ai/gritaccounts/internal/stock"
	"github.com/nodemode-ai/gritaccounts/internal/store"
	"github.com/nodemode-ai/gritaccounts/internal/suppliers"
	"github.com/nodemode-ai/gritaccounts/internal/taxrates"
	"github.com/nodemode-ai/gritaccounts/internal/templates"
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
