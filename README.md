# pointfreeco-swift-concurrency-extras

Building this package gives a work under the AGPL 3.0 (`LICENSE`) or under rule.codes' commercial licence, sold at https://rule.codes.

A fork of `pointfreeco/swift-concurrency-extras`. Not affiliated with `pointfreeco`.

The API of Point-Free's [swift-concurrency-extras](https://github.com/pointfreeco/swift-concurrency-extras) 1.4.3, over rule.codes.

Code that is written against Point-Free's library builds against this one when its manifest changes the lines below. The modules are still `ConcurrencyExtras` and `ConcurrencyExtrasTestSupport`, and Point-Free's own tests pass against it.

| Point-Free's name | What gives it here |
|---|---|
| `withMainSerialExecutor`, `uncheckedUseMainSerialExecutor` | an interceptor in the runtime's global enqueue hook, installed through `Executor.Hook.Slot.global` of rule.codes' [executor](https://github.com/rule-codes/executor), so it shares the hook with every other interceptor |
| `LockIsolated` | Point-Free's code: a recursive lock, which rule.codes' `Lock` deliberately is not |
| `ActorIsolated`, `UncheckedSendable`, `AnyHashableSendable` | Point-Free's code: rule.codes has no such types |
| `AsyncStream` and `AsyncThrowingStream` helpers, `Result(catching:)`, `Task.never()`, `Task.megaYield()`, `cancellableValue` | Point-Free's code: extensions of the standard library's types |
| `ConcurrencyExtrasTestSupport`: `.taskLocal` | Point-Free's code |

```swift
// Point-Free's package
.package(url: "https://github.com/pointfreeco/swift-concurrency-extras", from: "1.4.3")
.product(name: "ConcurrencyExtras", package: "swift-concurrency-extras")

// This fork
.package(url: "https://github.com/rule-forks/pointfreeco-swift-concurrency-extras", branch: "main")
.product(name: "ConcurrencyExtras", package: "pointfreeco-swift-concurrency-extras")
```

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, so the `package:` name changes in every product the manifest takes from it. Where another dependency still takes `https://github.com/pointfreeco/swift-concurrency-extras`, the root package also sets a mirror, and SwiftPM fetches this fork in its place. SwiftPM matches the address as the other dependency writes it, with or without `.git` at the end, so set the line that fits, or both:

```sh
swift package config set-mirror --original https://github.com/pointfreeco/swift-concurrency-extras --mirror https://github.com/rule-forks/pointfreeco-swift-concurrency-extras
swift package config set-mirror --original https://github.com/pointfreeco/swift-concurrency-extras.git --mirror https://github.com/rule-forks/pointfreeco-swift-concurrency-extras
```

A dependency that names a version of the upstream then takes this fork's `main` as well, because the root package names that branch. A scratch package on Linux with Swift 6.4.2 proved these lines on 14 December 2026: with the mirror it builds, and without it SwiftPM refuses two packages with the same modules.

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for Linux and for macOS, iOS, tvOS, watchOS and visionOS 27.

No rule.codes package depends on this one.

## License

This package's own code is under AGPL 3.0 only, in `LICENSE`. rule.codes sells a commercial licence for it at https://rule.codes. The names, documentation and the code marked above as Point-Free's are Point-Free's, under the MIT licence in `LICENSE-MIT`. Each file that comes from the upstream keeps its header.
