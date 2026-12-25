#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ConcurrencyExtras
    import Testing

    extension Allocations {
        @Test
        func `Task.megaYield(count:) makes one detached task for each yield`() async {
            // CEILING: each yield is a detached task that is awaited, as in the original; at most six allocations.
            await Self.record("Task.megaYield(count:)", expected: 6) {
                await Task<Never, Never>.megaYield(count: 1)
            }
        }
    }
#endif
