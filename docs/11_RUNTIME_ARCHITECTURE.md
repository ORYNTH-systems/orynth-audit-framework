# ORYNTH Runtime Architecture

**Document ID:** OAF-RUNTIME-0001
**Version:** 1.0.0
**Status:** Constitutional Draft

---

# Purpose

This document defines the constitutional runtime architecture of the ORYNTH Audit Framework.

The runtime architecture governs how audit operations are executed, constrained, verified, recorded, and released.

Runtime execution shall remain subordinate to:

- the constitutional specification;
- the canonical model;
- the control model;
- the evidence ontology;
- the assessment state model;
- audit mathematics;
- implementation-alignment requirements.

---

# Runtime Authority

Runtime authority derives from the constitutional architecture.

A script, function, command, process, configuration, or workflow does not possess independent constitutional authority.

Every runtime operation shall trace to:

- an authorized assessment;
- a valid lifecycle state;
- an applicable control or procedure;
- admissible inputs;
- an authorized transition;
- a defined output;
- a verification requirement.

---

# Runtime Boundary

The runtime boundary includes:

- assessment initialization;
- configuration loading;
- schema validation;
- control selection;
- evidence registration;
- control evaluation;
- findings generation;
- remediation registration;
- validation;
- conformance determination;
- reproducibility review;
- release preparation;
- archival processing.

The runtime boundary excludes:

- unauthorized reinterpretation of constitutional requirements;
- ungoverned modification of canonical objects;
- hidden state transitions;
- unsupported scoring;
- release outside constitutional gates.

---

# Runtime Domains

The runtime architecture contains the following domains:

1. Runtime entry
2. Configuration
3. Identity
4. State management
5. Control resolution
6. Evidence handling
7. Evaluation
8. Findings
9. Remediation
10. Validation
11. Conformance
12. Reproducibility
13. Release
14. Failure handling
15. Audit logging

Each domain shall remain independently traceable and verifiable.

---

# Runtime Entry

Runtime execution begins only when the following conditions are established:

- repository context is valid;
- assessment identity exists;
- framework version is known;
- assessment configuration is resolvable;
- current lifecycle state is known;
- requested operation is authorized;
- required dependencies are available.

An invocation that fails entry validation shall not modify governed assessment state.

---

# Configuration Runtime

Runtime configuration shall define:

- assessment identifier;
- assessment profile;
- applicable control catalog;
- schema versions;
- repository revision;
- execution environment;
- evidence locations;
- output locations;
- validation requirements;
- release requirements.

Configuration values shall be explicit.

Silent defaults are prohibited where they could alter:

- scope;
- applicability;
- lifecycle state;
- evidence requirements;
- control outcomes;
- conformance;
- release eligibility.

---

# Runtime Identity

Every runtime-generated governed object shall possess a stable identity.

Runtime identities shall be:

- unique within their governing domain;
- traceable to the generating assessment;
- preserved across serialization;
- preserved across validation;
- preserved across release;
- resistant to silent replacement.

Regeneration shall not silently create a new identity for an existing governed object.

---

# State Management

Runtime state management shall implement the canonical states defined in:

08_ASSESSMENT_STATE_MODEL.md

Every transition shall record:

- assessment identifier;
- prior state;
- requested state;
- resulting state;
- transition authority;
- transition time;
- transition rationale;
- required evidence;
- verification result.

A state transition shall not be accepted solely because a script completed successfully.

---

# Runtime Transition Eligibility

A transition is eligible only when:

- the current state permits the requested transition;
- required artifacts exist;
- required evidence is admissible;
- mandatory validation has passed;
- transition authority is present;
- unresolved blocking conditions are absent.

Transition eligibility shall remain distinct from transition execution.

---

# Control Resolution

The runtime shall resolve controls from the authorized control catalog.

Control resolution shall preserve:

- control identifier;
- catalog version;
- profile applicability;
- dependencies;
- evidence requirements;
- evaluation method;
- criticality;
- outcome rules.

Runtime processes shall not create undeclared controls during assessment execution.

---

# Evidence Runtime

Evidence runtime operations shall preserve:

- evidence identity;
- source identity;
- provenance;
- collection time;
- collection method;
- integrity state;
- admissibility state;
- transformation history;
- related controls;
- storage reference.

Evidence shall be registered before it is used in an evaluation.

Evidence modification shall create a governed revision or supersession relationship.

---

# Evaluation Runtime

Evaluation runtime shall bind:

- one or more applicable controls;
- admitted evidence;
- evaluation method;
- evaluator or execution authority;
- outcome;
- uncertainty;
- execution time;
- governing versions.

An evaluation without traceable evidence shall remain incomplete.

An automated evaluation shall disclose the executing function, parameters, and version.

---

# Findings Runtime

Findings shall be generated only from governed evaluations.

Every runtime-generated finding shall preserve:

- finding identity;
- assessment identity;
- affected control;
- evaluation reference;
- evidence references;
- classification;
- severity;
- status;
- rationale;
- creation time;
- responsible authority.

Findings shall not be inferred from file presence alone.

---

# Remediation Runtime

Remediation runtime shall preserve:

