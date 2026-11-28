# Architecture of villaProductSdk

This directory describes the current system. Update it with implementation changes. For decisions and rejected alternatives, use the [wiki](../wiki/index.md).

## System at a glance

- [Frontend](frontend/overview.md): The Python SDK is headless. The checked-in Jekyll pages are generated reference documentation, not a product UI.
- [Backend](backend/overview.md): The Python SDK wraps external Lambda and S3 operations. It does not implement or deploy the AWS services it calls.
- [Components and boundaries](components.md)
- [Data and lifecycle](data.md)
- [API and integration contracts](api.md)
- [Dependencies](dependencies.md)
- [Environments](environments.md)
- [Architecture decisions](decisions.md)
- [Glossary](glossary.md)

Start at [START-HERE](../START-HERE.md) if you need an initial checkout.
