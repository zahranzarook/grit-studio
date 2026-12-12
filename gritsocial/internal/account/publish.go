package account

import (
	"context"
	"encoding/json"
	"net/http"

	"https://github.com/zahranzarook/grit-studio/tree/main/gritsocial"
	"https://github.com/zahranzarook/grit-studio/tree/main/gritsocial"
	"https://github.com/zahranzarook/grit-studio/tree/main/gritsocial"
)

func (s *Service) SetCredential(ctx context.Context, id string, credential map[string]string) error {
	if _, err := s.Get(ctx, id); err != nil {
		return err
	}
	raw, err := json.Marshal(credential)
	if err != nil {
		return err
	}
	return s.d.Services.Secrets.Put(ctx, secretName(id), string(raw))
}

func (s *Service) SetState(ctx context.Context, id, state string) (contract.Account, error) {
	switch state {
	case "unchecked", "ok", "expired", "failed":
	default:
		return contract.Account{}, httpx.Fail(http.StatusBadRequest, "bad_state", "an account is unchecked, ok, expired or failed")
	}
	if _, err := s.d.Store.Write.ExecContext(ctx, `UPDATE accounts SET state = ?, checked_at = ? WHERE id = ?`, state, store.Now(), id); err != nil {
		return contract.Account{}, err
	}
	return s.Get(ctx, id)
}

func (s *Service) ForPlatform(ctx context.Context, platform string) ([]contract.Account, error) {
	all, err := s.List(ctx)
	if err != nil {
		return nil, err
	}
	out := []contract.Account{}
	for _, a := range all {
		if a.Platform == platform {
			out = append(out, a)
		}
	}
	return out, nil
}
