# What this archetype renders

This archetype renders a basic .NET service: ASP.NET Core 9 with a management port, a test project,
CI workflows and platform manifests, and no domain. This page states what every render guarantees.
Each claim below is an anchor that a proof in `proofs/basic_service.prova.lua` covers, and CI runs
`prova attest` (every claim proven) and `prova specs backfill` (every proof backed by a claim).

The platform standards the rendered service meets at runtime (the environment contract, health,
metrics, structured logs, CI parity) are the `prova-p6m-standards` package's claims, held by
`proofs/standards.prova.lua`. They aren't restated here.

<!-- claim: bootable-layout -->
A render lays out a bootable service named for the project: the solution, the service project with
its entry point, settings and `appsettings.json`, a test project with its health test, the build
workflow and both Dockerfiles. It renders no domain: no entity scaffold, no API routes, and no
persistence, cache or messaging resource code.

<!-- claim: fully-rendered -->
No template marker survives a render, in any file or path.

<!-- claim: manifests-parse -->
Every Kubernetes manifest under `.platform/kubernetes`, and every workflow under
`.github/workflows`, parses as YAML.
