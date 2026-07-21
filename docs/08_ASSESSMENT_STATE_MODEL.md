
ORYNTH Audit Assessment State Model

Document ID: OAF-STATE-0001
Version: 1.0.0
Status: Constitutional Draft

Purpose

This document defines the constitutional lifecycle states of an ORYNTH audit assessment.

The Assessment State Model governs how an assessment enters, progresses through, exits, and may return to defined lifecycle states.

Assessment activity shall not be represented as complete unless the required state conditions are satisfied.

Canonical Assessment States

The canonical assessment lifecycle is:

PROPOSED
    ↓
INITIALIZED
    ↓
SCOPED
    ↓
CONFIGURED
    ↓
EVIDENCE_COLLECTION
    ↓
CONTROL_EVALUATION
    ↓
FINDINGS_DETERMINATION
    ↓
REMEDIATION
    ↓
VALIDATION
    ↓
CONFORMANCE_DETERMINATION
    ↓
REPRODUCIBILITY_REVIEW
    ↓
RELEASED
    ↓
ARCHIVED

Not every assessment must enter remediation, but every skipped conditional state shall be explicitly justified.

PROPOSED

An assessment is PROPOSED when an assessment need, subject, or request has been identified but constitutional initialization has not occurred.

Required conditions:

prospective subject identified;
provisional purpose recorded;
no assessment conclusions asserted.

Permitted transition:

PROPOSED → INITIALIZED
INITIALIZED

An assessment is INITIALIZED when it has received a unique assessment identity and governing workspace.

Required conditions:

Assessment Identifier assigned;
assessment owner recorded;
governing framework version recorded;
initial configuration created;
creation time preserved.

Permitted transition:

INITIALIZED → SCOPED
SCOPED

An assessment is SCOPED when its governed boundary has been explicitly defined.

Required conditions:

assessed system identified;
included components declared;
excluded components declared;
assessment period defined;
applicable architectural authority identified;
limitations recorded.

No evidence evaluation shall begin before scope is established.

Permitted transitions:

SCOPED → CONFIGURED
SCOPED → ARCHIVED
CONFIGURED

An assessment is CONFIGURED when the applicable profile, controls, evidence requirements, and evaluation methods have been selected.

Required conditions:

assessment profile selected;
control set established;
required evidence mapped;
evaluation methods assigned;
assessor authority recorded;
configuration validated.

Permitted transition:

CONFIGURED → EVIDENCE_COLLECTION
EVIDENCE_COLLECTION

An assessment is in EVIDENCE_COLLECTION while evidence is being identified, collected, registered, and reviewed for integrity and admissibility.

Required conditions:

evidence records use canonical identifiers;
provenance is preserved;
deficiencies are recorded;
admissibility remains explicit;
scope boundaries are enforced.

Permitted transitions:

EVIDENCE_COLLECTION → CONTROL_EVALUATION
EVIDENCE_COLLECTION → CONFIGURED

Return to CONFIGURED requires a documented scope or control-selection reason.

CONTROL_EVALUATION

An assessment is in CONTROL_EVALUATION when collected evidence is evaluated against applicable controls.

Required conditions:

each evaluation references a control;
each evaluation references evidence;
evaluator judgment is attributable;
uncertainty is preserved;
no outcome exceeds evidence.

Permitted transitions:

CONTROL_EVALUATION → FINDINGS_DETERMINATION
CONTROL_EVALUATION → EVIDENCE_COLLECTION
FINDINGS_DETERMINATION

An assessment is in FINDINGS_DETERMINATION when observed conditions and control evaluations are classified into governed findings and gaps.

Required conditions:

findings remain distinct from evidence;
findings remain distinct from remediation;
severity and status are explicit;
affected controls are traceable;
contradictory evidence is preserved.

Permitted transitions:

FINDINGS_DETERMINATION → REMEDIATION
FINDINGS_DETERMINATION → CONFORMANCE_DETERMINATION
FINDINGS_DETERMINATION → CONTROL_EVALUATION
REMEDIATION

An assessment is in REMEDIATION when governed corrective actions are assigned to confirmed gaps.

Required conditions:

each remediation action references a finding or gap;
responsible authority is identified;
required corrected state is defined;
completion criteria are explicit;
remediation does not erase original evidence.

Permitted transitions:

REMEDIATION → VALIDATION
REMEDIATION → ARCHIVED
VALIDATION

