# ORYNTH Audit Mathematics

**Document ID:** OAF-MATH-0001
**Version:** 1.0.0
**Status:** Constitutional Draft

---

# Purpose

This document defines the governed mathematical properties used by the ORYNTH Audit Framework.

The purpose of audit mathematics is not to manufacture certainty.

Its purpose is to represent, preserve, and evaluate:

- control coverage;
- evidence completeness;
- traceability completeness;
- dependency coverage;
- assessment completeness;
- reproducibility;
- admissibility;
- unresolved uncertainty.

No mathematical value may exceed the quality, scope, or admissibility of the evidence from which it is derived.

---

# Mathematical Domain

Let an assessment be represented as:

A

Let the applicable control set be:

C(A) = {c1, c2, ..., cn}

Let the admitted evidence set be:

E(A) = {e1, e2, ..., em}

Let the evaluation set be:

V(A) = {v1, v2, ..., vk}

Let the finding set be:

F(A) = {f1, f2, ..., fp}

Let the validation set be:

L(A) = {l1, l2, ..., lq}

Let the declared assessment boundary be:

B(A)

All measures defined in this document are valid only within the declared boundary:

Measure(A) ≡ Measure(A | B(A))

No measure may be generalized beyond the assessment boundary without a separately governed derivation.

# Constitutional Measurement Principles

Every audit measure shall preserve the following principles:

Scope precedes measurement.
Applicability precedes coverage.
Evidence admissibility precedes evidence use.
Traceability precedes aggregation.
Unknown remains distinct from zero.
Missing remains distinct from failure.
Failure remains distinct from non-assessability.
Weighted measures shall disclose their weighting authority.
Aggregate values shall preserve underlying distributions.
No scalar value may replace the complete assessment record.
# Control Applicability

Define an applicability function:

a(c, A) ∈ {1, 0, U}

where:

1 = applicable
0 = not applicable
U = applicability unresolved

The applicable control set is:

C_app(A) = {c ∈ C(A) | a(c, A) = 1}

Controls with unresolved applicability shall remain separately represented:

C_unresolved(A) = {c ∈ C(A) | a(c, A) = U}

Unresolved applicability shall not be silently excluded from the denominator of any completeness measure.

# Control Coverage

Control coverage measures the proportion of applicable controls for which a governed evaluation exists.

Let:

C_eval(A) = {c ∈ C_app(A) | a valid evaluation exists}

Then:

ControlCoverage(A) =
|C_eval(A)| / |C_app(A)|

provided:

|C_app(A)| > 0

If no applicable control set has been established, ControlCoverage is:

UNDEFINED

not zero.

Control coverage does not establish control satisfaction.

It establishes only whether applicable controls were evaluated.

# Control Outcome Function

For each evaluated control:

o(c, A) ∈ {
    SATISFIED,
    PARTIALLY_SATISFIED,
    NOT_SATISFIED,
    INSUFFICIENT_EVIDENCE,
    NOT_ASSESSABLE,
    NOT_APPLICABLE
}

Control outcome shall remain categorical.

A numeric representation may be used for analysis only when:

the mapping is explicitly declared;
the mapping does not replace the canonical outcome;
uncertainty and non-assessability remain distinguishable;
the aggregation method is reproducible.
# Evidence Requirement Set

For each applicable control c, define the required evidence set:

R_E(c) = {required evidence classes for c}

Define the admissibly satisfied evidence requirement set:

S_E(c, A) =
{
    r ∈ R_E(c)
    |
    admissible evidence satisfying r exists within B(A)
}
# Evidence Completeness

Evidence completeness for a control is:

EvidenceCompleteness(c, A) =
|S_E(c, A)| / |R_E(c)|

provided:

|R_E(c)| > 0

Assessment-level evidence completeness is:

EvidenceCompleteness(A) =
Σ |S_E(c, A)|
/
Σ |R_E(c)|

for all:

c ∈ C_app(A)

Evidence completeness measures satisfied evidence requirements.

It does not establish:

evidence integrity;
evidentiary sufficiency;
control satisfaction;
conformance.
# Evidence Integrity Function

For each evidence record e:

i(e) ∈ {
    VERIFIED,
    UNVERIFIED,
    TAMPERED,
    INDETERMINATE,
    NOT_APPLICABLE
}

A binary verified-integrity indicator may be defined as:

I_verified(e) =
1, when i(e) = VERIFIED
0, otherwise

The verified evidence integrity ratio is:

VerifiedIntegrityRatio(A) =
Σ I_verified(e)
/
|E(A)|

This ratio shall never be interpreted as an admissibility ratio.

# Evidence Admissibility Function

For each evidence record:

d(e, A) ∈ {
    ADMISSIBLE,
    CONDITIONALLY_ADMISSIBLE,
    INADMISSIBLE,
    INSUFFICIENT_EVIDENCE,
    NOT_ASSESSED
}

Define:

I_admissible(e, A) =
1, when d(e, A) = ADMISSIBLE
0, otherwise

Then:

AdmissibleEvidenceRatio(A) =
Σ I_admissible(e, A)
/
|E(A)|

