# AGENTS.md

## Read first

Read `doc/ARCHITECTURE_OVERVIEW.md` before changing SDK behavior. It documents
the current design and its rationale. Public headers, implementation comments,
and tests are authoritative for exact behavior.

Documents under `doc/concepts/` are historical design context. Do not treat them
as a specification without verifying against current code.

Preserve these architectural principles:

- separation of concerns and independently usable APIs;
- abstraction and layering from general building blocks to client-facing APIs;
- extensibility through defined integration points, not forks;
- reusable, generalized code instead of repeated special-purpose routines;
- CPU and memory efficiency;
- centralized, layered configuration;
- per-account and cross-process correctness.

Do not make unrelated refactors, reformatting changes, or dependency upgrades.

Do not make changes to the SDK unless absolutely needed: if existing SDK
mechanisms are sufficient to extend its functionality as needed for an app-
specific feature, confine the implementation to the app's own repository.

## Language and public API

The SDK implementation is Objective-C by design and is optimized for Swift use.

- Do not add Swift source to SDK targets, rewrite Objective-C in Swift, or add
  Swift runtime dependencies unless explicitly requested.
- Preserve Objective-C’s use for runtime features, predictable memory/type
  behavior, static analysis, macro-based low-overhead logging, and stable APIs.
- Keep public APIs Swift-friendly: use nullability, lightweight generics,
  `NS_TYPED_ENUM`, `NS_ENUM`/`NS_OPTIONS`, and `NS_SWIFT_NAME` where suitable.
- Preserve public Objective-C API compatibility unless a breaking change is
  explicitly authorized.
- Add a new public framework header to `ownCloudSDK/ownCloudSDK.h` when needed.
- Follow the existing `OC` prefix for SDK types and symbols.

`ownCloudSDK/External/SHA3IUF/` is a vendored C implementation. Avoid changes
there unless the task explicitly concerns that dependency.

## Core model and ownership

The high-level account boundary is:

`OCBookmark` → `OCCoreManager` → `OCCore` → `OCVault` / `OCConnection`

- `OCBookmark` holds server/account details, credentials, and certificate state.
  Use `OCBookmarkManager` for bookmark persistence and discovery.
- Use `OCCoreManager` to request and return managed cores. It guarantees one
  `OCCore` per bookmark per process and owns its lifecycle.
- Do not call `returnCoreForBookmark:` or request another core directly from an
  `requestCoreForBookmark:` completion handler; dispatch first to avoid the
  manager deadlock covered by `CoreManagerTests`.
- Keep references to managed `OCCore` instances weak outside immediate calls or
  short-lived blocks. Do not accidentally keep a core alive.
- `OCCore` is the primary client-facing abstraction for file operations, shares,
  queries, synchronization, and offline behavior.
- `OCConnection` is the lower-level server-protocol layer. Prefer `OCCore` for
  client behavior; use `OCConnection` directly when implementing protocol,
  setup, or authentication behavior.
- `OCVault` is the bookmark-scoped storage silo. Its database, files, KVS,
  resource cache, drive data, and transfer data must not leak across accounts.

## Identity and locations

- Use `OCLocalID` for a stable, SDK-issued item identity. It survives offline
  creation, rename/move, and process relaunch.
- Do not assume `OCFileID` is stable for locally created items before the server
  has accepted their creation or upload.
- Use `OCLocation` to identify an account location; it carries path, drive ID,
  and optionally bookmark UUID.
- Do not use `OCVaultLocation` for general item location logic. It is for VFS
  and File Provider implementation concerns.

## Queries, mutations, and synchronization

Use the established abstractions rather than inventing parallel data flows:

| Need | Use |
| --- | --- |
| Live item lists, search, item tracking | `OCQuery` / `OCQueryChangeSet` |
| High-level mutations | `OCCore` command APIs |
| Durable mutation work | `OCSyncAction` / `OCSyncRecord` |
| Async and background completion | `OCEvent` / `OCEventTarget` |
| Metadata and sync journal | `OCDatabase` |
| Resources and caching | `OCResourceManager` |
| Client-facing live transformations | Data Sources |
| Configurable behavior | `OCClassSettings` |
| Pluggable behavior | `OCExtensionManager` |

- Preserve `OCQuery` change coalescing. Do not replace it with per-item
  notifications or repeated full reloads.
- New sync actions must correctly implement preflight, scheduling, result/event
  handling, cancellation, persistence, and issue resolution as applicable.
- Preserve `OCSyncLane` tags and wait conditions. Related item/path operations
  must remain ordered; independent operations should remain parallelizable.
- Use `OCIssue` for immediate, non-persisted errors such as connection or
  certificate concerns. Use `OCSyncIssue` for persisted sync work requiring
  attention; route it through the core delegate or message queue.

## Persistence, processes, and recovery

- Persist state needed after termination with `NSSecureCoding`.
- Put durable event context in `OCEventTarget.userInfo`; blocks and other
  non-persistable values belong only in `ephermalUserInfo`.
- Use `OCDatabase` and its transaction/consistent-operation APIs. Do not add
  ad-hoc SQLite access or filesystem mutations that can break cache, journal,
  and file consistency.
- Respect the SQLite subsystem’s serialized execution model; do not access its
  connections from arbitrary queues or threads.
- Assume the host app and File Provider can run concurrently. Use
  `OCKeyValueStore`, `OCLockManager`, `OCSignalManager`, and IPC facilities for
  cross-process state and coordination.
- Keep background URL-session work recoverable after process termination.
- Do not block the main thread, core queue, database execution context, or
  completion handler delivery paths.
- Return `NSProgress` for cancellable work where neighboring APIs do, and call
  every completion handler exactly once.

## Configuration, extensions, and generated code

- Add externally configurable behavior through `OCClassSettings`, including
  defaults, metadata, validation, and suitable documentation.
- Preserve settings-source precedence; do not replace it with scattered global
  defaults or environment checks.
- Prefer extensions, protocol conformance, and existing registration mechanisms
  over hard-coded product-specific behavior.
- Files under `ownCloudSDK/GraphAPI/GeneratedTypes/` are managed by
  `tools/ocapigen`. Do not manually change generated sections; update the
  schema, generator, or supported override mechanism, then regenerate.

## Efficiency and coding style

Performance is a design requirement.

- Reuse caches, queries, data sources, resource jobs, batching, and existing
  converters instead of duplicating data or work.
- Avoid unnecessary allocations, conversions, polling, broad scans, duplicate
  queries, and eager expensive logging.
- Use the project logging macros so unwanted log levels remain cheap.
- Prefer a focused category, reusable helper, or subsystem extension over copied
  logic.
- Do not add third-party dependencies without explicit approval.

Match the surrounding Objective-C style:

- tabs for indentation;
- opening braces on a separate line;
- parenthesized assignment/condition idioms where used nearby;
- `// MARK:` sections;
- concise `//!<` documentation for public declarations;
- existing copyright and license headers copied from adjacent current files;
- no style-only edits outside the requested scope.

## Tests and documentation

- Add or update focused XCTest coverage in `ownCloudSDKTests/`.
- Prefer `OCHostSimulator`, fixtures, and existing test tools for deterministic
  network tests.
- Test the relevant recovery boundary: persistence, restart, background transfer,
  migration, synchronization conflict, or cross-process coordination.
- Run the narrowest applicable shared Xcode scheme; report tests not run.
- Run `git diff --check` before handoff.
- Update `doc/ARCHITECTURE_OVERVIEW.md` when changing an architectural boundary,
  client-facing invariant, or cross-cutting subsystem behavior.
