
12 — Reproducibility
1. Purpose

Reproducibility permits an independent reviewer to reconstruct the assessment and determine whether the same evidence and methods support the same conclusions.

2. Reproducibility Package

The assessment must preserve:

Assessment Scope
Assessment Configuration
Control Catalog Version
Control Applicability Record
Evidence Index
Evidence Integrity Records
Sampling Method
Sample Inventory
Evaluation Records
Finding Register
Gap Register
Worklist
Correction Register
Validation Register
Conformance Record
Traceability Matrix
Final Audit Report
3. Deterministic Identifiers

Assessment artifacts should use stable identifiers.

Examples:

AUDIT-0001
CTRL-EA-01
EVID-0001
FIND-0001
GAP-0001
WORK-0001
COR-0001
VAL-0001
CONF-0001
4. Version Preservation

The package must preserve:

framework version;
control catalog version;
system version;
policy version;
evidence schema version;
report template version;
validation procedure version.
5. Method Preservation

The package must record:

evaluator instructions;
sampling logic;
inclusion criteria;
exclusion criteria;
decision rules;
severity rules;
conformance rules;
exception rules.
6. Evidence Hashing

Where feasible, collected evidence must be hashed.

Example:

Get-FileHash -Algorithm SHA256 .\evidence-file.ext
7. Assessment Manifest

The reproducibility package should contain a machine-readable manifest recording:

Artifact Path
Artifact Type
Artifact Version
SHA256
Created Timestamp
Modified Timestamp
Source
Associated Control IDs
Associated Finding IDs
8. Reconstruction Test

An independent reviewer should be able to:

identify the assessed system and version;
identify the applicable controls;
locate the evidence;
verify evidence integrity;
reproduce the sampled-event reconstruction;
reproduce control evaluations;
reproduce findings;
reproduce the conformance classification.
9. Reproducibility Failure

The assessment is not reproducible when:

evidence cannot be located;
versions are unknown;
evaluator decisions are undocumented;
hashes fail;
findings cannot be traced to controls;
conformance cannot be reconstructed;
required assessment artifacts are missing.
10. Preservation Rule

Reproducibility artifacts must be retained according to the declared audit retention period and must remain protected against unauthorized modification.
