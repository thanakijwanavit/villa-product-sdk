# API and integration contracts

| Interface | Consumers | Contract source | Verification |
|---|---|---|---|
| Product lookup and list query | Python clients | [products.py](../../villaProductSdk/products.py), [product-sdk notebook](../../product-sdk.ipynb) | Test lookup and list behavior with synthetic identifiers. Use only approved dev Lambdas for integration. |
| Bulk upload and synchronization | Batch callers | [products.py](../../villaProductSdk/products.py), [SDK usage](../../README.md#how-to-use) | Verify request shape, upload result and remote state in the dev environment when changing this path. |
| Event and response objects | SDK callers and AWS adapters | [schema.py](../../villaProductSdk/schema.py), [Schema notebook](../../Schema.ipynb) | Test serialization and failure paths without production data. |

The checked-out Python and notebook sources govern the SDK contract. The SDK does not own Lambda deployment, S3 permissions, retry policy for callers or service quotas.
