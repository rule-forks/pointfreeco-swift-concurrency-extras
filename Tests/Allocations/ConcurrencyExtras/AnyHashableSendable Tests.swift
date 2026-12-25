#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ConcurrencyExtras
    import Testing

    extension Allocations {
        static let erased = AnyHashableSendable(1)

        @Test
        func `AnyHashableSendable.customMirror keeps its one child`() {
            // CEILING: the standard library's Mirror erases its children into boxes it allocates.
            Self.record("AnyHashableSendable.customMirror", expected: 4) { Benchmark.consume(Self.erased.customMirror) }
        }

        @Test
        func `AnyHashableSendable.debugDescription wraps the reflection of its base`() {
            // CEILING: the original's string: the base's reflection, then the text joined around it.
            Self.record("AnyHashableSendable.debugDescription", expected: 2) {
                Benchmark.consume(Self.erased.debugDescription)
            }
        }
    }
#endif
