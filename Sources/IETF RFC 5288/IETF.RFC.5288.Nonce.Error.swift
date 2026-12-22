extension IETF.RFC.`5288`.Nonce {
    @frozen public enum Error: Swift.Error, Equatable {
        case saltLength(_ count: Int)

        case explicitLength(_ count: Int)
    }
}

extension IETF.RFC.`5288`.Nonce.Error: Swift.Hashable {}
