# Frontend

The Python SDK is headless. The checked-in Jekyll pages are generated reference documentation, not a product UI.

If there is no frontend, state that here. Otherwise add actual routes, boundaries, entry points and commands:

- Application shell, router and primary entry points
- Feature modules and their UI/data boundaries
- State, caching, network clients and owned data reads
- Design system, tokens, assets, accessibility, localization and responsive states
- Tweak-bar ownership, integration and verification
- Build/test commands and the route-level smoke check

Link the [design process](../../../DESIGN.md), [component map](../components.md) and [API contracts](../api.md).

The generated reference site starts at [docs/index.html](../../index.html). The legacy `make docs` target exports reference pages, and `make docs_serve` serves them locally with Bundler and Jekyll. Neither command is required for SDK verification.