- remediation identity;
- originating finding;
- required corrected state;
- assigned authority;
- planned action;
- completion criteria;
- implementation evidence;
- status;
- timing.

A remediation marked complete shall not automatically be treated as validated.

---

# Validation Runtime

Validation runtime shall independently test the claimed corrected or completed state.

Validation shall preserve:

- validation identity;
- subject;
- governing requirement;
- method;
- input evidence;
- result;
- execution authority;
- execution time;
- limitations.

Validation failure shall not erase remediation history.

---

# Conformance Runtime

Conformance runtime shall operate only after conformance eligibility has been established.

The runtime shall preserve:

- applicable control accounting;
- critical-control treatment;
- unresolved findings;
- unresolved evidence deficiencies;
- scope limitations;
- assessment completeness measures;
- governing profile rules;
- conformance rationale.

A scalar score shall not independently determine conformance unless constitutionally authorized.

---

# Reproducibility Runtime

Reproducibility runtime shall verify that the assessment can be reconstructed from preserved artifacts.

Reconstruction shall include:

- configuration;
- source revision;
- framework version;
- control catalog;
- schemas;
- evidence references;
- procedures;
- runtime parameters;
- generated outputs;
- validation results;
- digests.

Reproducibility failure shall block release when reproducibility is mandatory.

---

# Release Runtime

Release runtime shall execute only after all mandatory release gates pass.

Release generation shall preserve:

- release identifier;
- assessment identifier;
- constitutional version;
- repository revision;
- artifact manifest;
- file digests;
- validation summary;
- reproducibility result;
- release authority;
- release time;
- known limitations.

Release output shall be immutable by version.

---

# Runtime Failure Domains

Canonical runtime failure domains include:

- invalid repository context;
- missing configuration;
- invalid schema;
- unresolved identity;
- prohibited state transition;
- missing evidence;
- inadmissible evidence;
- evaluation failure;
- dependency failure;
- mathematical validation failure;
- traceability failure;
- reproducibility failure;
- release-gate failure;
- unexpected execution failure.

Failure domains shall remain distinguishable.

---

# Failure Handling

Runtime failure handling shall:

- stop unsafe progression;
- preserve the last valid state;
- record the failed operation;
- record available evidence;
- preserve generated diagnostics;
- identify blocking conditions;
- avoid partial silent completion;
- permit governed recovery.

Failure shall not be rewritten as success.

---

# Transactional Runtime Behavior

Where a runtime operation modifies multiple governed artifacts, the operation shall behave transactionally where practicable.

A failed operation shall not leave the assessment in an ambiguously partial state.

When rollback is impossible, the runtime shall record:

- completed modifications;
- incomplete modifications;
- failure point;
- recovery requirements;
- resulting assessment status.

---

# Determinism

Runtime operations expected to be deterministic shall produce equivalent governed results from equivalent inputs, versions, configurations, and execution parameters.

Nondeterministic behavior shall be:

- explicitly identified;
- bounded;
- recorded;
- reproducible where possible;
- excluded from unsupported conformance claims.

---

# Idempotence

Operations designated as idempotent shall not create duplicate governed artifacts or conflicting states when executed repeatedly with equivalent inputs.

Idempotence shall be verified for:

- initialization checks;
- schema validation;
- register loading;
- manifest generation;
- digest generation;
- release verification.

---

# Runtime Logging

Runtime logging shall preserve sufficient information to reconstruct material execution behavior.

Logs shall record:

- operation;
- assessment;
- executing authority;
- start time;
- end time;
- input references;
- output references;
- state transition;
- validation result;
- errors;
- warnings.

Logs shall not substitute for canonical registers.

---

# Runtime Security

Runtime execution shall protect:

- repository integrity;
- assessment boundaries;
- evidence integrity;
- configuration integrity;
- register integrity;
- release integrity;
- authority boundaries.

Runtime processes shall not execute untrusted content as code without explicit authorization and containment.

---

# Runtime Extension Governance

A new runtime component shall define:

- constitutional authority;
- governed responsibility;
- inputs;
- outputs;
- dependencies;
- state effects;
- failure behavior;
- verification method;
- release impact.

An extension without constitutional traceability shall not enter the canonical runtime.

---

# Runtime Verification Requirements

Runtime verification shall test:

- entry conditions;
- configuration completeness;
- identity preservation;
- transition eligibility;
- transition recording;
- control resolution;
- evidence registration;
- evaluation traceability;
- finding generation;
- remediation separation;
- validation independence;
- conformance eligibility;
- reproducibility;
- release gates;
- failure preservation;
- deterministic behavior;
- idempotent behavior.

---

# Constitutional Constraints

The runtime shall not:

- exceed constitutional authority;
- create silent defaults;
- execute prohibited transitions;
- use unregistered evidence;
- collapse evaluation into finding;
- collapse remediation into validation;
- determine conformance before eligibility;
- conceal execution failure;
- bypass reproducibility review;
- bypass release gates;
- overwrite released assessment history.

---

# Constitutional Invariant

Runtime success is not defined by command completion alone.

Runtime success requires constitutionally valid execution, preserved evidence, valid state transition, verified outputs, and complete traceability.

No runtime operation may claim an outcome that its governed execution record cannot demonstrate.
