# Running GritChem while developing it

The commands a change needs, from the repository root.

```text
./gritchem install                  backend venv (backend/venv) and frontend packages
./gritchem                          engine 127.0.0.1:8220 and Vite on 5220 together
./gritchem backend | frontend       one side
./gritchem serve                    built frontend served by the engine (GRITCHEM_DIST)
./gritchem doctor                   toolchain, installs and ports
./gritchem convert IN OUT           the conversion command line (also batch, descriptors, render; docs/CLI.md)
./gritchem agents sync --check      tools reference, skills mirror and agents/manifest.json in step
./gritchem counts --check           the README size line in step with the code
cd frontend && npx tsc --noEmit     type-check
backend/venv/bin/python -m compileall -q backend/app setup
```

Scratch engines: `GRITCHEM_PORT=[port] GRITCHEM_DATA_DIR=[scratch]/data venv/bin/python -m uvicorn app.main:app --port [port]` from `backend/`; never point a check at `~/gritchem`, the person's data folder.

On a shared machine, run heavy steps (type-check, build, browser checks) one at a time under a shared lock, and start a server outside that lock so it does not inherit it: a server started inside the lock holds it until it stops.
