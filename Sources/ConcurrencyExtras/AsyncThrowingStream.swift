internal import Lock

extension AsyncThrowingStream where Failure == any Swift.Error {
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
            return try await unsafe iterator?.next()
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

    public static func finished(throwing error: Failure? = nil) -> Self {
        Self { $0.finish(throwing: error) }
    }
}

extension AsyncSequence {
    public func eraseToThrowingStream() -> AsyncThrowingStream<Element, any Swift.Error>
    where Self: Sendable {
        AsyncThrowingStream(self)
    }

    @available(
        *,
        deprecated,
        message: "Explicitly wrap this async sequence with 'UncheckedSendable' before erasing to throwing stream."
    )
    public func eraseToThrowingStream() -> AsyncThrowingStream<Element, any Swift.Error> {
        AsyncThrowingStream(UncheckedSendable(self))
    }
}
