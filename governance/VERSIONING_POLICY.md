# ORYNTH Audit Framework Versioning Policy

ORYNTH Audit Framework uses semantic versioning.

```text
MAJOR.MINOR.PATCH
```

## Major Version

A major version is required when:

- a canonical invariant changes
- a canonical control is removed
- control meaning changes incompatibly
- conformance classification logic changes incompatibly
- existing assessment packages require migration

## Minor Version

A minor version is required when:

- a new canonical control is added
- a new profile is introduced
- a new operational engine capability is added
- schemas are extended compatibly

## Patch Version

A patch version is used for:

- editorial corrections
- implementation fixes
- validation improvements
- non-semantic clarifications

## Version Binding

Every assessment must preserve:

- framework version
- control catalog version
- schema version
- system version
- evidence version
- report version
