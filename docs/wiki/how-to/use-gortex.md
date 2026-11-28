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
