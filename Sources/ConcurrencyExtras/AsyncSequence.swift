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
