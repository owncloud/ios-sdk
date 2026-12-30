# Architecture Overview

## Introduction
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
- memory- and CPU-efficient [Live Data APIs](../ownCloudSDK/Data%20Sources/CONCEPT.md) capable of handling large datasets, auto-optimized live data conversion, filtering, composition and rendering
- cross-process components, including a [tiny KVS](../ownCloudSDK/KV%20Store) with change notifications hooks
- a [SQLite framework](../ownCloudSDK/Vaults/Database/SQLite) supporting transactions, schema versioning and migration
- a class to manage [TLS certificates](../ownCloudSDK/Security) with [extensions](../ownCloudUI) supporting extracting, diffing, viewing metadata as well as implementing policy-driven alerts on unexpected certificate changes
- a complete [logging system](../ownCloudSDK/Logging) capable of deriving additional information from it surrounding code
- a policy-based [password generator + validator](../ownCloudSDK/Password%20Policy/)
- a [code generator](../tools/ocapigen) to generate and update Objective-C classes for web APIs based on a YAML definition, with support for user-provided datatypes, overrides and additional code generation backends

## Principles
The SDK has been designed and developed based on the following principles:
- separation of concerns: APIs are designed and written so they can - ideally - be used in isolation. Where APIs call one-another, they don't make assumptions about their internals.
- abstraction: complexity is encapsulated in simpler, but flexible abstractions
- layering and subsystems: functionality is implemented in layers, offering high-level and low-level APIs (where the earlier can build on the latter) as well as specialized subsystems
- extensibility: offering points to integrate new and extend existing functionality - allowing different apps and components with their specifically needed functionality, without bloating the SDK or having to fork it
- code efficiency: routines whose code would otherwise be repeated many times and would make the code increasingly hard to keep consistent and to maintain over time, is provided in generalized form, such as f.ex. categories on public types
- CPU efficiency: minimizing CPU cycles is an essential goal driving the design of APIs and subsystems as saving CPU cycles unlocks a great user experience through higher responsiveness, speed and battery life 
- configurability: is encouraged by centralized, layered configuration mechanisms, providing valuable legroom in deployments

## Structure

### Language
This SDK is written in Objective-C to
- maintain full control over memory management to fit even in really tight envelopes
- have full transparency and control over type conversions (and especially their CPU and memory footprint)
- take full advantage of runtime features (f.ex. +load)
- have the full set of compiler tooling available, including the Static Analyzer
- maximize performance (like f.ex. the ability to making logging close to a no-op for unwanted log levels by using C macros)
- maintain code stability (seen in a 2018 context, when Swift was still undergoing breaking changes on a regular basis)

While written entirely in Objective-C, a lot of attention has been put on complying with naming conventions and making use of annotations to provide an ideal, "Swifty" experience using the SDK from Swift.