Conditionally admissible evidence shall not be counted as fully admissible unless the governing conditions are satisfied and recorded.

# Traceability Relation

Let:

T

represent the governed traceability relation connecting:

Architecture
→ Requirement
→ Control
→ Evidence
→ Evaluation
→ Finding
→ Remediation
→ Validation
→ Conformance

For any governed artifact x, define:

Traceable(x) =
1, when all required lineage relationships are resolvable
0, when one or more required relationships are missing
U, when traceability cannot be determined
# Traceability Completeness

Let:

X_required(A)

be the set of artifacts requiring traceability.

Let:

X_traceable(A) =
{x ∈ X_required(A) | Traceable(x) = 1}

Then:

TraceabilityCompleteness(A) =
|X_traceable(A)|
/
|X_required(A)|

Artifacts with unresolved traceability shall remain explicitly represented and shall not be silently removed from the denominator.

# Dependency Coverage

For each control c, let:

D(c)

be the set of governing dependencies required for valid evaluation.

Let:

D_verified(c, A)

be the subset whose state has been verified within the assessment boundary.

Then:

DependencyCoverage(c, A) =
|D_verified(c, A)|
/
|D(c)|

Assessment-level dependency coverage is:

DependencyCoverage(A) =
Σ |D_verified(c, A)|
/
Σ |D(c)|

for all applicable controls.

A control evaluation shall not be treated as complete when a required governing dependency remains unresolved.

# Evaluation Completeness

Let:

V_complete(A)

be the set of evaluations satisfying all mandatory evaluation requirements, including:

applicable control reference;
admissible evidence reference;
evaluator attribution;
evaluation method;
outcome;
uncertainty state;
completion time;
traceability.

Then:

EvaluationCompleteness(A) =
|V_complete(A)|
/
|C_app(A)|

Evaluation completeness is distinct from control coverage.

A control may have an evaluation record while that evaluation remains constitutionally incomplete.

# Finding Completeness

Let:

F_required(A)

be the set of evaluated conditions requiring a finding under the governing findings classification.

Let:

F_complete(A)

be the set of findings satisfying all mandatory finding properties.

Then:

FindingCompleteness(A) =
|F_complete(A)|
/
|F_required(A)|

No finding completeness value may imply that all findings have been remediated.

# Remediation Coverage

Let:

F_remediable(A)

be the set of findings requiring remediation.

Let:

F_assigned(A)

be the subset with a governed remediation record.

Then:

RemediationCoverage(A) =
|F_assigned(A)|
/
|F_remediable(A)|

Remediation coverage measures assignment, not effectiveness.

# Validation Coverage

Let:

R_completed(A)

be the set of remediation actions represented as completed.

Let:

R_validated(A)

be the subset with a governed validation determination.

Then:

ValidationCoverage(A) =
|R_validated(A)|
/
|R_completed(A)|

A completed remediation without validation shall not alter conformance automatically.

# Reproducibility Completeness

Let:

P_required(A)

be the set of required reproducibility elements, including:

assessment configuration;
framework version;
applicable controls;
evidence references;
procedures;
tool versions;
transformation logic;
artifact manifest;
released outputs;
integrity values.

Let:

P_reconstructable(A)

be the subset independently reconstructable.

Then:

ReproducibilityCompleteness(A) =
|P_reconstructable(A)|
/
|P_required(A)|

A reproducibility value of 1 means required elements were reconstructable.

It does not prove that the original conclusion was correct.

# Assessment Completeness Vector

Assessment completeness shall be represented first as a vector:

CompletenessVector(A) = [
    ControlCoverage(A),
    EvidenceCompleteness(A),
    TraceabilityCompleteness(A),
    DependencyCoverage(A),
    EvaluationCompleteness(A),
    FindingCompleteness(A),
    RemediationCoverage(A),
    ValidationCoverage(A),
    ReproducibilityCompleteness(A)
]

The vector preserves dimensional differences that a single scalar would conceal.

# Aggregate Assessment Completeness

An aggregate completeness value may be calculated only when a declared weighting function exists.

Let:

w = [w1, w2, ..., wn]

where:

wi ≥ 0
Σ wi = 1

Then:

AggregateCompleteness(A) =
Σ wi × mi

where mi is a defined completeness dimension.

Every aggregate completeness value shall disclose:

included dimensions;
excluded dimensions;
weights;
weighting authority;
calculation version;
unresolved values.

If any required dimension is UNDEFINED, the aggregate shall be either:

UNDEFINED

or explicitly marked as conditional.

# Constitutional Admissibility

Define an assessment admissibility predicate:

Admissible(A) = TRUE

only when all mandatory admissibility conditions are satisfied.

These conditions include:

ScopeValid(A)
∧ ConfigurationValid(A)
∧ RequiredControlsEstablished(A)
∧ EvidenceGoverned(A)
∧ TraceabilitySufficient(A)
∧ EvaluationRequirementsSatisfied(A)
∧ ReproducibilityRequirementsSatisfied(A)

