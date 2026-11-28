# Data

The SDK is a client, not the source of truth for catalog or inventory. Product data goes through the remote Lambda contracts. Bulk operations refer to S3 objects, while the SDK serializes request and response types declared in [schema.py](../../villaProductSdk/schema.py). The Python package does not provision storage or manage schema migrations for those services.

For changes to data calls, use synthetic payloads, preserve product identifiers in the documented type, and verify compatibility with the deployed dev service. Never treat a client-side failure as proof a remote write did not happen. Confirm the outcome before retrying a mutation.

See [API contracts](api.md) and [the release path](environments.md).
