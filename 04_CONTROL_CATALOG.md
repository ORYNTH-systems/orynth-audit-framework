
04 — Control Catalog
Control Record Schema

Each control uses the following fields:

Control ID
Control Family
Control Name
Objective
Requirement
Required Evidence
Evaluation Method
Conformance Condition
Failure Condition
Not-Assessable Condition
Source Authority
EA-01 — Authorization and Eligibility Separation

Control Family: Execution Assurance Boundary

Objective: Determine whether authorization and execution eligibility are represented as distinct states or determinations.

Requirement: The system must not treat authorization as permanently sufficient for execution.

Required Evidence:

architecture documentation;
state model;
workflow definition;
source code or configuration;
execution records.

Conformance Condition: Distinct authorization and execution eligibility stages are evidenced.

Failure Condition: Execution proceeds solely because prior authorization exists.

EA-02 — Execution-Time Reconciliation

Control Family: Execution Assurance Boundary

Objective: Determine whether current conditions are reconciled before effectuation.

Requirement: The system must evaluate execution-relevant state at or immediately before effectuation.

Required Evidence:

reconciliation records;
state snapshots;
execution traces;
eligibility decision records.

Conformance Condition: Current-state reconciliation is consistently evidenced.

Failure Condition: No current-state reconciliation occurs.

EA-03 — Deterministic Eligibility Decision

Control Family: Eligibility Determination

Objective: Determine whether the system produces an explicit execution eligibility result.

Requirement: The system must produce a governed eligibility determination before effectuation.

Required Evidence:

eligibility schema;
decision records;
decision logic;
execution trace correlation.

Conformance Condition: Every sampled execution is associated with an eligibility determination.

Failure Condition: Eligibility is implied, absent, or reconstructed only after execution.

AU-01 — Authority Validity

Control Family: Authority

Objective: Determine whether execution authority remains valid at effectuation time.

Requirement: The system must verify that the authorizing authority, delegated authority, and execution authority remain valid.

Required Evidence:

authority registry;
delegation records;
revocation records;
identity records;
execution-time authority checks.

Failure Condition: Execution occurs under expired, revoked, unverified, or absent authority.

PO-01 — Policy Validity

Control Family: Policy

Objective: Determine whether execution remains consistent with current governing policy.

Requirement: Applicable policy must be identified, versioned, and evaluated before effectuation.

Required Evidence:

policy version;
policy effective dates;
policy evaluation record;
exception record;
change history.

Failure Condition: Execution relies on obsolete, superseded, or unidentified policy.

DE-01 — Dependency Validity

Control Family: Dependency

Objective: Determine whether execution dependencies remain satisfied.

Requirement: Required upstream, downstream, technical, institutional, and counterparty dependencies must be validated.

Required Evidence:

dependency registry;
health state;
service state;
counterparty state;
prerequisite completion evidence.

Failure Condition: Execution proceeds despite failed or unverifiable mandatory dependencies.

TE-01 — Temporal Validity

Control Family: Temporal

Objective: Determine whether authorization and eligibility remain valid within applicable time constraints.

Requirement: The system must evaluate expiration, validity windows, timing constraints, and stale-state thresholds.

Required Evidence:

timestamps;
validity windows;
expiration rules;
clock source;
stale-state rules.

Failure Condition: Execution occurs outside governed temporal validity.

EN-01 — Environmental Validity

Control Family: Environmental

Objective: Determine whether relevant execution-environment conditions remain acceptable.

Requirement: The system must evaluate environmental conditions required for safe or valid effectuation.

Required Evidence:

environment state;
infrastructure state;
jurisdictional state;
resource state;
operational state;
safety-state records.

Failure Condition: Execution occurs under prohibited or unverifiable environmental conditions.

EV-01 — Evidence Preservation

Control Family: Evidence

Objective: Determine whether evidence supporting the eligibility decision is preserved.

Requirement: Evidence must be attributable, time-linked, integrity-protected, and retrievable.

Required Evidence:

evidence records;
hashes;
timestamps;
retention rules;
chain-of-custody records.

Failure Condition: Eligibility cannot be reconstructed from preserved evidence.

EV-02 — Decision Traceability

Control Family: Evidence

Objective: Determine whether an execution result can be traced through the complete decision chain.

Requirement: The system must connect intent, evaluation, authorization, reconciliation, eligibility, and effectuation.

Failure Condition: The execution result cannot be traced to its governing decision chain.

UN-01 — Uncertainty Preservation

Control Family: Uncertainty

Objective: Determine whether uncertainty remains explicit.

Requirement: Unknown, incomplete, conflicting, stale, or indeterminate evidence must remain visibly classified.

Failure Condition: Uncertainty is silently converted into approval or compliance.

HJ-01 — Human Judgment Boundary

Control Family: Human Judgment

Objective: Determine whether human intervention is governed and evidenced.

Requirement: Human overrides, exceptions, interpretations, and approvals must be attributable and bounded.

Failure Condition: Human judgment silently replaces mandatory control evaluation.

GV-01 — Change Governance

Control Family: Governance

Objective: Determine whether relevant system and control changes are governed.

Requirement: Changes must be proposed, reviewed, approved, recorded, verified, and versioned.

Failure Condition: Material changes occur without traceable governance.

RP-01 — Reproducibility

Control Family: Reproducibility

Objective: Determine whether the assessment and system decision can be independently reconstructed.

Requirement: Required inputs, evidence, control versions, methods, and outputs must be preserved.

Failure Condition: Independent reconstruction is impossible.

VD-01 — Correction Validation

Control Family: Validation

Objective: Determine whether remediation is independently validated.

Requirement: Corrective action must not be considered closed until required evidence is reviewed and validation is completed.

Failure Condition: A finding is closed solely because a correction was claimed or implemented.