### The (high-level) Essentials
For apps and extensions (henceforth referred to as "SDK clients”), this SDK provides high-level abstractions that take care of orchestrating all the parts below it:
- `OCBookmark` is an encapsulation of the server details (like URL and certificate) and credentials (including tokens) needed to open and maintain an authenticated connection to a server. The `OCBookmarkManager` is used to save them to and load them from storage.
- `OCCore` provides all high-level APIs for file operations and sharing. You can think of it as the brains and the abstraction for a complete client, including offline capabilities. The most important objects used by this API are:
  - `OCQuery`s are live-updating views of the files and folders of an account. They are the primary mechanism to request file lists, search and tracking items.
  - `OCItem`s represent a file or folder on the server and encapsulate their meta data
  - `OCShare`s represent a share from or to another user
  - `OCCoreDelegate` is used to relay errors and Issues to the SDK client, which can then either handle them directly or report them to the user. For Issues, two different types exist:
    - `OCIssue` is typically used for issues and information that are mostly only relevant in the moment, like f.ex. a TLS certificate warning or other connection errors. They are not persisted.
    - `OCSyncIssue` come from the Sync Engine, following actions like renaming or deleting a file, or creating a folder. They are usually caused by errors requiring user attention and can also originate from other processes. They are persisted by the Sync Engine.
  - `OCVault` is used to manage the underlying storage, organizing them in one data silo per bookmark.
  - since only one `OCCore` instance may exist for the same `OCBookmark` within the same process, the lifecycle of `OCCore` instances needs to be managed centrally:
    - when you need a Core for a Bookmark, request it from `OCCoreManager`
    - if you no longer need the Core, return it to `OCCoreManager`
    - IMPORTANT: only ever reference `OCCore` weakly in instance variables or objects that may stick around for longer than an immediate call of an `OCCore` method.
- `OCConnection` is the layer implementing the protocol(s) used to communicate with ownCloud servers:
  - it issues HTTP requests to ownCloud server APIs and translating the responses back into objects and codes consumable by the SDK itself and by SDK clients
  - it offers file and folder APIs similar to `OCCore`, but without the "brains"
  - it takes care of authentication methods, which are implemented in the `OCAuthenticationMethod` family of classes
  - for most SDK clients, the only direct use of `OCConnection` will be for creating authentication data for an `OCBookmark`

Here's a chart showing the essentials and their responsibilities:

```mermaid
flowchart BT
    subgraph "App / Component"
        Client["SDK Client"]
    end

    subgraph " "
        OCBookmark
        OCVault -->|manages storage for| OCBookmark
    end

    subgraph OCVault
        OCDatabase@{ shape: cyl }
        OCKeyValueStore@{ shape: cyl }
        FileStorage["File Storage"]@{ shape: cyl }
    end

    subgraph "Core Parts"
        OCCore["OCCore"]
        subgraph OCQuery["OCQuery"]
            OCItem@{ shape: procs }
            OCShare@{ shape: procs }
        end
        OCCore-->|provides| OCDrive["OCDrive (oCIS Spaces)"]@{ shape: procs }
        OCDrive-->|represents Spaces| Client
        subgraph Issues["Errors and issues"]
            OCIssue@{ shape: procs }
            OCSyncIssue@{ shape: procs }
        end
        OCVault <-->|uses| OCCore
	OCCore -->|updates| OCQuery
	OCQuery -->|feeds live results| Client
    end

    subgraph "Lifecycle Management"
        OCBookmarkManager -->|manages and persists| OCBookmark
        OCCoreManager -->|manages lifecycle| OCCore
        Client <-->|request and return OCCore instances| OCCoreManager
    end

    subgraph Connection
      OCConnection
      OCAuthenticationMethod
      OCAuthenticationMethod -->|authenticates requests| OCConnection
      OCBookmark -->|provides authentication data| OCAuthenticationMethod
      OCAuthenticationMethod -->|stores authentication data| OCBookmark
      OCBookmark <-->|certificates and server details| OCConnection
    end

    subgraph "ownCloud server"
      ServerAPIs["Server APIs"] <--> OCConnection
    end

Client -->|uses high-level APIs| OCCore
OCCore --> Issues
Issues -->|OCCoreDelegate| Client
OCBookmark --> OCCore
OCCore -->|use for requests to server| OCConnection
OCConnection -->|return parsed server response| OCCore
```

## APIs and Types

### Item Identification
In order to fully support offline usage, items need to be uniquely identifyable across their entire lifecycle. Therefore, the SDK uses two different Item ID types:
- `OCFileID` - the File ID as returned and used by the ownCloud server. 
- `OCLocalID` - a locally issued, unique ID that is stable across the entire Item lifecycle, including offline creation as well as renaming/moves and app/component relaunches - provided it is returned from an `OCCore` API (including `OCQuery`).

For items originating from the server, `OCFileID` and `OCLocalID` both remain stable for the lifetime of the Item.

For items originally created by the SDK client, only `OCLocalID` remains stable for the lifetime of the Item, whereas the `OCFileID` of such Items starts out as random value and is eventually replaced by a server-provided File ID after upload or creation has completed.

### Locations
Throughout the SDK, the primary way to reference a location within a user's account is `OCLocation`.

It provides:
- encapsulation for an Item Path, Drive ID and (optionally) Bookmark UUID
- convenient methods to f.ex. retrieve the name of the item or build parent or child Locations

A similarly named class, `OCVaultLocation` should not be generally used. Its main purpose is to help implement VFS layers based on `OCVFSCore` for File Providers.

### Logging
The SDK ships its own logger that is tuned for privacy, efficiency and capturing contextual information:
-  sensitive information can be protected by wrapping objects for logging with `OCLogPrivate()`:
  - wrapped `NSError`s are stripped of all information except error domain and error code before logging
  - wrapped objects can adopt the `OCLogPrivacyMasking` protocol, in which case they can provide their own, privacy-masked description through `privacyMaskedDescription`, which is the used in the log
  - wrapped objects that are neither an `NSError` nor adopt `OCLogPrivacyMasking` are logged as `«private»`.
  - **all** of the above protections are skipped if `OCLogger.maskPrivateData` is turned off
- unnecessary string rendering is avoided
  - `OCLog` macros first check if they are within a log level that would be logged
  - if they are not, the inner logging calls - which includes any parameters to be logged alongside - do not take place
- contextual information is pulled in
  - `OCLog` macros are typically called from within methods, so that `self` is available and either references an instance or a class
  - `OCLog` makes use of that by checking if `self` conforms to the `OCLogTagging` protocol.
  - if it does, it calls the `logTags` method on `self` to retrieve additional tags.
  - these tags are then included at the start or end of the log message
  - `OCLogTagging` implementating classes can utilize utility macros like `OCLogTagTypedID(typeOfIdentifier, identifier)` or `OCLogTagInstance(object)` to add identifiers or instance pointers in normalized form
  - overall `OCLogTagging` allows to quickly add information and context to all messags logged from within a class, allowing `OCLog` to be briefer and more specific 

### Localization
Standard localization mechanisms like `NSLocalizedString()` are fine for simple apps, but require that all strings are stored in a single `Localizable.`(`xc`)`strings` file within the main bundle.
That main bundle, however, can differ - even within an app: depending on where code runs, it can be either the app's bundle or the bundle of an app extension it contains.
But the main bundle pretty much _never_ is a framework bundle. So if shipping localized strings directly as part of a framework is the goal, `NSLocalizedString()` can't be used.

The SDK therefore uses a different approach:
- it has its own `OCLocale` class and set of macros that match `NSLocalizedString` in parameters. The macros use `self` to determine which bundle the calling class is residing in - and then use that bundle's `Localizable.`(`xc`)`strings`.
- when using `OCLocalizedFormat(localizedKey, placeholders)`, placeholders can be used to keep localized strings more readable. F.ex. `OCLocalizedFormat(@"Hello {{name}}", @{ @"name" : @"John Doe" })` would - theoretically return `Hallo John Doe` on a German system.
- `OCLocaleFilter`s can be added to `OCLocale` to perform operations on every localized string before it is returned. Out of the box, this is used to implement:
   - global placeholders like `{{app.name}}` can be used in _every_ string (see `OCLocaleFilterVariables.m` for the full list)
   - Class Settings / MDM can provide replacements for localizations via `locale.overrides` (to, f.ex. change the `Hello` to a `Hi`)

<!--
Future Topics:

### Data Sources: Effortless Live Data, Filtering, Composition and Conversion
### The HTTP stack
### Host Simulator

## Creating a Bookmark
-->

## Component Choices

This section documents _why_ certain components were chosen for the SDK:

### SQLite

#### General
SQLite was chosen as local database for the cache and internal record keeping. Key motivations:
- SQLite is a proven and [reliable](https://www.sqlite.org/transactional.html) solution
- SQLite is already included in iOS, so it doesn't need to be bundled with the SDK, which would increase its size.
- Other databases would need to be included in the SDK, which could make its inclusion into projects that use the same database more complicated. With SQLite, this is less likely to be a problem as apps are more likely to link against the iOS-supplied version (which the SDK links against) than to bring and link against their own copy.

#### Thumbnail Cache
Thumbnails are stored *in* the SQLite database rather than directly in the filesystem, based on the following considerations:

##### Average Thumbnail Size
The average thumbnail size, even at 384 x 384 pixels, is still just 14 KB. For 256 x 256, it's a mere 7.6 KB.

Max Size (pixels) | Average size
:---: | ----:
64 x 64		  | `1.371` bytes
128 x 128	  | `2.858` bytes
256 x 256	  | `7.591` bytes
384 x 384	  | `14.244` bytes

##### Speed
At [these sizes](https://www.sqlite.org/fasterthanfs.html), SQLite provides a [speed advantage](https://www.sqlite.org/intern-v-extern-blob.html) over splitting the cache in database and thumbnail files. Based on the [default page size](https://www.sqlite.org/pgszchng2016.html) of SQLite databases of 4096 bytes, SQLite should provide a performance advantage up to a thumbnail file size of 50 KB.

##### Atomicity
Rather than having to keep track of the database entries and file system objects separately, the implementation can take advantage of all benefits of an ACID-compliant database and transactions.

### OpenSSL
The iOS `Security.framework` does not provide the means to extract the details from a certificate that users have come to expect. To fill that gap, the `ownCloudUI.framework` uses OpenSSL for parsing certificates and making the information available through a `OCCertificate` category.

At the time of writing, this is the only use of OpenSSL in the project.

### ASWebAuthenticationSession
The OAuth2 Authentication Method uses `ASWebAuthenticationSession` to obtain a token via OAuth2, as recommended by [RFC 8252](https://tools.ietf.org/html/rfc8252#appendix-B.1). Advantages of this approach include:
- convenience: the web view provided by `ASWebAuthenticationSession` and Safari on the same device share cookies
- security: the `ASWebAuthenticationSession` class provides no hooks to inject code or extract data
- clean code: the direct support for a callback URL schemes makes it possible to contain the entire implementation into a single file

### ISRunLoopThread
[ISRunLoopThread](https://gist.github.com/felix-schwarz/9fa9055b6ade900f1f21) pairs the benefits of a serial dispatch queue with those of an NSRunLoop-based single-thread environment, making it a great choice to isolate OCSQLite's SQLite calls to a single thread.
