#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5288
    import Testing

    extension Allocations {
        @Test
        func `IETF.RFC.5288.Nonce.serialize(_:into:)`() throws {
            let nonce = try IETF.RFC.`5288`.Nonce(
                salt: [Byte(0), Byte(1), Byte(2), Byte(3)],
                explicit: [Byte(4), Byte(5), Byte(6), Byte(7), Byte(8), Byte(9), Byte(10), Byte(11)]
            )
            Self.record("IETF.RFC.5288.Nonce.serialize(_:into:)", expected: 1) {
                var buffer: [Byte] = []
                buffer.reserveCapacity(12)
                IETF.RFC.`5288`.Nonce.serialize(nonce, into: &buffer)
                Benchmark.consume(buffer)
            }
        }
    }
#endif
