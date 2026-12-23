internal import Lock

extension AsyncStream {
    public init<S: AsyncSequence>(_ sequence: S) where S.Element == Element, S: Sendable {
        // SAFETY: consumers may ask for elements at once; the lock lets only one make the iterator, before any await.
        let lock = Lock<Void>(())
        // SAFETY: only the stream's consumer advances the iterator, after the lock let one of them make it.
        nonisolated(unsafe) var iterator: S.AsyncIterator?
        self.init {
            lock.withLock { _ in
                if unsafe iterator == nil {
                    unsafe iterator = sequence.makeAsyncIterator()
                }
            }
            do {
                return try await unsafe iterator?.next()
            } catch {
                return nil
            }
        }
    }

    @available(
        *,
        deprecated,
        message: "Explicitly wrap the given async sequence with 'UncheckedSendable' first."
    )
    @_disfavoredOverload
    public init<S: AsyncSequence>(_ sequence: S) where S.Element == Element {
        self.init(UncheckedSendable(sequence))
    }

    public static var never: Self {
        Self { _ in }
    }

    public static var finished: Self {
        Self { $0.finish() }
    }
}

extension AsyncSequence {
    public func eraseToStream() -> AsyncStream<Element> where Self: Sendable {
        AsyncStream(self)
    }

    @available(
        *,
        deprecated,
        message: "Explicitly wrap this async sequence with 'UncheckedSendable' before erasing to stream."
    )
    public func eraseToStream() -> AsyncStream<Element> {
        AsyncStream(UncheckedSendable(self))
    }
}
