# Browse villaProductSdk with Gortex

Gortex is the standard code-graph tool for people and coding agents working on this SDK. It is not part of the package, tests or release. Use only the dedicated Villa graph, never a mixed-project index.

1. Use the maintainer-provided Villa wrapper where the graph is provisioned. See the [verified upstream installation guide](https://github.com/zzet/gortex/blob/v0.64.11/docs/installation.md) for the binary. A generic installation does not entitle a contributor to use or index into another workspace.
2. Confirm the dedicated Unix socket exists and telemetry is disabled. The graph should not have an HTTP endpoint. If the socket or wrapper is missing, ask the maintainer or use Git and source search. Do not redirect to a shared default graph.

   ```sh
   villa_gortex_dir="$HOME/.local/state/gortex-villa"
   test -S "$villa_gortex_dir/gortex.sock" &&
     "$villa_gortex_dir/gortex-villa" daemon status &&
     "$villa_gortex_dir/gortex-villa" telemetry status
   ```

3. From an approved, indexed SDK checkout, query the graph before reading whole files. If the checkout is not indexed, use source search and ask the graph maintainer to confirm the root rather than indexing a scratch directory.

   ```sh
   "$villa_gortex_dir/gortex-villa" query symbol ProductSdk --index .
   ```

4. For a client with project-local stdio support, copy the [navigation-only MCP example](../../examples/gortex.mcp.json) to the ignored `.mcp.json`, or merge the entry into an existing local file. The example assumes the client expands `${HOME}` in the command. If it does not, set the wrapper path in the local client config. Confirm `git check-ignore .mcp.json` succeeds before use.

The example proxies to an existing daemon and does not start a service, enable network transport or install hooks. Verify important graph results against the checked-out source.

## Check (required)

The graph maintainer runs this check after indexing. If you only use the graph, do not start or stop the daemon.

- Set a per-repository file-watch limit. Exclude generated files, build output, `node_modules/`, virtual environments such as `.venv/` and `venv/`, and caches. For this repository, also exclude `build/`, `dist/`, `docs/_build/`, `.pytest_cache/`, `.mypy_cache/`, `__pycache__/`.
- Verify the daemon listens on a Unix socket only. On Linux, `ss -ltnp` must show no TCP listener owned by the Gortex daemon.
- Ten minutes after indexing finishes, run `ps -o pcpu= -p "$daemon_pid"` with the daemon's PID in `daemon_pid`. Run it again one minute later. The daemon must be present and below 5% CPU on both readings.

## If the CPU check fails

If the daemon is stuck re-indexing, only the person who started it should stop it by its own PID. Do not stop processes by name. Find the changing output or cache, exclude it, then restart with the file-watch limit and repeat the check. If the check still fails, leave the daemon off and record the cause in the wiki's gotchas.
