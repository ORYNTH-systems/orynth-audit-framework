# ORYNTH Audit Framework Architecture

```text
SOURCE AUTHORITY
      ↓
CANONICAL CONTROL CATALOG
      ↓
CONFORMANCE PROFILE
      ↓
ASSESSMENT CONFIGURATION
      ↓
EVIDENCE REGISTRATION
      ↓
CONTROL EVALUATION
      ↓
FINDING + GAP GENERATION
      ↓
REMEDIATION WORKLIST
      ↓
INDEPENDENT VALIDATION
      ↓
CONFORMANCE DETERMINATION
      ↓
AUDIT REPORT
      ↓
REPRODUCIBILITY PACKAGE
```

## Architectural Boundaries

| Layer | Responsibility |
|---|---|
| Constitutional | Defines invariants and authority |
| Catalog | Defines canonical controls |
| Profile | Defines required control sets |
| Assessment | Binds scope, system, version, and authority |
| Evidence | Preserves attributable audit inputs |
| Evaluation | Determines control satisfaction |
| Findings | Records observed gaps and failure conditions |
| Remediation | Governs corrective action |
| Validation | Verifies correction effectiveness |
| Conformance | Produces bounded classification |
| Reproducibility | Preserves independent reconstruction |
