extension IETF.RFC.`5288`.Nonce {
    @frozen public enum Error: Swift.Error, Sendable, Equatable {
        /// The salt is not 4 bytes.
        case saltLength(_ count: Int)

        /// The explicit part is not 8 bytes, or the fragment is shorter than 8 bytes.
        case explicitLength(_ count: Int)
    }
}
