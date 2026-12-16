extension IETF.RFC.`5288`.Nonce {
    @frozen public enum Error: Swift.Error, Sendable, Equatable {
        case saltLength(_ count: Int)

        case explicitLength(_ count: Int)
    }
}
