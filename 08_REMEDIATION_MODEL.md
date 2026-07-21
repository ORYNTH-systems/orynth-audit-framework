
08 — Remediation Model
1. Purpose

The remediation model governs correction of audit findings without weakening control meaning or obscuring unresolved risk.

2. Remediation Record
Remediation ID
Finding ID
Control ID
Correction Class
Required Correction
Planned Action
Implementation Owner
Approval Authority
Target Date
Implementation Date
Evidence Produced
Residual Risk
Validation Requirement
Validation Status
Closure Status
3. Correction Classes
ARCHITECTURAL_CORRECTION
CONTROL_DESIGN_CORRECTION
CONTROL_IMPLEMENTATION_CORRECTION
DOCUMENTATION_CORRECTION
EVIDENCE_CORRECTION
GOVERNANCE_CORRECTION
STATE_MODEL_CORRECTION
POLICY_ALIGNMENT_CORRECTION
AUTHORITY_ALIGNMENT_CORRECTION
DEPENDENCY_CORRECTION
TEMPORAL_CORRECTION
ENVIRONMENTAL_CORRECTION
TRACEABILITY_CORRECTION
4. Required Correction Standard

A required correction must be:

specific;
bounded;
traceable to the finding;
traceable to the control;
verifiable;
assigned;
time-bounded;
evidence-producing.
5. Remediation States
NOT_STARTED
PLANNED
IN_PROGRESS
IMPLEMENTED
EVIDENCE_SUBMITTED
VALIDATION_PENDING
VALIDATED
FAILED_VALIDATION
CLOSED
6. Correction Evidence

Correction evidence may include:

revised architecture;
revised control logic;
test evidence;
execution traces;
policy records;
approval records;
code changes;
configuration changes;
deployment records;
monitoring results;
incident replay;
independent review.
7. Residual Risk

Residual risk must be recorded when:

the correction is incomplete;
the correction is compensating rather than direct;
the original condition cannot be fully removed;
the validation period is limited;
uncertainty remains.
8. Accepted Risk

Accepted risk does not convert a failed control into a satisfied control.

A finding may be dispositioned as accepted risk, but the conformance model must continue to reflect the underlying control result.

9. Closure Rule

No finding may be closed as corrected until:

Correction Implemented
        +
Evidence Submitted
        +
Independent Validation Completed
        =
Closure Eligible

