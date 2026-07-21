
05 — Evidence Model
1. Evidence Objective

Evidence must permit an independent reviewer to reconstruct the execution assurance determination.

2. Evidence Classes
ARCHITECTURAL_EVIDENCE
POLICY_EVIDENCE
AUTHORITY_EVIDENCE
STATE_EVIDENCE
EXECUTION_EVIDENCE
DEPENDENCY_EVIDENCE
TEMPORAL_EVIDENCE
ENVIRONMENTAL_EVIDENCE
HUMAN_JUDGMENT_EVIDENCE
CHANGE_GOVERNANCE_EVIDENCE
VALIDATION_EVIDENCE
REPRODUCIBILITY_EVIDENCE
3. Evidence Record Schema
Evidence ID
Evidence Class
Title
Description
Source System
Source Artifact
System Version
Policy Version
Control Version
Created Timestamp
Collected Timestamp
Relevant Time Window
Custodian
Integrity Method
Hash
Access Location
Retention Rule
Associated Control IDs
Associated Finding IDs
Admissibility Status
Verification Status
Notes
4. Evidence Admissibility States
ADMISSIBLE
ADMISSIBLE_WITH_LIMITATIONS
INADMISSIBLE
NOT_VERIFIED
MISSING
CONFLICTING
STALE
INDETERMINATE
5. Evidence Quality Dimensions

Evidence must be evaluated for:

relevance;
authenticity;
completeness;
integrity;
attribution;
temporal alignment;
version alignment;
scope alignment;
retrievability;
reproducibility.
6. Evidence Integrity

Where feasible, evidence should include:

cryptographic hash;
immutable timestamp;
source identifier;
collector identity;
collection method;
chain-of-custody record;
modification history.
7. Temporal Alignment

Evidence must be linked to the relevant execution event and must distinguish:

Authorization-Time State
Execution-Time State
Post-Execution State
8. Conflicting Evidence

Conflicting evidence must not be resolved silently.

The assessment record must preserve:

each conflicting source;
the nature of the conflict;
the evaluator interpretation;
the remaining uncertainty;
the effect on findings;
the effect on conformance.
9. Missing Evidence

Missing evidence must produce one of the following governed outcomes:

CONTROL_FAILURE
NOT_ASSESSABLE
INSUFFICIENT_EVIDENCE
SCOPE_LIMITATION

The selected outcome must be justified.

10. Evidence Chain

Every material conclusion must trace through:

Control
  ↓
Requirement
  ↓
Evidence
  ↓
Evaluation
  ↓
Finding
  ↓
Correction
  ↓
Validation
  ↓
Conformance

