
09 — Validation Procedure
1. Purpose

Validation determines whether remediation actually satisfies the original control requirement.

2. Independence

Validation must be performed by a person or function sufficiently independent from the correction implementation.

3. Validation Inputs

Validation requires:

original finding;
affected control;
required correction;
remediation record;
correction evidence;
revised system state;
applicable test method;
applicable execution samples.
4. Validation Steps
Step 1 — Confirm Identity

Confirm that the submitted correction corresponds to the correct:

finding;
control;
system;
component;
version;
environment.
Step 2 — Confirm Completeness

Determine whether all required correction elements were addressed.

Step 3 — Verify Evidence Integrity

Verify:

source;
timestamp;
version;
attribution;
hash where available;
collection method;
chain of custody.
Step 4 — Reperform Evaluation

Reapply the original control evaluation method.

Step 5 — Test Operating Effectiveness

Where applicable, test whether the correction operates under real or representative execution conditions.

Step 6 — Test Failure Behavior

Confirm that the system denies, suspends, escalates, or preserves uncertainty when mandatory eligibility conditions are not satisfied.

Step 7 — Evaluate Residual Risk

Record any remaining weakness, limitation, exception, or uncertainty.

Step 8 — Assign Validation Result
VALIDATED
PARTIALLY_VALIDATED
FAILED_VALIDATION
NOT_VALIDATABLE
5. Validation Evidence Record
Validation ID
Finding ID
Control ID
Validator
Validation Date
System Version
Evidence Reviewed
Method
Test Cases
Result
Residual Risk
Required Follow-Up
Closure Recommendation
6. Closure Recommendation
CLOSE
REOPEN
KEEP_OPEN
REMEDIATE_FURTHER
NOT_ASSESSABLE
7. Validation Failure

A failed validation must:

reopen or preserve the finding;
record the failure reason;
identify missing or ineffective correction elements;
define the next required action;
preserve the prior evidence chain.
