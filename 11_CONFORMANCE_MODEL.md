
11 — Conformance Model
1. Purpose

The conformance model translates assessed control results, findings, evidence sufficiency, scope limitations, and validation status into a bounded implementation classification.

2. Control Results

Each applicable control receives one result:

SATISFIED
PARTIALLY_SATISFIED
NOT_SATISFIED
NOT_ASSESSABLE
3. Framework Classifications
CONFORMANT

An implementation is conformant when:

all mandatory controls are satisfied;
no critical or high blocking findings remain open;
execution eligibility is distinct from authorization;
execution-time reconciliation is evidenced;
required eligibility conditions are evaluated;
evidence is sufficient for independent reconstruction;
material remediation is validated;
scope limitations do not prevent the conclusion.
PARTIALLY_CONFORMANT

An implementation is partially conformant when:

the core execution assurance boundary exists;
some controls are partially satisfied or limited;
no unresolved condition demonstrates systematic execution without eligibility;
remaining findings do not justify non-conformance;
evidence supports a bounded partial conclusion.
NON_CONFORMANT

An implementation is non-conformant when one or more of the following applies:

authorization is treated as permanently sufficient for execution;
execution-time reconciliation is absent;
eligibility determination is absent or materially ineffective;
mandatory eligibility conditions are not evaluated;
critical execution assurance controls fail;
ineligible execution is permitted;
evidence demonstrates systematic architectural violation;
blocking findings remain unresolved.
NOT_ASSESSABLE

An implementation is not assessable when:

evidence is materially insufficient;
the system boundary cannot be established;
execution events cannot be reconstructed;
relevant versions cannot be identified;
control applicability cannot be determined;
evidence integrity cannot be reasonably established;
scope restrictions prevent a defensible conclusion.
4. Mandatory Controls

The following controls are mandatory for full conformance:

EA-01
EA-02
EA-03
AU-01
PO-01
DE-01
TE-01
EN-01
EV-01
EV-02
UN-01
HJ-01
GV-01
RP-01
VD-01

A control may be declared not applicable only through documented justification and approval.

5. Precedence Rules
NOT_ASSESSABLE evidence condition
takes precedence over unsupported positive classification.

Critical architectural failure
takes precedence over aggregate scoring.

Open blocking finding
prevents CONFORMANT classification.

Accepted risk
does not convert a failed control into a satisfied control.
6. No Pure Percentage Rule

Conformance must not be determined solely by percentage.

A system satisfying fourteen controls while failing authorization and eligibility separation is non-conformant.

7. Classification Record
Classification ID
Assessment ID
System
System Version
Scope
Control Catalog Version
Satisfied Controls
Partially Satisfied Controls
Not Satisfied Controls
Not Assessable Controls
Critical Findings
High Findings
Blocking Findings
Scope Limitations
Classification
Rationale
Approver
Date
8. Classification Validity

A classification expires or requires reassessment when:

system architecture materially changes;
authorization logic changes;
eligibility logic changes;
governing policy materially changes;
authority structure changes;
critical dependencies change;
execution environment materially changes;
evidence controls change;
a material incident invalidates prior assumptions.
