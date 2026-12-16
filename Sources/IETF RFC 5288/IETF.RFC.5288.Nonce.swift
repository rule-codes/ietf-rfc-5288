public import Binary

extension IETF.RFC.`5288` {
    /// The 12-byte nonce of an AES-GCM record (section 3): 4 bytes of salt, then 8 explicit bytes.
    ///
    /// The salt is the client_write_IV or server_write_IV of the key block. The explicit bytes are
    /// sent in front of each record's ciphertext.
    @frozen public struct Nonce: Sendable, Hashable {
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
    /// fixed_iv_length: the bytes of salt from the key block.
    public static let saltLength = 4

    /// record_iv_length: the explicit bytes each record carries.
    public static let explicitLength = 8

    /// The nonce whose explicit part is the record's sequence number, as section 3 allows.
    public init(salt: [Byte], sequenceNumber: UInt64) throws(Error) {
        guard salt.count == Self.saltLength else { throw .saltLength(salt.count) }
        var explicit: [Byte] = []
        explicit.reserveCapacity(Self.explicitLength)
        sequenceNumber.bytes(into: &explicit, endianness: .big)
        self.init(__unchecked: (), salt: salt, explicit: explicit)
    }

    /// The nonce of a received record, whose fragment starts with the explicit bytes.
    public init(salt: [Byte], fragment: [Byte]) throws(Error) {
        guard fragment.count >= Self.explicitLength else { throw .explicitLength(fragment.count) }
        try self.init(salt: salt, explicit: Array(fragment.prefix(Self.explicitLength)))
    }
}

extension IETF.RFC.`5288`.Nonce: Binary.Serializable {
    /// GCMNonce: salt, then nonce_explicit.
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ nonce: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: nonce.salt)
        buffer.append(contentsOf: nonce.explicit)
    }
}
