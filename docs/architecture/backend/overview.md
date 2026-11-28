# Backend

The Python SDK wraps external Lambda and S3 operations. It does not implement or deploy the AWS services it calls.

If there is no backend, state that here. Otherwise add the actual boundaries and entry points:

- Service and worker entry points, modules and ownership
- Runtime and request, event or job flow
- Storage, migrations and validation
- External integrations and failure/retry behavior
- Commands to run and verify each service locally

Link the [component map](../components.md), [data lifecycle](../data.md), [API contracts](../api.md) and [environment map](../environments.md).

[products.py](../../../villaProductSdk/products.py) and [inventory.py](../../../villaProductSdk/inventory.py) are client entry points. [schema.py](../../../villaProductSdk/schema.py) defines data shapes. See the [integration contracts](../api.md) and the [offline smoke instructions](../../../CONTRIBUTING.md#prerequisites-and-first-run).
