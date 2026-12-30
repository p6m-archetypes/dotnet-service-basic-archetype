--- Render-verification suite for the .NET basic service archetype: the render lays out a bootable
--- service with no domain, leaves no template marker behind, and its manifests parse.
---
--- Each test covers a claim in docs/design/rendering.md; `prova attest` holds every claim to a proof
--- that ran, and `prova specs backfill` holds every proof here to a claim. The paths are BUILT from
--- the spec's identity, never spelled by hand, so a renamed project moves them with it.
---
--- The BEHAVIORAL bar (the platform env contract, health, metrics, structured logs, CI parity)
--- lives in proofs/standards.prova.lua. Nothing here builds or boots, so it needs no docker.

local p6m = require("p6m")

local DOC = "docs/design/rendering.md#"

-- Two name shapes: casing bugs only show on the multi-word one.
for _, project in ipairs({ "example-service", "user-details-service" }) do
  local s = p6m.spec{
    language = "dotnet", shape = "basic",
    project = project, solution = "acme-platform", registry = "ghcr.io/acme",
  }
  -- `ProjectName` names the solution, the service project and the test project.
  local P = s.id.ProjectName

  archetect.verify(p6m.render(s), {
    name = s.label .. ":render",
    project_dir = s.project_dir,
    expected_files = {
      P .. ".sln",
      P .. "/" .. P .. ".csproj",
      P .. "/Program.cs",
      P .. "/Settings.cs",
      P .. "/appsettings.json",
      P .. ".Tests/" .. P .. ".Tests.csproj",
      P .. ".Tests/HealthTests.cs",
      ".github/workflows/build.yaml",
      ".platform/docker/local/Dockerfile",
      ".platform/docker/prd/Dockerfile",
    },
    -- A basic service has no domain: no entity scaffold, no routes, no resource code.
    absent_files = {
      P .. "/Domain",
      P .. "/Api",
      P .. "/Resources/Persistence.cs",
      P .. "/Resources/Cache.cs",
      P .. "/Resources/Messaging.cs",
    },
    yaml_globs = { ".platform/kubernetes/**/*.yaml", ".github/workflows/*.yaml" },
    covers = {
      layout = DOC .. "bootable-layout",
      fully_rendered = DOC .. "fully-rendered",
      yaml = DOC .. "manifests-parse",
    },
  })
end
