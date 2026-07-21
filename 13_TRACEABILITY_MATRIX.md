
13 — Traceability Matrix
1. Purpose

The traceability matrix demonstrates that every ORYNTH Audit Framework control originates from an existing architectural invariant, execution assurance requirement, audit principle, or governed evidence requirement.

The matrix prevents audit controls from becoming unsupported evaluator inventions.

2. Traceability Chain
ORYNTH Architectural Source
            ↓
Audit Principle
            ↓
Control
            ↓
Required Evidence
            ↓
Evaluation
            ↓
Finding
            ↓
Remediation
            ↓
Validation
            ↓
Conformance
3. Initial Control Traceability
Control IDControl NamePrimary Source AuthoritySupporting Foundation
EA-01Authorization and Eligibility SeparationORYNTH Reference Architecture — Execution Assurance BoundaryCONSTITUTIONAL_MODEL.md
EA-02Execution-Time ReconciliationORYNTH Reference Architecture — State ReconciliationREPRODUCIBILITY.md
EA-03Deterministic Eligibility DecisionORYNTH Reference Architecture — Execution Eligibility DeterminationSCOPE_OF_CLAIMS.md
AU-01Authority ValidityEligibility Condition 1 — AuthorityAUTHORITY.md
PO-01Policy ValidityEligibility Condition 2 — PolicyCONSTITUTIONAL_MODEL.md
DE-01Dependency ValidityEligibility Condition 3 — DependencySCOPE_OF_CLAIMS.md
TE-01Temporal ValidityEligibility Condition 4 — TemporalUNCERTAINTY.md
EN-01Environmental ValidityEligibility Condition 5 — EnvironmentalSCOPE_OF_CLAIMS.md
EV-01Evidence PreservationExecution Assurance FoundationREPRODUCIBILITY.md
EV-02Decision TraceabilityExisting Evidence ChainREPRODUCIBILITY.md
UN-01Uncertainty PreservationExecution Assurance FoundationUNCERTAINTY.md
HJ-01Human Judgment BoundaryExecution Assurance FoundationHUMAN_JUDGMENT.md
GV-01Change GovernanceORYNTH Governance LoopINDEPENDENCE.md
RP-01ReproducibilityExecution Assurance FoundationREPRODUCIBILITY.md
VD-01Correction ValidationExisting Audit MechanicsINDEPENDENCE.md
4. Required Expansion

Before publication, every control must include:

Control ID
Source Document
Source Section
Source Invariant
Derived Audit Requirement
Evidence Requirement
Evaluation Method
Failure Condition
Conformance Effect
5. Traceability Integrity Rule

A control must not enter the canonical control catalog unless:

its source authority is identified;
its derivation is documented;
its requirement is bounded;
its evidence requirement is defined;
its failure effect is defined;
its conformance effect is defined.
6. Unsupported Control Disposition

An unsupported control must be classified as:

DRAFT
PROPOSED
NON_CANONICAL
REQUIRES_SOURCE_AUTHORITY

It must not affect conformance until formally admitted.
