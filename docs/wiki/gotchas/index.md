# Gotchas

- The developer pins target Python 3.12. The package metadata lists a separate dependency range and legacy Python floor. Do not infer modern runtime compatibility from that floor alone. See [dependencies](../../architecture/dependencies.md).
- The nbdev notebook suite calls real dev Lambdas. The [first-run import smoke](../../../CONTRIBUTING.md#prerequisites-and-first-run) does not.
- README and CONTRIBUTING are included in the sdist. Keep operational data and credentials out even when an example appears documentation-only.
