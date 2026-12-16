# ietf-rfc-5288

Use this package when you protect or open a TLS 1.2 record with AES-GCM and need its nonce. Start from `IETF.RFC.`5288`.Nonce`. For the key block that holds the salt, and the additional data of the record, use ietf-rfc-5246. It does no cryptography itself, and it doesn't hold the RSA and DHE cipher suites of RFC 5288.

## Laws

- A nonce is 12 bytes: 4 bytes of salt, then 8 explicit bytes. Other lengths are refused.
- The salt is the client_write_IV or server_write_IV of the key block, and it is never sent.
- The explicit bytes are sent in front of each record's ciphertext. `IETF.RFC.`5288`.Nonce.init(salt:sequenceNumber:)` uses the record's 64-bit sequence number, big-endian, which keeps each nonce unique for a key.
- `IETF.RFC.`5288`.Nonce.init(salt:fragment:)` reads the explicit bytes from the start of a received fragment, and refuses a fragment shorter than 8 bytes.
