public import Binary

extension IETF.RFC.`5288` {
    @frozen public struct Nonce: Hashable {
        public let salt: [Byte]

        public let explicit: [Byte]

        public init(salt: [Byte], explicit: [Byte]) throws(Error) {
            guard salt.count == Self.saltLength else { throw .saltLength(salt.count) }
            guard explicit.count == Self.explicitLength else { throw .explicitLength(explicit.count) }
            self.salt = salt
            self.explicit = explicit
        }

        init(__unchecked: Void, salt: [Byte], explicit: [Byte]) {
            self.salt = salt
            self.explicit = explicit
        }
    }
}

extension IETF.RFC.`5288`.Nonce {
    public static var saltLength: Int { 4 }

    public static var explicitLength: Int { 8 }

    public init(salt: [Byte], sequenceNumber: UInt64) throws(Error) {
        guard salt.count == Self.saltLength else { throw .saltLength(salt.count) }
        var explicit: [Byte] = []
        explicit.reserveCapacity(Self.explicitLength)
        sequenceNumber.bytes(into: &explicit, endianness: .big)
        self.init(__unchecked: (), salt: salt, explicit: explicit)
    }

    public init(salt: [Byte], fragment: [Byte]) throws(Error) {
        guard fragment.count >= Self.explicitLength else { throw .explicitLength(fragment.count) }
        try self.init(salt: salt, explicit: Array(fragment.prefix(Self.explicitLength)))
    }
}

extension IETF.RFC.`5288`.Nonce: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ nonce: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: nonce.salt)
        buffer.append(contentsOf: nonce.explicit)
    }
}
