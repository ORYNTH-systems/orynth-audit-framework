
02 — Audit Scope
1. Scope Principle

The audit scope must be explicitly declared before assessment begins.

No finding may exceed the declared system, organizational, temporal, evidentiary, or architectural boundary.

2. Assessable System Types

The framework may be applied to:

autonomous systems;
agentic systems;
distributed execution systems;
deferred execution systems;
financial settlement systems;
healthcare execution systems;
insurance claims systems;
policy-governed workflow systems;
orchestration platforms;
approval and authorization systems;
human-machine execution environments;
institutional decision and effectuation systems.
3. Minimum Architectural Boundary

The assessment must identify:

Intent Formation
Evaluation
Authorization
State Reconciliation
Execution Eligibility Determination
Effectuation
Post-Execution Evidence

Where one or more stages do not exist, the absence must be recorded as an architectural fact rather than silently inferred.

4. Organizational Boundary

The audit must identify:

system owner;
operational owner;
policy authority;
authorization authority;
execution authority;
audit authority;
evidence custodian;
remediation authority;
validation authority.
5. Temporal Boundary

The audit must define:

assessment start date;
assessment end date;
evidence collection period;
sampled execution period;
applicable system version;
applicable policy version;
applicable control version;
applicable infrastructure state.
6. Evidence Boundary

The audit must specify which evidence sources are admissible.

Potential sources include:

system logs;
authorization records;
policy records;
state snapshots;
dependency records;
execution traces;
event histories;
configuration records;
source code;
architecture documents;
test results;
incident records;
human review records;
change-control records;
cryptographic integrity records.
7. Excluded Scope

Unless expressly included, the framework does not determine:

legal compliance;
regulatory certification;
business profitability;
ethical acceptability;
product quality;
cybersecurity maturity as a whole;
organizational competence as a whole;
correctness of every underlying policy;
correctness of every authorization decision;
absence of all implementation defects.
8. Scope Constraints

The assessment must not:

infer controls from intention alone;
treat undocumented controls as verified controls;
treat inaccessible evidence as satisfactory evidence;
expand the assessment boundary after findings are generated without recording a scope revision;
conflate system design claims with operating evidence;
conflate test evidence with production evidence;
conflate policy existence with policy enforcement.
9. Scope Change Rule

Any scope change must record:

Scope Change ID
Previous Scope
Revised Scope
Reason
Authorizing Party
Date
Evidence Impact
Finding Impact
Validation Impact

