package mcp

import (
	"context"
	"encoding/json"
	"fmt"

	"github.com/zahranzarook/grit-studio/gritspace/internal/family"
)

type Family interface {
	List(ctx context.Context) []family.Member
	Route(ctx context.Context, task, selfBase string) []family.Route
}

func (s *Server) registerFamily() {
	if s.Family == nil {
		return
	}
	s.add(&Tool{Name: "family_list", Title: "List the other Grit Studio apps", Brief: true,
		Description: "The other Grit Studio apps that can run beside GritSpace on this computer (gritraw for photos, gritphoto for layered image editing): what each is for, whether it is running, its version, its MCP endpoint, how many tools it has and how an agent connects to it. GritSpace does not call their tools; connect to them directly.",
		Props:       map[string]any{},
		Run: func(ctx context.Context, x *exec, raw json.RawMessage) (any, string, error) {
			list := s.Family.List(ctx)
			up := 0
			for _, m := range list {
				if m.Reachable {
					up++
				}
			}
			return map[string]any{"members": list}, fmt.Sprintf("%d of %d family apps are running", up, len(list)), nil
		}})
	s.add(&Tool{Name: "family_route", Title: "Find Grit Studio app for a task", Brief: true,
		Description: "Describe a task in plain words and get Grit Studio apps ranked by fit (GritSpace itself included), each with its MCP endpoint, how to connect and, for apps that are running, the tools of theirs that match the task. Use it before doing work that is about photos or picture editing rather than documents and databases.",
		Props:       map[string]any{"task": str("What needs doing, in plain words")}, Required: []string{"task"},
		Run: func(ctx context.Context, x *exec, raw json.RawMessage) (any, string, error) {
			var in struct {
				Task string `json:"task"`
			}
			if err := decode(raw, &in); err != nil {
				return nil, "", err
			}
			if in.Task == "" {
				return nil, "", fail("describe the task")
			}
			routes := s.Family.Route(ctx, in.Task, s.Auth.BaseURL(x.c.r))
			best := routes[0]
			return map[string]any{"routes": routes}, fmt.Sprintf("Best fit: %s", best.Product), nil
		}})
}
