# Components

| Component | Source | Responsibility and boundary | Verification |
|---|---|---|---|
| Products client | [products.py](../../villaProductSdk/products.py) | Query and mutation calls to existing Lambda interfaces. Supports S3-backed bulk transfer. | Offline import smoke and an approved dev-only integration check when changing calls. |
| Inventory client | [inventory.py](../../villaProductSdk/inventory.py) | Separate client surface for inventory-related calls. AWS services are not deployed by this repo. | Verify affected calls in the approved dev environment. |
| Schema types | [schema.py](../../villaProductSdk/schema.py) | Dataclass-based events, responses and product values. | Offline schema/import checks and synthetic payloads. |
| Packaging and docs | [setup.py](../../setup.py), [settings.ini](../../settings.ini), [Makefile](../../Makefile) | Build the distribution and export nbdev code/reference material. | Guard tests and the maintainer’s release dry run. |

See the [API map](api.md) for what downstream callers should verify.
