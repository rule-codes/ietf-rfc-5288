# ietf-rfc-5288

An independent implementation of IETF RFC 5288. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you form the nonce of a TLS 1.2 record protected with AES-GCM, as RFC 5288 defines it.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-5288", branch: "main")`
- `.product(name: "IETF RFC 5288", package: "ietf-rfc-5288")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 5288` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_5288

- `IETF.RFC.5288` (enum)
- `IETF.RFC.5288.Nonce` (struct)
- `IETF.RFC.5288.Nonce.Error` (enum)
