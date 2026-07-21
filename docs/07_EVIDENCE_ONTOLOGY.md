# ORYNTH Audit Evidence Ontology

**Document ID:** OAF-EVID-0001
**Version:** 1.0.0
**Status:** Constitutional Draft

---

# Purpose

This document defines the constitutional ontology of evidence within the ORYNTH Audit Framework.

Evidence is the governed basis from which control evaluations, findings, validation outcomes, and conformance determinations are produced.

No conclusion may exceed the admissible evidence available within the declared assessment boundary.

---

# Canonical Evidence Objects

The evidence ontology governs the following object classes:

1. Observation
2. Evidence Record
3. Source Artifact
4. Provenance Record
5. Evidence Relationship
6. Evidence Deficiency
7. Evidence Determination
8. Evidence Package

These classes are related but shall not be treated as interchangeable.

---

# Observation

An observation is a recorded condition, event, state, behavior, or artifact identified during an assessment.

An observation does not independently establish:

- control satisfaction;
- control failure;
- causation;
- conformance;
- non-conformance.

Observation precedes evaluation.

---

# Evidence Record

An evidence record is a governed representation of information admitted into an assessment.

Every evidence record shall define:

- Evidence Identifier
- Assessment Identifier
- Source Identifier
- Evidence Type
- Description
- Collection Method
- Collection Time
- Provenance
- Integrity State
- Admissibility State
- Related Control Identifiers
- Storage Reference

---

# Source Artifact

A source artifact is the original or authoritative object from which evidence is derived.

Source artifacts may include:

- configuration records;
- system logs;
- execution records;
- policy artifacts;
- authorization records;
- state snapshots;
- source code;
- test results;
- human attestations;
- generated reports.

A source artifact is not automatically admissible evidence.

---

# Provenance

Provenance preserves the origin, custody, transformation, and assessment use of evidence.

Evidence provenance shall identify:

- origin;
- creator or generating system;
- collection method;
- collection time;
- transformations;
- storage location;
- integrity verification;
- assessor handling;
- downstream use.

Evidence without sufficient provenance may remain observable while being inadmissible for conformance determination.

---

# Integrity States

Evidence integrity shall be represented explicitly.

Canonical integrity states are:

```text
VERIFIED
UNVERIFIED
TAMPERED
INDETERMINATE
NOT_APPLICABLE

Integrity state shall not be inferred from availability alone.

Admissibility States

Evidence admissibility shall be represented independently from evidence integrity.

Canonical admissibility states are:

ADMISSIBLE
CONDITIONALLY_ADMISSIBLE
INADMISSIBLE
INSUFFICIENT_EVIDENCE
NOT_ASSESSED

Verified integrity does not automatically establish admissibility.

Admissibility depends on relevance, provenance, scope, authority, and assessment requirements.

Evidence Relationships

Evidence may possess governed relationships including:

SUPPORTS
CONTRADICTS
CORROBORATES
DERIVES_FROM
SUPERSEDES
DUPLICATES
CONTEXTUALIZES
REQUIRES

Evidence relationships shall be explicit and traceable.

Missing Evidence

Missing evidence shall remain missing.

The absence of required evidence shall not be silently converted into:

control satisfaction;
control failure;
presumed compliance;
presumed non-compliance;
zero-value evidence.

Missing evidence may produce:

INSUFFICIENT_EVIDENCE
NOT_ASSESSABLE
INDETERMINATE

depending on the governing control and assessment boundary.

Uncertainty

Uncertainty is an evidence-bearing condition.

Uncertainty shall be preserved when:

source reliability is unresolved;
provenance is incomplete;
relevant system state is unavailable;
evidence conflicts;
reconstruction is incomplete;
temporal alignment cannot be verified.

Uncertainty shall not be converted into confidence through undocumented judgment.

Human Attestation

Human attestation may constitute evidence when:

the speaker possesses relevant authority or knowledge;
the statement is attributable;
the assessment context is preserved;
limitations are recorded;
corroboration requirements are satisfied.

Human attestation shall not automatically override contradictory system evidence.

Derived Evidence

Derived evidence is evidence produced through a documented transformation of one or more source artifacts.

Derived evidence shall preserve:

transformation logic;
source relationships;
tool or method version;
execution parameters;
reproducibility information.

Derived evidence without reconstructable transformation logic is constitutionally incomplete.

Evidence Deficiency

An evidence deficiency exists when required evidence is:

missing;
inaccessible;
corrupted;
unverifiable;
irrelevant;
outside scope;
insufficiently attributable;
temporally misaligned;
inconsistent with governing requirements.

Evidence deficiency shall be recorded independently from control outcome.

Evidence Package

An evidence package is the governed set of evidence records used to support an evaluation, finding, validation, or conformance determination.

Every evidence package shall define:

package identity;
assessment boundary;
included evidence;
excluded evidence;
collection period;
integrity summary;
admissibility summary;
unresolved deficiencies;
reproducibility references.
Constitutional Constraints

Evidence shall not be:

fabricated;
silently transformed;
detached from provenance;
used outside its declared scope;
represented as stronger than its verified state;
substituted for missing evidence without disclosure;
removed from historical assessment records without governed disposition.
Constitutional Invariant

Evidence precedes evaluation.

Evaluation precedes finding.

Finding precedes remediation.

Validation precedes revised conformance.

No conclusion may outrun its evidence.
