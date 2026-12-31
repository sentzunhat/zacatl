# Evaluate Node.js single-executable packaging for one Zacatl starter

**UUID:** `cf483d70-9a71-4f09-940d-fb9e7a48357f`
**Type:** investigation
**Status:** parked
**Reported:** 2026-12-22

## Input

Explore distributing a small Zacatl app as a single executable instead of requiring Docker or a separately installed Node runtime.

## Context

[Node.js Single Executable Applications (SEA)](https://nodejs.org/api/single-executable-applications.html) is a candidate distribution path, not a Zacatl feature. Executables are target-specific; one binary must not be advertised as running on every machine. The Fastify + Sequelize/SQLite + Svelte starter is a useful second check because its database driver may need a native add-on.

## Mission

When prioritized, pin one Zacatl revision and Node toolchain. Prove a minimal Fastify Zacatl app runs as a SEA on one OS/architecture without Docker or installed Node. Then test the SQLite starter separately: record whether the native driver, frontend assets and writable database can be packaged and run cleanly. If extra files, extraction, or signing are required, document the limitation rather than calling the result self-contained.

## Constraints

Keep existing npm and Docker paths unchanged. No release, version bump, deployment, signing credentials, or cross-platform guarantee. Do not start implementation while parked.

## Output

Record exact build steps, supported target, required runtime files and dependency limitations. On a clean target, verify launch and a local request; for the SQLite path, create a record, stop/restart the app, and retrieve the same record. End with a recommendation to document the option, narrow the scope, or defer.