An assessment is in VALIDATION when remediation outcomes or corrected states are independently evaluated.

Required conditions:

validation references the remediation record;
validation method is declared;
new evidence is registered;
original and corrected states remain traceable;
validation outcome is explicit.

Permitted transitions:

VALIDATION → CONFORMANCE_DETERMINATION
VALIDATION → REMEDIATION
VALIDATION → EVIDENCE_COLLECTION
CONFORMANCE_DETERMINATION

An assessment is in CONFORMANCE_DETERMINATION when verified control outcomes are aggregated into a governed conclusion.

Canonical conformance outcomes are:

CONFORMANT
PARTIALLY_CONFORMANT
NON_CONFORMANT
NOT_ASSESSABLE

Required conditions:

applicable controls are accounted for;
unresolved evidence deficiencies are disclosed;
open findings are disclosed;
scope limitations are disclosed;
conclusion is traceable;
conclusion does not exceed evidence.

Permitted transitions:

CONFORMANCE_DETERMINATION → REPRODUCIBILITY_REVIEW
CONFORMANCE_DETERMINATION → EVIDENCE_COLLECTION
CONFORMANCE_DETERMINATION → CONTROL_EVALUATION
REPRODUCIBILITY_REVIEW

An assessment is in REPRODUCIBILITY_REVIEW when the assessment record is tested for independent reconstruction.

Required conditions:

assessment configuration preserved;
artifact manifest complete;
evidence references resolvable;
procedures and tool versions recorded;
calculations or transformations reproducible;
unresolved reconstruction failures disclosed.

Permitted transitions:

REPRODUCIBILITY_REVIEW → RELEASED
REPRODUCIBILITY_REVIEW → CONFORMANCE_DETERMINATION
RELEASED

An assessment is RELEASED when its report, conformance determination, and reproducibility package have passed the applicable release gate.

Required conditions:

release authority recorded;
released artifacts fixed by version or digest;
release date recorded;
release limitations disclosed;
historical assessment record preserved.

Permitted transitions:

RELEASED → ARCHIVED
RELEASED → INITIALIZED

A transition from RELEASED to INITIALIZED creates a new assessment or reassessment identity. It shall not rewrite the released assessment.

ARCHIVED

An assessment is ARCHIVED when active assessment activity has ended and the governed record has been preserved.

Required conditions:

archive reason recorded;
final lifecycle state preserved;
artifacts remain traceable;
retention requirements are applied;
no historical evidence is silently removed.

ARCHIVED is terminal for the assessment identity.

Suspended Assessment Status

Suspension is a lifecycle status, not a canonical lifecycle state.

An assessment may be marked SUSPENDED from any nonterminal state when progress cannot continue.

Suspension shall record:

reason;
suspending authority;
suspension time;
unresolved dependencies;
conditions for resumption.

Resumption returns the assessment to its prior canonical state.

Abandoned Assessment Status

Abandonment is a governed terminal disposition.

An assessment may be marked ABANDONED when continuation is no longer authorized or feasible.

Abandonment shall preserve:

last valid state;
reason;
authority;
incomplete artifacts;
unresolved findings;
known limitations.

An abandoned assessment shall not be represented as completed.

Transition Governance

Every state transition shall preserve:

prior state;
new state;
transition time;
transition authority;
transition rationale;
required evidence;
resulting artifacts.

Silent transitions are constitutionally prohibited.

State Completion

A state is complete only when all mandatory entry, activity, and exit conditions have been satisfied.

File creation alone does not establish state completion.

Script execution alone does not establish state completion.

A successful process exit code alone does not establish state completion.

Completion requires verified evidence.

Reassessment

A reassessment shall receive a new assessment identity or a formally governed revision identity.

A reassessment shall preserve traceability to:

the prior assessment;
prior findings;
prior remediation;
prior conformance;
changed scope;
changed evidence;
changed system state.
Constitutional Constraints

An assessment shall not:

enter evaluation before scope and configuration;
claim findings without traceable evaluation;
enter validation without a defined corrected state;
claim conformance before control accounting;
claim release before reproducibility review;
rewrite a released assessment;
conceal skipped states;
convert suspension or abandonment into completion.
Constitutional Invariant

Assessment state represents verified lifecycle position, not procedural intention.

No assessment may claim a state whose required conditions have not been demonstrated.
