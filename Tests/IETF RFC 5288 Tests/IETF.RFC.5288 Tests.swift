import Binary
import Testing

@testable import IETF_RFC_5288

enum `IETF.RFC.5288 Tests` {}

extension `IETF.RFC.5288 Tests` {
    @Suite
    struct `Nonce` {
        let salt: [Byte] = [Byte(0xA0), Byte(0xA1), Byte(0xA2), Byte(0xA3)]

        @Test
        func `The nonce is the salt, then the explicit bytes`() throws {
            let nonce = try IETF.RFC.`5288`.Nonce(salt: salt, sequenceNumber: 0x0102_0304_0506_0708)
            #expect(nonce.explicit == (1...8).map { Byte(UInt8($0)) })
            #expect(nonce.bytes == salt + (1...8).map { Byte(UInt8($0)) })
        }

        @Test
        func `A received record gives its explicit bytes`() throws {
            let fragment = (0..<24).map { Byte(UInt8($0)) }
            let nonce = try IETF.RFC.`5288`.Nonce(salt: salt, fragment: fragment)
            #expect(nonce.explicit == Array(fragment.prefix(8)))
            #expect(nonce.bytes.count == 12)
        }

        @Test
        func `A record of only the explicit bytes is enough for a nonce`() throws {
            let fragment = (1...8).map { Byte(UInt8($0)) }
            #expect(try IETF.RFC.`5288`.Nonce(salt: salt, fragment: fragment).bytes == salt + fragment)
        }

        @Test
        func `Lengths other than 4 and 8 are refused`() {
            #expect(throws: IETF.RFC.`5288`.Nonce.Error.saltLength(12)) {
                try IETF.RFC.`5288`.Nonce(salt: Array(repeating: Byte(0), count: 12), sequenceNumber: 0)
            }
            #expect(throws: IETF.RFC.`5288`.Nonce.Error.explicitLength(7)) {
                try IETF.RFC.`5288`.Nonce(salt: salt, fragment: Array(repeating: Byte(0), count: 7))
            }
            #expect(throws: IETF.RFC.`5288`.Nonce.Error.saltLength(3)) {
                try IETF.RFC.`5288`.Nonce(salt: Array(repeating: Byte(0), count: 3), explicit: Array(repeating: Byte(0), count: 8))
            }
            #expect(throws: IETF.RFC.`5288`.Nonce.Error.explicitLength(9)) {
                try IETF.RFC.`5288`.Nonce(salt: salt, explicit: Array(repeating: Byte(0), count: 9))
            }
        }
    }
}
