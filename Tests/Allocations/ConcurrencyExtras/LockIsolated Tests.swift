#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ConcurrencyExtras
    import Testing

    extension Allocations {
        @Test
        func `LockIsolated.init(_:) makes its object and its recursive lock`() {
            // CEILING: the object, and Foundation's recursive lock with its storage; rule.codes has no recursive lock.
            Self.record("LockIsolated.init(_:)", expected: 3) { Benchmark.consume(LockIsolated(1)) }
        }
    }
#endif
