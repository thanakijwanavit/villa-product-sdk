# Use the Villa-only code graph for SDK navigation

## Date and status

2026-11-28. Proposed repository onboarding.

## Context

Contributors need to locate SDK entry points and generated code without adding a dependency to the Python package.

## Options considered

Use source search only, expose a general graph, or document the dedicated Villa graph and a local navigation-only client.

## Decision

Use the dedicated Villa graph as the navigation default where provisioned. Keep builds and checks independent of Gortex.

## Why

The Villa socket keeps unrelated projects out of the graph queried by SDK contributors. A local stdio proxy needs neither an HTTP endpoint nor repo hooks.

## How and who

The contribution-kit author applied the Villa project standard and adapted the storefront pilot's MCP example to the Villa-only wrapper. The SDK maintainer reviews the setup before merge.

## Consequences

Do not commit local client configuration or index files. Fall back to Git and source search when the graph is unavailable, and verify symbol results against source.

## Verification

Check the [Gortex guide](../how-to/use-gortex.md) and its linked example. The docs checks must work without Gortex in PATH.
