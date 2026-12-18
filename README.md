# ownCloud iOS SDK

<!-- OSPO-managed README | Generated: 2026-04-16 | v2 -->

[![License](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE) [![ownCloud OSPO](https://img.shields.io/badge/OSPO-ownCloud-blue)](https://kiteworks.com/opensource)

The ownCloud iOS SDK (henceforth SDK) is a highly modular Objective-C framework (optimized for Swift) offering high- and low-level APIs for access to and sync with ownCloud server instances, including:
- connection management
- authentication (extensible, already coming with Basic Auth, OAuth2, OIDC)
- sharing
- live-updating queries + search (both online + offline)
- syncing + offline support (both available offline + working offline)
- cross-process coordination
- certificate management
- MDM support

To be able to provide this functionality, the SDK also includes a rich set of general-purpose, powerful building blocks, like f.ex.:
- memory- and CPU-efficient [Live Data APIs](./ownCloudSDK/Data%20Sources/CONCEPT.md) capable of handling large datasets, auto-optimized live data conversion, filtering, composition and rendering
- cross-process components, including a [tiny KVS](./ownCloudSDK/KV%20Store) with change notifications hooks
- a [SQLite framework](./ownCloudSDK/Vaults/Database/SQLite) supporting transactions, schema versioning and migration
- a class to manage [TLS certificates](./ownCloudSDK/Security) with [extensions](./ownCloudUI) supporting extracting, diffing, viewing metadata as well as implementing policy-driven alerts on unexpected certificate changes
- a complete [logging system](./ownCloudSDK/Logging) capable of deriving additional information from it surrounding code
- a [code generator](./tools/ocapigen) to generate and update Objective-C classes for web APIs based on a YAML definition, with support for user-provided datatypes, overrides and additional code generation backends

## Getting Started

Follow the steps below to integrate the SDK into your project.

### Prerequisites

- Xcode (latest stable)
- iOS 15+ deployment target

### Integration

Add the SDK as a submodule or Swift Package dependency:

```bash
git submodule add https://github.com/owncloud/ios-sdk.git
```

Then add the `ownCloudSDK.xcodeproj` to your workspace and link the framework.

## Documentation

- [Architecture Overview](doc/ARCHITECTURE_OVERVIEW.md)
- [iOS App Documentation](https://doc.owncloud.com/ios-app/)

## Part of the ownCloud Mobile Ecosystem

This SDK is the foundation for the [ownCloud iOS app](https://github.com/owncloud/ios-app). It ships as an embeddable framework for integration into any iOS/macOS application that needs to interact with an ownCloud server.

## Community & Support

**[Star](https://github.com/owncloud/ios-sdk)** this repo and **Watch** for release notifications!

- [ownCloud Website](https://owncloud.com)
- [Community Discussions](https://github.com/orgs/owncloud/discussions)
- [Matrix Chat](https://app.element.io/#/room/#owncloud:matrix.org)
- [Documentation](https://doc.owncloud.com)
- [Enterprise Support](https://owncloud.com/contact-us/)
- [OSPO Home](https://kiteworks.com/opensource)

## Contributing

We welcome contributions! Please read the [Contributing Guidelines](CONTRIBUTING.md)
and our [Code of Conduct](CODE_OF_CONDUCT.md) before getting started.

### Workflow

- **Rebase Early, Rebase Often!** We use a rebase workflow. Always rebase on the target branch before submitting a PR.
- **Dependabot**: Automated dependency updates are managed via Dependabot. Review and merge dependency PRs promptly.
- **Signed Commits**: All commits **must** be PGP/GPG signed. See [GitHub's signing guide](https://docs.github.com/en/authentication/managing-commit-signature-verification).
- **DCO Sign-off**: Every commit must carry a `Signed-off-by` line:
  ```
  git commit -s -S -m "your commit message"
  ```
- **GitHub Actions Policy**: Workflows may only use actions that are (a) owned by `owncloud`, (b) created by GitHub (`actions/*`), or (c) verified in the GitHub Marketplace.

## Translations

Help translate this project on Transifex:
**<https://explore.transifex.com/owncloud-org/owncloud-ios/>**

Please submit translations via Transifex -- do not open pull requests for translation changes.

## Security

**Do not open a public GitHub issue for security vulnerabilities.**

Report vulnerabilities at **<https://security.owncloud.com>** -- see [SECURITY.md](SECURITY.md).

Bug bounty: [YesWeHack ownCloud Program](https://yeswehack.com/programs/owncloud-bug-bounty-program)

## License

This project is licensed under the [Apache-2.0](LICENSE).

## About the ownCloud OSPO

The [Kiteworks Open Source Program Office](https://kiteworks.com/opensource), operating under
the [ownCloud](https://owncloud.com) brand, launched on May 5, 2026, to steward the open source
ecosystem around ownCloud's products. The OSPO ensures transparent governance, license compliance,
community health, and sustainable collaboration between the open source community and
[Kiteworks](https://www.kiteworks.com), which acquired ownCloud in 2023.

- **OSPO Home**: <https://kiteworks.com/opensource>
- **GitHub**: <https://github.com/owncloud>
- **ownCloud**: <https://owncloud.com>

For questions about the OSPO or licensing, contact ospo@kiteworks.com.
