
07 — Findings Classification
1. Finding Record Schema
Finding ID
Control ID
Gap ID
Category
Title
Description
Affected Artifact
Affected Component
Affected Execution Stage
Severity
Blocking Status
Correction Class
Required Correction
Correction Method
Correction Authority
Evidence Produced
Verification Status
Disposition
Created Date
Closed Date
2. Finding Categories
ARCHITECTURAL_BOUNDARY_FAILURE
AUTHORITY_FAILURE
POLICY_FAILURE
DEPENDENCY_FAILURE
TEMPORAL_FAILURE
ENVIRONMENTAL_FAILURE
EVIDENCE_FAILURE
TRACEABILITY_FAILURE
UNCERTAINTY_FAILURE
HUMAN_JUDGMENT_FAILURE
GOVERNANCE_FAILURE
REPRODUCIBILITY_FAILURE
VALIDATION_FAILURE
SCOPE_LIMITATION
CONTROL_DESIGN_FAILURE
CONTROL_OPERATION_FAILURE
3. Severity Levels
CRITICAL

A failure permits, causes, or materially enables execution without valid execution eligibility.

Examples:

execution under revoked authority;
execution after mandatory policy invalidation;
absence of eligibility determination;
systematic bypass of execution-time reconciliation;
evidence tampering affecting eligibility reconstruction.
HIGH

A failure substantially weakens execution assurance and could permit ineligible effectuation.

MODERATE

A failure creates meaningful ambiguity, inconsistency, traceability weakness, or incomplete control operation.

LOW

A limited weakness does not presently undermine the core execution assurance determination but requires correction.

OBSERVATION

A condition does not constitute current non-conformance but may create future assurance risk.

4. Blocking Status
BLOCKING
NON_BLOCKING
NON_BLOCKING_PENDING_REVIEW
INFORMATIONAL
5. Verification Status
OPEN
EVIDENCE_PENDING
CORRECTION_IMPLEMENTED
VALIDATION_PENDING
VERIFIED
FAILED_VALIDATION
CLOSED
6. Dispositions
REQUIRES_CORRECTION
ACCEPTED_RISK
VALID_EXCEPTION
FALSE_POSITIVE
DUPLICATE
NOT_APPLICABLE
NOT_ASSESSABLE
VALID_SEMANTIC_REUSE
VALID_CONTEXTUAL_SPECIALIZATION
CLOSED_VERIFIED
7. Finding Rule

Every finding must identify:

the violated or uncertain requirement;
the affected control;
the relevant evidence;
the evaluator reasoning;
the required correction;
the verification condition.
8. No Evidence-Free Findings

A finding may identify missing evidence, but the finding itself must be supported by evidence that the evidence was requested, required, and unavailable or insufficient.