Failure of assessment admissibility does not automatically establish non-conformance.

It may establish:

NOT_ASSESSABLE
# Conformance Eligibility

An assessment is eligible for conformance determination only when:

ConformanceEligible(A) =
Admissible(A)
∧ ControlCoverage(A) = 1
∧ MandatoryTraceabilitySatisfied(A)
∧ MandatoryEvidenceRequirementsResolved(A)
∧ RequiredEvaluationsComplete(A)

A framework profile may define additional eligibility requirements.

Conformance eligibility establishes permission to determine conformance.

It does not determine the conformance outcome.

# Conformance Determination Function

Let the conformance determination be:

K(A) ∈ {
    CONFORMANT,
    PARTIALLY_CONFORMANT,
    NON_CONFORMANT,
    NOT_ASSESSABLE
}

The outcome shall derive from the canonical control outcomes and governing profile rules.

No universal arithmetic threshold shall be presumed.

A profile may define thresholds only when:

the threshold is constitutionally authorized;
control criticality is preserved;
mandatory controls cannot be masked by aggregate performance;
unresolved evidence is not treated as satisfaction;
the method is reproducible.
# Critical Control Constraint

Let:

C_critical(A) ⊆ C_app(A)

be the applicable critical control set.

Where a profile requires all critical controls to be satisfied:

CONFORMANT
⇒
∀c ∈ C_critical(A), o(c, A) = SATISFIED

A high aggregate score shall not override a failed mandatory or critical control.

# Uncertainty Representation

Let:

U(A)

be the set of unresolved assessment uncertainties.

Uncertainty density may be represented as:

UncertaintyDensity(A) =
|U(A)|
/
|X_uncertainty_relevant(A)|

where X_uncertainty_relevant(A) is the declared set of assessment objects capable of carrying uncertainty.

Uncertainty density shall not be represented as error probability unless a separate statistical model supports that interpretation.

# Unknown, Missing, and Zero

The following values are constitutionally distinct:

0
UNKNOWN
MISSING
NOT_APPLICABLE
UNDEFINED
INDETERMINATE

They shall not be treated as interchangeable.

Specifically:

MISSING ≠ 0
UNKNOWN ≠ FALSE
NOT_APPLICABLE ≠ SATISFIED
UNDEFINED ≠ FAILURE
INDETERMINATE ≠ PARTIALLY_SATISFIED
# Monotonicity Constraint

Adding admissible evidence may improve evidence completeness.

However, additional evidence may also:

contradict prior evidence;
invalidate an evaluation;
create a new finding;
reduce confidence;
change conformance.

Therefore:

MoreEvidence(A)

does not imply:

HigherConformance(A)

Audit mathematics shall preserve this non-monotonic property.

# Temporal Validity

Every measure shall possess an evaluation time:

t

Therefore:

Measure(A, t)

represents the assessment state at time t.

A prior conformance determination shall not be presumed valid after relevant system, policy, authority, dependency, or environmental state changes.

# Version Validity

Every calculated measure shall reference:

framework version;
profile version;
control catalog version;
schema version;
calculation method version.

Therefore:

Measure(A)

is constitutionally incomplete without its governing version context.

# Precision Constraint

No derived result may exceed the precision of its inputs.

Where inputs are categorical, uncertain, incomplete, or approximate, derived measures shall preserve those limitations.

Unjustified decimal precision is prohibited.

# Weighting Governance

Weights may be assigned only by an authorized profile, specification, or constitutional amendment.

Weights shall not be introduced solely to produce a preferred outcome.

Every weighting model shall define:

rationale;
authority;
applicable domain;
critical-control treatment;
sensitivity;
version;
verification method.
# Metric Non-Substitution

No metric defined in this document may substitute for:

source evidence;
control evaluation;
finding analysis;
human judgment disclosure;
validation evidence;
conformance rationale;
reproducibility artifacts.

Metrics summarize governed records.

They do not replace them.

# Minimum Release Measures

A released assessment shall report, at minimum:

ControlCoverage(A)
EvidenceCompleteness(A)
TraceabilityCompleteness(A)
EvaluationCompleteness(A)
ReproducibilityCompleteness(A)
|U(A)|
K(A)

Any omitted measure shall include a documented reason.

# Verification Requirements

Every implemented calculation shall be verified for:

denominator correctness;
applicability treatment;
missing-value treatment;
categorical preservation;
version traceability;
deterministic reproduction;
boundary enforcement;
critical-control protection;
uncertainty preservation.
# Constitutional Constraints

Audit mathematics shall not:

convert missing evidence into zero;
convert unknown into failure;
convert non-applicability into satisfaction;
conceal unresolved controls through aggregation;
override critical control outcomes;
imply certainty beyond evidence;
use undocumented weights;
generalize beyond scope;
detach results from calculation versions;
replace categorical determinations with unsupported scores.
# Constitutional Invariant

Audit mathematics shall preserve the structure of the assessment rather than compressing it into false certainty.

Every measure must remain traceable to its inputs, method, scope, authority, and limitations.

A number without constitutional context is not an audit determination.
