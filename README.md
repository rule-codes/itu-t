# itu-t

Use this package when you write a Swift package for one of the ITU-T Recommendations and need the shared `ITU.T` namespace to put it in. The `ITU-T` product declares one empty enum, `ITU.T`, nested in the `ITU` namespace of the itu package. Each document's package extends it with that document's number, as itu-t-h does, so code from different packages meets under one name.

## Laws

- `ITU.T` is an enum with no cases and no members. It cannot be made into a value; it only names a place for other packages' types.
- Importing `ITU-T` also imports `ITU`, which it re-exports.
