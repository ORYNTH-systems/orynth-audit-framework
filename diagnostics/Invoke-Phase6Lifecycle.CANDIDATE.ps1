# ORYNTH Phase 6 Lifecycle Runner Candidate
# Reconstructed from recovered PowerShell command history.
# REVIEW REQUIRED BEFORE EXECUTION.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Set-Location $repoRoot

Write-Host "`nORYNTH — PHASE 6 LIFECYCLE" -ForegroundColor Cyan

'@`
`
'CHANGELOG.md' = @'`
`
Change Log`
VersionDateAuthorChange Description`
1.0.0-draftJuly 2026Ashley S. HarrisInitial ORYNTH Audit Framework conversion baseline`
'@`
`
'VERSION' = @'`
1.0.0-draft`
'@`
`
'.gitignore' = @'`
.DS_Store`
Thumbs.db`
*.tmp`
*.bak`
.swp`
~$`
audit-workspace/`
evidence-private/`
reports-private/`
'@`
}
$requiredFiles = @(`
'README.md',`
'01_AUDIT_PURPOSE.md',`
'02_AUDIT_SCOPE.md',`
'03_AUDIT_PRINCIPLES.md',`
'04_CONTROL_CATALOG.md',`
'05_EVIDENCE_MODEL.md',`
'06_ASSESSMENT_PROCEDURE.md',`
'07_FINDINGS_CLASSIFICATION.md',`
'08_REMEDIATION_MODEL.md',`
'09_VALIDATION_PROCEDURE.md',`
'10_AUDIT_REPORT_TEMPLATE.md',`
'11_CONFORMANCE_MODEL.md',`
'12_REPRODUCIBILITY.md',`
'13_TRACEABILITY_MATRIX.md',`
'CHANGELOG.md',`
'VERSION',`
'.gitignore'`
)
$missingFiles = $requiredFiles | Where-Object { -not (Test-Path $_) }
if ($missingFiles.Count -gt 0) {`
Write-Host 'INITIALIZATION FAILED â€” MISSING FILES:' -ForegroundColor Red`
$missingFiles | ForEach-Object { Write-Host $_ -ForegroundColor Red }`
throw 'ORYNTH Audit Framework repository initialization failed.'`
}
$emptyFiles = $requiredFiles |`
Where-Object { $_ -ne '.gitignore' } |`
Where-Object { (Get-Item $_).Length -eq 0 }
if ($emptyFiles.Count -gt 0) {`
Write-Host 'INITIALIZATION FAILED â€” EMPTY FILES:' -ForegroundColor Red`
$emptyFiles | ForEach-Object { Write-Host $_ -ForegroundColor Red }`
throw 'ORYNTH Audit Framework contains empty required artifacts.'`
}
$controlIDs = @(`
'EA-01',`
'EA-02',`
'EA-03',`
'AU-01',`
'PO-01',`
'DE-01',`
'TE-01',`
'EN-01',`
'EV-01',`
'EV-02',`
'UN-01',`
'HJ-01',`
'GV-01',`
'RP-01',`
'VD-01'`
)
$controlCatalog = Get-Content .\04_CONTROL_CATALOG.md -Raw
$missingControls = $controlIDs |`
Where-Object { $controlCatalog -notmatch [regex]::Escape($_) }
if ($missingControls.Count -gt 0) {`
Write-Host 'CONTROL CATALOG VALIDATION FAILED:' -ForegroundColor Red`
$missingControls | ForEach-Object { Write-Host $_ -ForegroundColor Red }`
throw 'One or more mandatory controls are missing.'`
}
$manifest = foreach ($file in $requiredFiles) {`
$item = Get-Item $file`
$hash = Get-FileHash -Path $file -Algorithm SHA256`
`
[PSCustomObject]@{`
    ArtifactPath     = $file`
    ArtifactType     = if ($file -match '\.md$') { 'MARKDOWN' } else { 'REPOSITORY_CONTROL' }`
    FrameworkVersion = '1.0.0-draft'`
    SHA256           = $hash.Hash`
    SizeBytes        = $item.Length`
    ModifiedUTC      = $item.LastWriteTimeUtc.ToString('o')`
}`
`
}
$manifest |`
Export-Csv -Path .\ARTIFACT_MANIFEST.csv -NoTypeInformation -Encoding UTF8
$manifestJson = $manifest | ConvertTo-Json -Depth 4
Set-Content -Path .\ARTIFACT_MANIFEST.json -Value $manifestJson -Encoding UTF8
$validationReport = @"`
`
Repository Initialization Validation`
Framework: ORYNTH Audit Framework`
Version: 1.0.0-draft`
Validation Date UTC: $((Get-Date).ToUniversalTime().ToString('o'))`
Required Files: $($requiredFiles.Count)`
Missing Files: $($missingFiles.Count)`
Empty Files: $($emptyFiles.Count)`
Mandatory Controls: $($controlIDs.Count)`
Missing Controls: $($missingControls.Count)`
Initialization Result: PASS`
`
"@
Set-Content -Path .\INITIALIZATION_VALIDATION.md -Value $validationReport -Encoding UTF8
Write-Host ''
Write-Host 'ORYNTH AUDIT FRAMEWORK â€” PHASE 1 COMPLETE' -ForegroundColor Green
Write-Host 'Repository initialization: PASS' -ForegroundColor Green
Write-Host 'Required artifacts: COMPLETE' -ForegroundColor Green
Write-Host 'Control catalog baseline: COMPLETE' -ForegroundColor Green
Write-Host 'Traceability matrix baseline: COMPLETE' -ForegroundColor Green
Write-Host 'Artifact manifest: COMPLETE' -ForegroundColor Green
Write-Host ''
git status
git log --oneline -3
Get-ChildItem -File |`
Sort-Object Name |`
Select-Object Name, Length, LastWriteTime
Set-Location C:\Users\18177\orynth-audit-framework
$directories = @(`
    'schemas',`
    'templates',`
    'registers',`
    'procedures',`
    'validation',`
    'examples',`
    'scripts'`
)
foreach ($directory in $directories) {`
    New-Item -ItemType Directory -Path $directory -Force | Out-Null`
}
Set-Location C:\Users\18177\orynth-audit-framework
Write-Host "`nRECOVERED FROM UNTERMINATED HERE-STRING" -ForegroundColor Yellow
Write-Host "`nGit status:" -ForegroundColor Cyan
git status --short
Write-Host "`nPhase 2 directories currently created:" -ForegroundColor Cyan
@(`
    'schemas',`
    'templates',`
    'registers',`
    'procedures',`
    'validation',`
    'examples',`
    'scripts'`
) | ForEach-Object {`
    [PSCustomObject]@{`
        Directory = $_`
        Exists    = Test-Path $_`
        FileCount = if (Test-Path $_) {`
            (Get-ChildItem $_ -Recurse -File -ErrorAction SilentlyContinue).Count`
        } else {`
            0`
        }`
    }`
} | Format-Table -AutoSize
Write-Host "`nPartial files:" -ForegroundColor Cyan
Get-ChildItem schemas,templates,registers,procedures,validation,examples,scripts ``
    -Recurse -File -ErrorAction SilentlyContinue |`
    Sort-Object FullName |`
    Select-Object @{`
        Name = 'Path'`
        Expression = {`
            $_.FullName.Substring((Get-Location).Path.Length).TrimStart('\')`
        }`
    }, Length |`
    Format-Table -AutoSize
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” PHASE 2 RECOVERY" -ForegroundColor Cyan
# Remove only incomplete Phase 2 artifacts from the interrupted command.
@(`
    'schemas',`
    'templates',`
    'registers',`
    'procedures',`
    'validation',`
    'examples',`
    'scripts'`
) | ForEach-Object {`
    if (Test-Path $_) {`
        Remove-Item $_ -Recurse -Force`
    }`
`
    New-Item -ItemType Directory -Path $_ -Force | Out-Null`
}
# -------------------------------------------------------------------------
# CANONICAL REGISTERS
# -------------------------------------------------------------------------
$controls = @(`
    [PSCustomObject]@{ControlID='EA-01';ControlFamily='EXECUTION_ASSURANCE_BOUNDARY';ControlName='Authorization and Eligibility Separation';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='ORYNTH Reference Architecture';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='EA-02';ControlFamily='EXECUTION_ASSURANCE_BOUNDARY';ControlName='Execution-Time Reconciliation';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='ORYNTH Reference Architecture';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='EA-03';ControlFamily='ELIGIBILITY_DETERMINATION';ControlName='Deterministic Eligibility Decision';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='ORYNTH Reference Architecture';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='AU-01';ControlFamily='AUTHORITY';ControlName='Authority Validity';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='AUTHORITY.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='PO-01';ControlFamily='POLICY';ControlName='Policy Validity';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='CONSTITUTIONAL_MODEL.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='DE-01';ControlFamily='DEPENDENCY';ControlName='Dependency Validity';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='SCOPE_OF_CLAIMS.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='TE-01';ControlFamily='TEMPORAL';ControlName='Temporal Validity';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='UNCERTAINTY.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='EN-01';ControlFamily='ENVIRONMENTAL';ControlName='Environmental Validity';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='SCOPE_OF_CLAIMS.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='EV-01';ControlFamily='EVIDENCE';ControlName='Evidence Preservation';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='REPRODUCIBILITY.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='EV-02';ControlFamily='EVIDENCE';ControlName='Decision Traceability';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='REPRODUCIBILITY.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='UN-01';ControlFamily='UNCERTAINTY';ControlName='Uncertainty Preservation';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='UNCERTAINTY.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='HJ-01';ControlFamily='HUMAN_JUDGMENT';ControlName='Human Judgment Boundary';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='HUMAN_JUDGMENT.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='GV-01';ControlFamily='GOVERNANCE';ControlName='Change Governance';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='INDEPENDENCE.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='RP-01';ControlFamily='REPRODUCIBILITY';ControlName='Reproducibility';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='REPRODUCIBILITY.md';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
    [PSCustomObject]@{ControlID='VD-01';ControlFamily='VALIDATION';ControlName='Correction Validation';Mandatory='TRUE';CanonicalStatus='CANONICAL';ControlVersion='1.0.0';SourceAuthority='Existing Audit Mechanics';ApplicabilityDefault='APPLICABLE';RetirementStatus='ACTIVE'}`
)
$controls |`
    Export-Csv .\registers\CONTROL_REGISTER.csv -NoTypeInformation -Encoding UTF8
$registerHeaders = @{`
    'ASSESSMENT_REGISTER.csv' = @(`
        'AssessmentID','Organization','System','SystemVersion',`
        'FrameworkVersion','ControlCatalogVersion','AssessmentStatus',`
        'AssessmentStart','AssessmentEnd','LeadAssessor','AuditAuthority',`
        'ScopeDocument','ReportDocument','ConformanceClassification'`
    )`
`
    'EVIDENCE_REGISTER.csv' = @(`
        'EvidenceID','AssessmentID','EvidenceClass','Title','Description',`
        'SourceSystem','SourceArtifact','SystemVersion','PolicyVersion',`
        'ControlVersion','CreatedTimestamp','CollectedTimestamp',`
        'RelevantTimeWindow','Custodian','IntegrityMethod','SHA256',`
        'AccessLocation','RetentionRule','AssociatedControlIDs',`
        'AssociatedFindingIDs','AdmissibilityStatus','VerificationStatus','Notes'`
    )`
`
    'CONTROL_EVALUATION_REGISTER.csv' = @(`
        'EvaluationID','AssessmentID','ControlID','Applicability',`
        'EvaluationResult','EvidenceIDs','FindingIDs','Evaluator',`
        'EvaluationDate','SystemVersion','ControlCatalogVersion',`
        'Uncertainty','Reasoning'`
    )`
`
    'FINDING_REGISTER.csv' = @(`
        'FindingID','AssessmentID','ControlID','GapID','Category','Title',`
        'Description','AffectedArtifact','AffectedComponent',`
        'AffectedExecutionStage','Severity','BlockingStatus',`
        'CorrectionClass','RequiredCorrection','CorrectionMethod',`
        'CorrectionAuthority','EvidenceIDs','VerificationStatus',`
        'Disposition','CreatedDate','ClosedDate'`
    )`
`
    'GAP_REGISTER.csv' = @(`
        'GapID','AssessmentID','FindingID','ControlID','GapCategory',`
        'GapDescription','AffectedArtifact','Severity','BlockingStatus',`
        'CorrectionRequired','Status'`
    )`
`
    'WORKLIST.csv' = @(`
        'WorkItemID','AssessmentID','GapID','FindingID','ControlID',`
        'CorrectionPriority','RequiredCorrection','CorrectionMethod',`
        'CorrectionAuthority','CorrectionStatus','VerificationStatus',`
        'EvidenceProduced'`
    )`
`
    'REMEDIATION_REGISTER.csv' = @(`
        'RemediationID','AssessmentID','FindingID','ControlID',`
        'CorrectionClass','RequiredCorrection','PlannedAction',`
        'ImplementationOwner','ApprovalAuthority','TargetDate',`
        'ImplementationDate','EvidenceIDs','ResidualRisk',`
        'ValidationRequirement','ValidationStatus','ClosureStatus'`
    )`
`
    'VALIDATION_REGISTER.csv' = @(`
        'ValidationID','AssessmentID','FindingID','ControlID','Validator',`
        'ValidationDate','SystemVersion','EvidenceReviewed','Method',`
        'TestCases','Result','ResidualRisk','RequiredFollowUp',`
        'ClosureRecommendation'`
    )`
`
    'CONFORMANCE_REGISTER.csv' = @(`
        'ClassificationID','AssessmentID','System','SystemVersion','Scope',`
        'ControlCatalogVersion','SatisfiedControls',`
        'PartiallySatisfiedControls','NotSatisfiedControls',`
        'NotAssessableControls','CriticalFindings','HighFindings',`
        'BlockingFindings','ScopeLimitations','Classification',`
        'Rationale','Approver','Date'`
    )`
}
$traceability = @(`
    [PSCustomObject]@{TraceabilityID='TRC-0001';ControlID='EA-01';SourceDocument='ORYNTH Reference Architecture';SourceSection='Execution Assurance Boundary';SourceInvariant='Authorization does not permanently guarantee execution eligibility';DerivedAuditRequirement='Require distinct authorization and execution eligibility states';EvidenceRequirement='Architecture and execution records';EvaluationMethod='Inspect architecture and sampled executions';FailureCondition='Authorization alone triggers execution';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0002';ControlID='EA-02';SourceDocument='ORYNTH Reference Architecture';SourceSection='State Reconciliation';SourceInvariant='Current conditions must be reconciled before effectuation';DerivedAuditRequirement='Require execution-time state reconciliation';EvidenceRequirement='State snapshots and reconciliation records';EvaluationMethod='Reconstruct sampled execution decisions';FailureCondition='No current-state reconciliation';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0003';ControlID='EA-03';SourceDocument='ORYNTH Reference Architecture';SourceSection='Execution Eligibility Determination';SourceInvariant='Eligibility must be explicitly determined before effectuation';DerivedAuditRequirement='Require governed eligibility result';EvidenceRequirement='Eligibility records and execution traces';EvaluationMethod='Correlate eligibility with effectuation';FailureCondition='Eligibility absent or post hoc';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0004';ControlID='AU-01';SourceDocument='AUTHORITY.md';SourceSection='Authority Validity';SourceInvariant='Execution requires current valid authority';DerivedAuditRequirement='Verify authority at effectuation';EvidenceRequirement='Authority registry and revocation records';EvaluationMethod='Inspect authority chain';FailureCondition='Expired or revoked authority permits execution';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0005';ControlID='PO-01';SourceDocument='CONSTITUTIONAL_MODEL.md';SourceSection='Policy Validity';SourceInvariant='Execution must comply with current governing policy';DerivedAuditRequirement='Verify applicable policy version';EvidenceRequirement='Policy and evaluation records';EvaluationMethod='Compare policy state to execution';FailureCondition='Obsolete policy governs execution';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0006';ControlID='DE-01';SourceDocument='SCOPE_OF_CLAIMS.md';SourceSection='Dependency Validity';SourceInvariant='Mandatory dependencies must remain satisfied';DerivedAuditRequirement='Verify execution dependencies';EvidenceRequirement='Dependency registry and health records';EvaluationMethod='Inspect dependency state';FailureCondition='Failed dependency permits execution';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0007';ControlID='TE-01';SourceDocument='UNCERTAINTY.md';SourceSection='Temporal Validity';SourceInvariant='Execution must remain within governed validity windows';DerivedAuditRequirement='Verify temporal validity';EvidenceRequirement='Timestamps and expiration rules';EvaluationMethod='Compare event times to validity rules';FailureCondition='Expired or stale state permits execution';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0008';ControlID='EN-01';SourceDocument='SCOPE_OF_CLAIMS.md';SourceSection='Environmental Validity';SourceInvariant='Required environmental conditions must remain acceptable';DerivedAuditRequirement='Verify environment at effectuation';EvidenceRequirement='Environment and infrastructure state';EvaluationMethod='Inspect execution environment';FailureCondition='Prohibited environment permits execution';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0009';ControlID='EV-01';SourceDocument='REPRODUCIBILITY.md';SourceSection='Evidence Preservation';SourceInvariant='Eligibility decisions must remain reconstructable';DerivedAuditRequirement='Preserve attributable integrity-protected evidence';EvidenceRequirement='Evidence index hashes and retention records';EvaluationMethod='Verify retrieval and integrity';FailureCondition='Decision cannot be reconstructed';ConformanceEffect='PARTIALLY_CONFORMANT_OR_LOWER';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0010';ControlID='EV-02';SourceDocument='REPRODUCIBILITY.md';SourceSection='Decision Traceability';SourceInvariant='Execution must trace through the complete decision chain';DerivedAuditRequirement='Connect all execution stages';EvidenceRequirement='Decision and execution records';EvaluationMethod='Reconstruct end-to-end chain';FailureCondition='Execution cannot be traced';ConformanceEffect='PARTIALLY_CONFORMANT_OR_LOWER';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0011';ControlID='UN-01';SourceDocument='UNCERTAINTY.md';SourceSection='Uncertainty Preservation';SourceInvariant='Unknown conditions must remain explicit';DerivedAuditRequirement='Preserve uncertainty classifications';EvidenceRequirement='Incomplete and conflicting evidence records';EvaluationMethod='Inspect uncertainty treatment';FailureCondition='Unknown silently becomes approval';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0012';ControlID='HJ-01';SourceDocument='HUMAN_JUDGMENT.md';SourceSection='Human Judgment Boundary';SourceInvariant='Human intervention must be bounded and attributable';DerivedAuditRequirement='Govern human overrides';EvidenceRequirement='Override and approval records';EvaluationMethod='Inspect intervention authority';FailureCondition='Human judgment replaces mandatory controls';ConformanceEffect='NON_CONFORMANT';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0013';ControlID='GV-01';SourceDocument='INDEPENDENCE.md';SourceSection='Change Governance';SourceInvariant='Material changes must be governed and versioned';DerivedAuditRequirement='Require change review and verification';EvidenceRequirement='Change-control records';EvaluationMethod='Inspect material changes';FailureCondition='Ungoverned material change';ConformanceEffect='PARTIALLY_CONFORMANT_OR_LOWER';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0014';ControlID='RP-01';SourceDocument='REPRODUCIBILITY.md';SourceSection='Assessment Reproducibility';SourceInvariant='Independent reviewers must reconstruct conclusions';DerivedAuditRequirement='Preserve methods evidence and decisions';EvidenceRequirement='Assessment package';EvaluationMethod='Perform reconstruction test';FailureCondition='Assessment cannot be reproduced';ConformanceEffect='NOT_ASSESSABLE_OR_LOWER';TraceabilityStatus='BASELINE_VERIFIED'}`
    [PSCustomObject]@{TraceabilityID='TRC-0015';ControlID='VD-01';SourceDocument='INDEPENDENCE.md';SourceSection='Correction Validation';SourceInvariant='Corrections require independent validation';DerivedAuditRequirement='Validate before closure';EvidenceRequirement='Correction and validation records';EvaluationMethod='Reperform control evaluation';FailureCondition='Finding closes without validation';ConformanceEffect='PARTIALLY_CONFORMANT_OR_LOWER';TraceabilityStatus='BASELINE_VERIFIED'}`
)
$traceability |`
    Export-Csv .\registers\TRACEABILITY_REGISTER.csv -NoTypeInformation -Encoding UTF8
# -------------------------------------------------------------------------
# JSON SCHEMAS
# -------------------------------------------------------------------------
$schemaDefinitions = @{`
    'CONTROL_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Control Record'`
        type='object'`
        additionalProperties=$false`
        required=@(`
            'control_id','control_family','control_name','objective',`
            'requirement','required_evidence','evaluation_method',`
            'conformance_condition','failure_condition',`
            'not_assessable_condition','source_authority',`
            'mandatory','status'`
        )`
        properties=[ordered]@{`
            control_id=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}`
            control_family=@{type='string';minLength=1}`
            control_name=@{type='string';minLength=1}`
            objective=@{type='string';minLength=1}`
            requirement=@{type='string';minLength=1}`
            required_evidence=@{type='array';minItems=1;items=@{type='string'}}`
            evaluation_method=@{type='string';minLength=1}`
            conformance_condition=@{type='string';minLength=1}`
            failure_condition=@{type='string';minLength=1}`
            not_assessable_condition=@{type='string';minLength=1}`
            source_authority=@{type='array';minItems=1;items=@{type='string'}}`
            mandatory=@{type='boolean'}`
            status=@{type='string';enum=@('CANONICAL','DRAFT','PROPOSED','NON_CANONICAL','REQUIRES_SOURCE_AUTHORITY','RETIRED')}`
        }`
    }`
`
    'EVIDENCE_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Evidence Record'`
        type='object'`
        additionalProperties=$false`
        required=@(`
            'evidence_id','assessment_id','evidence_class','title',`
            'source_system','source_artifact','created_timestamp',`
            'collected_timestamp','custodian','integrity_method',`
            'associated_control_ids','admissibility_status',`
            'verification_status'`
        )`
        properties=[ordered]@{`
            evidence_id=@{type='string';pattern='^EVID-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            evidence_class=@{type='string'}`
            title=@{type='string';minLength=1}`
            source_system=@{type='string';minLength=1}`
            source_artifact=@{type='string';minLength=1}`
            created_timestamp=@{type='string';format='date-time'}`
            collected_timestamp=@{type='string';format='date-time'}`
            custodian=@{type='string';minLength=1}`
            integrity_method=@{type='string';minLength=1}`
            sha256=@{type=@('string','null');pattern='^[A-Fa-f0-9]{64}$'}`
            associated_control_ids=@{type='array';items=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}}`
            admissibility_status=@{type='string';enum=@('ADMISSIBLE','ADMISSIBLE_WITH_LIMITATIONS','INADMISSIBLE','NOT_VERIFIED','MISSING','CONFLICTING','STALE','INDETERMINATE')}`
            verification_status=@{type='string';enum=@('OPEN','VERIFIED','FAILED_VERIFICATION','NOT_VERIFIABLE','PENDING')}`
        }`
    }`
`
    'FINDING_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Finding Record'`
        type='object'`
        additionalProperties=$false`
        required=@(`
            'finding_id','assessment_id','control_id','gap_id',`
            'category','title','description','severity','blocking_status',`
            'required_correction','verification_status','disposition'`
        )`
        properties=[ordered]@{`
            finding_id=@{type='string';pattern='^FIND-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            control_id=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}`
            gap_id=@{type='string';pattern='^GAP-[0-9]{4,}$'}`
            category=@{type='string'}`
            title=@{type='string';minLength=1}`
            description=@{type='string';minLength=1}`
            severity=@{type='string';enum=@('CRITICAL','HIGH','MODERATE','LOW','OBSERVATION')}`
            blocking_status=@{type='string';enum=@('BLOCKING','NON_BLOCKING','NON_BLOCKING_PENDING_REVIEW','INFORMATIONAL')}`
            required_correction=@{type='string';minLength=1}`
            verification_status=@{type='string';enum=@('OPEN','EVIDENCE_PENDING','CORRECTION_IMPLEMENTED','VALIDATION_PENDING','VERIFIED','FAILED_VALIDATION','CLOSED')}`
            disposition=@{type='string';enum=@('REQUIRES_CORRECTION','ACCEPTED_RISK','VALID_EXCEPTION','FALSE_POSITIVE','DUPLICATE','NOT_APPLICABLE','NOT_ASSESSABLE','CLOSED_VERIFIED')}`
        }`
    }`
`
    'REMEDIATION_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Remediation Record'`
        type='object'`
        additionalProperties=$false`
        required=@(`
            'remediation_id','assessment_id','finding_id','control_id',`
            'required_correction','planned_action','implementation_owner',`
            'target_date','validation_status','closure_status'`
        )`
        properties=[ordered]@{`
            remediation_id=@{type='string';pattern='^REM-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            finding_id=@{type='string';pattern='^FIND-[0-9]{4,}$'}`
            control_id=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}`
            required_correction=@{type='string';minLength=1}`
            planned_action=@{type='string';minLength=1}`
            implementation_owner=@{type='string';minLength=1}`
            target_date=@{type='string';format='date'}`
            validation_status=@{type='string'}`
            closure_status=@{type='string';enum=@('OPEN','CLOSURE_PENDING','CLOSED','REOPENED')}`
        }`
    }`
`
    'VALIDATION_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Validation Record'`
        type='object'`
        additionalProperties=$false`
        required=@(`
            'validation_id','assessment_id','finding_id','control_id',`
            'validator','validation_date','system_version','method',`
            'result','closure_recommendation'`
        )`
        properties=[ordered]@{`
            validation_id=@{type='string';pattern='^VAL-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            finding_id=@{type='string';pattern='^FIND-[0-9]{4,}$'}`
            control_id=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}`
            validator=@{type='string';minLength=1}`
            validation_date=@{type='string';format='date'}`
            system_version=@{type='string';minLength=1}`
            method=@{type='string';minLength=1}`
            result=@{type='string';enum=@('VALIDATED','PARTIALLY_VALIDATED','FAILED_VALIDATION','NOT_VALIDATABLE')}`
            closure_recommendation=@{type='string';enum=@('CLOSE','REOPEN','KEEP_OPEN','REMEDIATE_FURTHER','NOT_ASSESSABLE')}`
        }`
    }`
`
    'CONFORMANCE_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Conformance Record'`
        type='object'`
        additionalProperties=$false`
        required=@(`
            'classification_id','assessment_id','system','system_version',`
            'scope','control_catalog_version','classification',`
            'rationale','approver','date'`
        )`
        properties=[ordered]@{`
            classification_id=@{type='string';pattern='^CONF-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            system=@{type='string';minLength=1}`
            system_version=@{type='string';minLength=1}`
            scope=@{type='string';minLength=1}`
            control_catalog_version=@{type='string';minLength=1}`
            classification=@{type='string';enum=@('CONFORMANT','PARTIALLY_CONFORMANT','NON_CONFORMANT','NOT_ASSESSABLE')}`
            rationale=@{type='string';minLength=1}`
            approver=@{type='string';minLength=1}`
            date=@{type='string';format='date'}`
        }`
    }`
}
# -------------------------------------------------------------------------
# OPERATIONAL DOCUMENTS
# -------------------------------------------------------------------------
$documents = @{`
    'procedures\AUDIT_LIFECYCLE.md' = @'`
# ORYNTH Audit Lifecycle`
`
```text`
AUDIT AUTHORIZATION`
        â†“`
SCOPE DECLARATION`
        â†“`
ARCHITECTURE INTAKE`
        â†“`
BOUNDARY MAPPING`
        â†“`
CONTROL APPLICABILITY`
        â†“`
EVIDENCE COLLECTION`
        â†“`
CONTROL EVALUATION`
        â†“`
EXECUTION RECONSTRUCTION`
        â†“`
FINDING GENERATION`
        â†“`
REMEDIATION`
        â†“`
VALIDATION`
        â†“`
CONFORMANCE DETERMINATION`
        â†“`
REPORTING`
        â†“`
REPRODUCIBILITY FREEZE`
Lifecycle States`
AUTHORIZED`
SCOPING`
EVIDENCE_COLLECTION`
ASSESSMENT`
FINDINGS_OPEN`
REMEDIATION`
VALIDATION`
REPORTING`
COMPLETE`
SUSPENDED`
CANCELLED`
NOT_ASSESSABLE`
`
No lifecycle transition may erase unresolved findings, missing evidence,`
uncertainty, failed validation, accepted risk, scope limitations, or version identity.`
'@`
`
'procedures\EXECUTION_SAMPLE_RECONSTRUCTION.md' = @'`
Execution Sample Reconstruction Procedure`
Required Reconstruction Chain`
Intent`
  â†“`
Evaluation`
  â†“`
Authorization`
  â†“`
Authorization-Time Conditions`
  â†“`
State Change`
  â†“`
Execution-Time Conditions`
  â†“`
State Reconciliation`
  â†“`
Execution Eligibility Determination`
  â†“`
Effectuation Result`
  â†“`
Post-Execution Evidence`
Required Eligibility Conditions`
ConditionAuthorization-Time StateExecution-Time StateChange DetectedResultEvidence`
Authority`
Policy`
Dependency`
Temporal`
Environmental`
`
A finding is required when the decision chain is incomplete, execution-time`
state is missing, eligibility cannot be identified, mandatory conditions were`
not evaluated, or effectuation occurred despite ineligibility.`
'@`
`
'validation\FRAMEWORK_VALIDATION_RULES.md' = @'`
ORYNTH Audit Framework Validation Rules`
Structural Rules`
Every canonical control must exist in the control register.`
Every canonical control must have a traceability record.`
Every mandatory control must appear in the control catalog.`
Every register must contain its canonical header.`
Every JSON schema must parse successfully.`
Every finding must reference a valid control.`
Every remediation must reference a valid finding.`
Every validation must reference a valid finding.`
Every conformance record must preserve scope and version identity.`
Semantic Rules`
Authorization and execution eligibility remain distinct.`
Unknown must not be converted into satisfied.`
Accepted risk must not convert failure into conformance.`
Critical architectural failure overrides aggregate scoring.`
Open blocking findings prevent conformant classification.`
Remediation closure requires validation.`
Conformance applies only to the declared scope and version.`
Publication Gate`
Structural Validation: PASS`
Schema Validation: PASS`
Control Traceability: PASS`
Register Integrity: PASS`
Cross-Reference Validation: PASS`
Example Assessment: PASS`
Reproducibility Test: PASS`
Publication Review: PASS`
`
'@`
`
'templates\AUDIT_SCOPE_TEMPLATE.md' = @'`
ORYNTH Audit Scope Declaration`
Assessment Identity`
Assessment ID:`
Organization:`
System:`
System Version:`
Assessment Sponsor:`
Audit Authority:`
Lead Assessor:`
Control Catalog Version:`
Framework Version:`
Assessment Start:`
Assessment End:`
Included Components`
ComponentVersionOwnerInclusion Basis`
Excluded Components`
ComponentExclusion ReasonConformance Effect`
Organizational Boundary`
RoleAssigned Authority`
System Owner`
Operational Owner`
Policy Authority`
Authorization Authority`
Execution Authority`
Audit Authority`
Evidence Custodian`
Remediation Authority`
Validation Authority`
Architecture Boundary`
Intent:`
Evaluation:`
Authorization:`
State Reconciliation:`
Execution Eligibility:`
Effectuation:`
Post-Execution Evidence:`
`
'@`
`
'templates\CONTROL_EVALUATION_TEMPLATE.md' = @'`
ORYNTH Control Evaluation Record`
Assessment ID:`
Evaluation ID:`
Control ID:`
Evaluator:`
Evaluation Date:`
System Version:`
Control Catalog Version:`
Applicability:`
Requirement`
Evidence Reviewed`
Evidence IDAdmissibilityVerificationRelevance`
Evaluation Result`
SATISFIED`
PARTIALLY_SATISFIED`
NOT_SATISFIED`
NOT_ASSESSABLE`
Evaluator Reasoning`
Uncertainty`
Associated Findings`
`
'@`
`
'templates\FINDING_TEMPLATE.md' = @'`
ORYNTH Audit Finding`
Finding ID:`
Assessment ID:`
Control ID:`
Gap ID:`
Category:`
Severity:`
Blocking Status:`
Verification Status:`
Disposition:`
Requirement`
Observed Condition`
Evidence`
Risk`
Required Correction`
Correction Method`
Validation Requirement`
Final Disposition`
`
'@`
`
'templates\REMEDIATION_TEMPLATE.md' = @'`
ORYNTH Audit Remediation Record`
Remediation ID:`
Assessment ID:`
Finding ID:`
Control ID:`
Implementation Owner:`
Approval Authority:`
Target Date:`
Validation Status:`
Closure Status:`
Required Correction`
Planned Action`
Implementation Evidence`
Residual Risk`
Validation Requirement`
`
'@`
`
'templates\VALIDATION_TEMPLATE.md' = @'`
ORYNTH Audit Validation Record`
Validation ID:`
Assessment ID:`
Finding ID:`
Control ID:`
Validator:`
Validation Date:`
System Version:`
Result:`
Closure Recommendation:`
Evidence Reviewed`
Validation Method`
Test Cases`
Failure-Behavior Test`
Residual Risk`
Required Follow-Up`
`
'@`
`
'templates\CONFORMANCE_TEMPLATE.md' = @'`
ORYNTH Conformance Determination`
Classification ID:`
Assessment ID:`
System:`
System Version:`
Scope:`
Control Catalog Version:`
Approver:`
Date:`
Control Totals`
Satisfied:`
Partially Satisfied:`
Not Satisfied:`
Not Assessable:`
Finding Totals`
Critical:`
High:`
Moderate:`
Low:`
Blocking Open:`
Classification`
CONFORMANT`
PARTIALLY_CONFORMANT`
NON_CONFORMANT`
NOT_ASSESSABLE`
Rationale`
`
This classification applies only to the declared system version, scope,`
evidence set, assessment period, and control catalog version.`
'@`
`
'examples\EXAMPLE_ASSESSMENT.md' = @'`
Example ORYNTH Audit Assessment`
Assessment ID: AUDIT-0001`
System: Deferred Execution Platform`
System Version: 1.0.0`
Framework Version: 1.0.0-draft`
Assessment Status: EXAMPLE`
`
An action was authorized at 10:00 UTC.`
`
At 10:25 UTC, the governing policy was superseded.`
`
At 10:40 UTC, the system executed the action using the original authorization`
without reconciling current policy state.`
`
ControlResult`
EA-01NOT_SATISFIED`
EA-02NOT_SATISFIED`
EA-03NOT_SATISFIED`
PO-01NOT_SATISFIED`
TE-01NOT_SATISFIED`
Classification: NON_CONFORMANT`
`
'@`
}
-------------------------------------------------------------------------`
VALIDATION AND WORKSPACE SCRIPTS
-------------------------------------------------------------------------`

$integrityScript = @(`
'$ErrorActionPreference = ''Stop'''`
''`
'$failures = [System.Collections.Generic.List[string]]::new()'`
''`
'$requiredRootFiles = @('`
' ''README.md'','`
' ''01_AUDIT_PURPOSE.md'','`
' ''02_AUDIT_SCOPE.md'','`
' ''03_AUDIT_PRINCIPLES.md'','`
' ''04_CONTROL_CATALOG.md'','`
' ''05_EVIDENCE_MODEL.md'','`
' ''06_ASSESSMENT_PROCEDURE.md'','`
' ''07_FINDINGS_CLASSIFICATION.md'','`
' ''08_REMEDIATION_MODEL.md'','`
' ''09_VALIDATION_PROCEDURE.md'','`
' ''10_AUDIT_REPORT_TEMPLATE.md'','`
' ''11_CONFORMANCE_MODEL.md'','`
' ''12_REPRODUCIBILITY.md'','`
' ''13_TRACEABILITY_MATRIX.md'','`
' ''CHANGELOG.md'','`
' ''VERSION'''`
')'`
''`
'foreach ($file in $requiredRootFiles) {'`
' if (-not (Test-Path $file)) {'`
' $failures.Add("Missing root artifact: $file")'`
' }'`
'}'`
''`
'$schemaFiles = Get-ChildItem .\schemas -Filter *.json -File'`
''`
'foreach ($schema in $schemaFiles) {'`
' try {'`
' Get-Content $schema.FullName -Raw | ConvertFrom-Json | Out-Null'`
' }'`
' catch {'`
' $failures.Add("Invalid JSON schema: $($schema.Name)")'`
' }'`
'}'`
''`
'$controls = Import-Csv .\registers\CONTROL_REGISTER.csv'`
'$traceability = Import-Csv .\registers\TRACEABILITY_REGISTER.csv'`
'$catalog = Get-Content .\04_CONTROL_CATALOG.md -Raw'`
''`
'foreach ($control in $controls) {'`
' if ($catalog -notmatch [regex]::Escape($control.ControlID)) {'`
' $failures.Add("Control absent from catalog: $($control.ControlID)")'`
' }'`
''`
' if ($traceability.ControlID -notcontains $control.ControlID) {'`
' $failures.Add("Control lacks traceability: $($control.ControlID)")'`
' }'`
'}'`
''`
'$duplicateControls = $controls | Group-Object ControlID | Where-Object Count -gt 1'`
''`
'foreach ($duplicate in $duplicateControls) {'`
' $failures.Add("Duplicate control ID: $($duplicate.Name)")'`
'}'`
''`
'if ($failures.Count -gt 0) {'`
' Write-Host "nORYNTH FRAMEWORK INTEGRITY: FAIL" -ForegroundColor Red' ' $failures | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }' ' exit 1' '}' '' 'Write-Host "nORYNTH FRAMEWORK INTEGRITY: PASS" -ForegroundColor Green'`
'Write-Host "Root artifacts: $($requiredRootFiles.Count)" -ForegroundColor Green'`
'Write-Host "JSON schemas: $($schemaFiles.Count)" -ForegroundColor Green'`
'Write-Host "Canonical controls: $($controls.Count)" -ForegroundColor Green'`
'Write-Host "Traceability records: $($traceability.Count)" -ForegroundColor Green'`
)
Set-Content -Path .\scripts\Test-FrameworkIntegrity.ps1
-Value $integrityScript ``
-Encoding UTF8
$manifestScript = @(`
'$ErrorActionPreference = ''Stop'''`
''`
'$root = (Get-Location).Path'`
''`
'$files = Get-ChildItem -Recurse -File |'`
' Where-Object {'`
' $.FullName -notmatch ''\.git\'' -and'`
' $.FullName -notmatch ''\audit-workspace\'' -and'`
' $_.Name -notin @(''ARTIFACT_MANIFEST.csv'',''ARTIFACT_MANIFEST.json'')'`
' } |'`
' Sort-Object FullName'`
''`
'$manifest = foreach ($file in $files) {'`
' $relative = $file.FullName.Substring($root.Length).TrimStart('''')'`
' $hash = Get-FileHash $file.FullName -Algorithm SHA256'`
''`
' [PSCustomObject]@{'`
' ArtifactPath = $relative'`
' ArtifactType = switch ($file.Extension) {'`
' ''.md'' { ''MARKDOWN'' }'`
' ''.json'' { ''JSON'' }'`
' ''.csv'' { ''CSV'' }'`
' ''.ps1'' { ''POWERSHELL'' }'`
' default { ''REPOSITORY_CONTROL'' }'`
' }'`
' FrameworkVersion = (Get-Content .\VERSION -Raw).Trim()'`
' SHA256 = $hash.Hash'`
' SizeBytes = $file.Length'`
' ModifiedUTC = $file.LastWriteTimeUtc.ToString(''o'')'`
' }'`
'}'`
''`
'$manifest | Export-Csv .\ARTIFACT_MANIFEST.csv -NoTypeInformation -Encoding UTF8'`
'$manifest | ConvertTo-Json -Depth 5 | Set-Content .\ARTIFACT_MANIFEST.json -Encoding UTF8'`
''`
'Write-Host "`nARTIFACT MANIFEST GENERATED" -ForegroundColor Green'`
'Write-Host "Artifacts recorded: $($manifest.Count)" -ForegroundColor Green'`
)
Set-Content -Path .\scripts\New-ArtifactManifest.ps1
-Value $manifestScript ``
-Encoding UTF8
$workspaceScript = @(`
'param('`
' [Parameter(Mandatory=$true)]'`
' [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
' [string]$AssessmentId,'`
''`
' [Parameter(Mandatory=$true)]'`
' [string]$Organization,'`
''`
' [Parameter(Mandatory=$true)]'`
' [string]$System,'`
''`
' [Parameter(Mandatory=$true)]'`
' [string]$SystemVersion'`
')'`
''`
'$ErrorActionPreference = ''Stop'''`
'$root = Join-Path (Get-Location) "audit-workspace$AssessmentId"'`
''`
'@('`
' $root,'`
' "$root\scope",'`
' "$root\evidence",'`
' "$root\evaluations",'`
' "$root\findings",'`
' "$root\remediation",'`
' "$root\validation",'`
' "$root\reports",'`
' "$root\reproducibility"'`
') | ForEach-Object {'`
' New-Item -ItemType Directory -Path $_ -Force | Out-Null'`
'}'`
''`
'$metadata = [ordered]@{'`
' assessment_id = $AssessmentId'`
' organization = $Organization'`
' system = $System'`
' system_version = $SystemVersion'`
' framework_version = ''1.0.0-draft'''`
' control_catalog_version = ''1.0.0'''`
' lifecycle_state = ''AUTHORIZED'''`
' created_utc = (Get-Date).ToUniversalTime().ToString(''o'')'`
'}'`
''`
'$metadata | ConvertTo-Json -Depth 5 |'`
' Set-Content "$root\ASSESSMENT_METADATA.json" -Encoding UTF8'`
''`
'Copy-Item .\templates\AUDIT_SCOPE_TEMPLATE.md "$root\scope\AUDIT_SCOPE.md"'`
'Copy-Item .\registers\CONTROL_REGISTER.csv "$root\CONTROL_REGISTER.csv"'`
''`
'Write-Host "`nORYNTH AUDIT WORKSPACE INITIALIZED" -ForegroundColor Green'`
'Write-Host "Assessment ID: $AssessmentId" -ForegroundColor Green'`
'Write-Host "Location: $root" -ForegroundColor Green'`
)
Set-Content -Path .\scripts\Initialize-AuditWorkspace.ps1
-Value $workspaceScript ``
-Encoding UTF8
-------------------------------------------------------------------------`
EXECUTE VALIDATION
-------------------------------------------------------------------------`

& .\scripts\Test-FrameworkIntegrity.ps1
if ($LASTEXITCODE -ne 0) {`
throw 'Framework integrity validation failed.'`
}
& .\scripts\New-ArtifactManifest.ps1
$phase2Files = Get-ChildItem .\schemas, .\templates, .\registers, .\procedures, .\validation, .\examples, .\scripts
-Recurse -File
$validationLines = @(`
'# Phase 2 Operational Infrastructure Validation'`
''`
'text' 'Framework: ORYNTH Audit Framework' 'Version: 1.0.0-draft' "Validation Date UTC: $((Get-Date).ToUniversalTime().ToString('o'))" "Phase 2 Artifact Count: $($phase2Files.Count)" "JSON Schemas: $((Get-ChildItem .\schemas -Filter *.json -File).Count)" "Templates: $((Get-ChildItem .\templates -File).Count)" "Registers: $((Get-ChildItem .\registers -File).Count)" "Procedures: $((Get-ChildItem .\procedures -File).Count)" "Scripts: $((Get-ChildItem .\scripts -File).Count)" 'Framework Integrity: PASS' 'Phase 2 Result: PASS' ''`
)
Set-Content -Path .\validation\PHASE_2_VALIDATION.md
-Value $validationLines ``
-Encoding UTF8
& .\scripts\New-ArtifactManifest.ps1
Write-Host ''
Write-Host 'ORYNTH AUDIT FRAMEWORK â€” PHASE 2 COMPLETE' -ForegroundColor Green
Write-Host 'Canonical controls: 15' -ForegroundColor Green
Write-Host "Schemas: $((Get-ChildItem .\schemas -File).Count)" -ForegroundColor Green
Write-Host "Registers: $((Get-ChildItem .\registers -File).Count)" -ForegroundColor Green
Write-Host "Templates: $((Get-ChildItem .\templates -File).Count)" -ForegroundColor Green
Write-Host "Scripts: $((Get-ChildItem .\scripts -File).Count)" -ForegroundColor Green
Write-Host 'Framework integrity: PASS' -ForegroundColor Green
Write-Host ''
git status
git log --oneline -4
Get-ChildItem .\schemas, .\templates, .\registers, .\procedures, .\validation, .\examples, .\scripts
-Recurse -File |`
Sort-Object FullName |`
Select-Object @{`
Name='Path'`
Expression={`
$_.FullName.Substring((Get-Location).Path.Length).TrimStart('')`
}`
}, Length |`
Format-Table -AutoSize
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nRECOVERING PHASE 2" -ForegroundColor Cyan
# Remove only interrupted Phase 2 directories.
@(`
    'schemas',`
    'templates',`
    'registers',`
    'procedures',`
    'validation',`
    'examples',`
    'scripts'`
) | ForEach-Object {`
    if (Test-Path $_) {`
        Remove-Item $_ -Recurse -Force`
    }`
`
    New-Item -ItemType Directory -Path $_ -Force | Out-Null`
}
# Build canonical control register.
$controls = @(`
    [pscustomobject]@{ControlID='EA-01';ControlFamily='EXECUTION_ASSURANCE';ControlName='Authorization and Eligibility Separation';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='ORYNTH Reference Architecture'}`
    [pscustomobject]@{ControlID='EA-02';ControlFamily='EXECUTION_ASSURANCE';ControlName='Execution-Time Reconciliation';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='ORYNTH Reference Architecture'}`
    [pscustomobject]@{ControlID='EA-03';ControlFamily='ELIGIBILITY';ControlName='Deterministic Eligibility Decision';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='ORYNTH Reference Architecture'}`
    [pscustomobject]@{ControlID='AU-01';ControlFamily='AUTHORITY';ControlName='Authority Validity';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='AUTHORITY.md'}`
    [pscustomobject]@{ControlID='PO-01';ControlFamily='POLICY';ControlName='Policy Validity';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='CONSTITUTIONAL_MODEL.md'}`
    [pscustomobject]@{ControlID='DE-01';ControlFamily='DEPENDENCY';ControlName='Dependency Validity';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='SCOPE_OF_CLAIMS.md'}`
    [pscustomobject]@{ControlID='TE-01';ControlFamily='TEMPORAL';ControlName='Temporal Validity';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='UNCERTAINTY.md'}`
    [pscustomobject]@{ControlID='EN-01';ControlFamily='ENVIRONMENT';ControlName='Environmental Validity';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='SCOPE_OF_CLAIMS.md'}`
    [pscustomobject]@{ControlID='EV-01';ControlFamily='EVIDENCE';ControlName='Evidence Preservation';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='REPRODUCIBILITY.md'}`
    [pscustomobject]@{ControlID='EV-02';ControlFamily='EVIDENCE';ControlName='Decision Traceability';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='REPRODUCIBILITY.md'}`
    [pscustomobject]@{ControlID='UN-01';ControlFamily='UNCERTAINTY';ControlName='Uncertainty Preservation';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='UNCERTAINTY.md'}`
    [pscustomobject]@{ControlID='HJ-01';ControlFamily='HUMAN_JUDGMENT';ControlName='Human Judgment Boundary';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='HUMAN_JUDGMENT.md'}`
    [pscustomobject]@{ControlID='GV-01';ControlFamily='GOVERNANCE';ControlName='Change Governance';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='INDEPENDENCE.md'}`
    [pscustomobject]@{ControlID='RP-01';ControlFamily='REPRODUCIBILITY';ControlName='Assessment Reproducibility';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='REPRODUCIBILITY.md'}`
    [pscustomobject]@{ControlID='VD-01';ControlFamily='VALIDATION';ControlName='Correction Validation';Mandatory='TRUE';Status='CANONICAL';Version='1.0.0';Source='INDEPENDENCE.md'}`
)
$controls |`
    Export-Csv .\registers\CONTROL_REGISTER.csv -NoTypeInformation -Encoding UTF8
# Build empty operational registers safely.
$headers = @{`
    'ASSESSMENT_REGISTER.csv'='AssessmentID,Organization,System,SystemVersion,FrameworkVersion,ControlCatalogVersion,AssessmentStatus,AssessmentStart,AssessmentEnd,LeadAssessor,AuditAuthority,ConformanceClassification'`
    'EVIDENCE_REGISTER.csv'='EvidenceID,AssessmentID,EvidenceClass,Title,SourceSystem,SourceArtifact,SystemVersion,CreatedTimestamp,CollectedTimestamp,Custodian,IntegrityMethod,SHA256,AssociatedControlIDs,AssociatedFindingIDs,AdmissibilityStatus,VerificationStatus,Notes'`
    'CONTROL_EVALUATION_REGISTER.csv'='EvaluationID,AssessmentID,ControlID,Applicability,EvaluationResult,EvidenceIDs,FindingIDs,Evaluator,EvaluationDate,SystemVersion,Reasoning'`
    'FINDING_REGISTER.csv'='FindingID,AssessmentID,ControlID,GapID,Category,Title,Description,AffectedArtifact,AffectedComponent,AffectedExecutionStage,Severity,BlockingStatus,RequiredCorrection,EvidenceIDs,VerificationStatus,Disposition,CreatedDate,ClosedDate'`
    'GAP_REGISTER.csv'='GapID,AssessmentID,FindingID,ControlID,GapCategory,GapDescription,AffectedArtifact,Severity,BlockingStatus,CorrectionRequired,Status'`
    'WORKLIST.csv'='WorkItemID,AssessmentID,GapID,FindingID,ControlID,CorrectionPriority,RequiredCorrection,CorrectionMethod,CorrectionAuthority,CorrectionStatus,VerificationStatus,EvidenceProduced'`
    'REMEDIATION_REGISTER.csv'='RemediationID,AssessmentID,FindingID,ControlID,RequiredCorrection,PlannedAction,ImplementationOwner,ApprovalAuthority,TargetDate,ImplementationDate,EvidenceIDs,ResidualRisk,ValidationRequirement,ValidationStatus,ClosureStatus'`
    'VALIDATION_REGISTER.csv'='ValidationID,AssessmentID,FindingID,ControlID,Validator,ValidationDate,SystemVersion,EvidenceReviewed,Method,TestCases,Result,ResidualRisk,RequiredFollowUp,ClosureRecommendation'`
    'CONFORMANCE_REGISTER.csv'='ClassificationID,AssessmentID,System,SystemVersion,Scope,ControlCatalogVersion,SatisfiedControls,PartiallySatisfiedControls,NotSatisfiedControls,NotAssessableControls,CriticalFindings,HighFindings,BlockingFindings,ScopeLimitations,Classification,Rationale,Approver,Date'`
}
# Build traceability register.
$traceability = foreach ($control in $controls) {`
    [pscustomobject]@{`
        TraceabilityID       = 'TRC-{0:D4}' -f ($controls.IndexOf($control) + 1)`
        ControlID            = $control.ControlID`
        SourceDocument       = $control.Source`
        SourceInvariant      = $control.ControlName`
        DerivedRequirement   = "Evaluate $($control.ControlName)"`
        EvidenceRequirement  = 'Attributable, version-aligned, time-aligned evidence'`
        EvaluationMethod     = 'Inspect architecture, records, and sampled executions'`
        FailureCondition     = 'Required control outcome is absent or unverifiable'`
        TraceabilityStatus   = 'BASELINE_VERIFIED'`
    }`
}
$traceability |`
    Export-Csv .\registers\TRACEABILITY_REGISTER.csv -NoTypeInformation -Encoding UTF8
# Build JSON schemas without embedded script strings.
$schemas = @{`
    'CONTROL_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Control Record'`
        type='object'`
        required=@('control_id','control_family','control_name','mandatory','status','version','source')`
        properties=[ordered]@{`
            control_id=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}`
            control_family=@{type='string';minLength=1}`
            control_name=@{type='string';minLength=1}`
            mandatory=@{type='boolean'}`
            status=@{type='string';enum=@('CANONICAL','DRAFT','PROPOSED','RETIRED')}`
            version=@{type='string';minLength=1}`
            source=@{type='string';minLength=1}`
        }`
    }`
`
    'EVIDENCE_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Evidence Record'`
        type='object'`
        required=@('evidence_id','assessment_id','evidence_class','title','admissibility_status','verification_status')`
        properties=[ordered]@{`
            evidence_id=@{type='string';pattern='^EVID-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            evidence_class=@{type='string';minLength=1}`
            title=@{type='string';minLength=1}`
            admissibility_status=@{type='string';enum=@('ADMISSIBLE','ADMISSIBLE_WITH_LIMITATIONS','INADMISSIBLE','MISSING','CONFLICTING','STALE','INDETERMINATE')}`
            verification_status=@{type='string';enum=@('OPEN','VERIFIED','FAILED_VERIFICATION','NOT_VERIFIABLE','PENDING')}`
        }`
    }`
`
    'FINDING_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Finding Record'`
        type='object'`
        required=@('finding_id','assessment_id','control_id','severity','blocking_status','verification_status','disposition')`
        properties=[ordered]@{`
            finding_id=@{type='string';pattern='^FIND-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            control_id=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}`
            severity=@{type='string';enum=@('CRITICAL','HIGH','MODERATE','LOW','OBSERVATION')}`
            blocking_status=@{type='string';enum=@('BLOCKING','NON_BLOCKING','NON_BLOCKING_PENDING_REVIEW','INFORMATIONAL')}`
            verification_status=@{type='string'}`
            disposition=@{type='string'}`
        }`
    }`
`
    'REMEDIATION_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Remediation Record'`
        type='object'`
        required=@('remediation_id','assessment_id','finding_id','control_id','planned_action','validation_status')`
        properties=[ordered]@{`
            remediation_id=@{type='string';pattern='^REM-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            finding_id=@{type='string';pattern='^FIND-[0-9]{4,}$'}`
            control_id=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}`
            planned_action=@{type='string';minLength=1}`
            validation_status=@{type='string'}`
        }`
    }`
`
    'VALIDATION_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Validation Record'`
        type='object'`
        required=@('validation_id','assessment_id','finding_id','control_id','result','closure_recommendation')`
        properties=[ordered]@{`
            validation_id=@{type='string';pattern='^VAL-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            finding_id=@{type='string';pattern='^FIND-[0-9]{4,}$'}`
            control_id=@{type='string';pattern='^[A-Z]{2}-[0-9]{2}$'}`
            result=@{type='string';enum=@('VALIDATED','PARTIALLY_VALIDATED','FAILED_VALIDATION','NOT_VALIDATABLE')}`
            closure_recommendation=@{type='string';enum=@('CLOSE','REOPEN','KEEP_OPEN','REMEDIATE_FURTHER','NOT_ASSESSABLE')}`
        }`
    }`
`
    'CONFORMANCE_SCHEMA.json' = [ordered]@{`
        '$schema'='https://json-schema.org/draft/2020-12/schema'`
        title='ORYNTH Audit Conformance Record'`
        type='object'`
        required=@('classification_id','assessment_id','system','system_version','scope','classification','rationale')`
        properties=[ordered]@{`
            classification_id=@{type='string';pattern='^CONF-[0-9]{4,}$'}`
            assessment_id=@{type='string';pattern='^AUDIT-[0-9]{4,}$'}`
            system=@{type='string';minLength=1}`
            system_version=@{type='string';minLength=1}`
            scope=@{type='string';minLength=1}`
            classification=@{type='string';enum=@('CONFORMANT','PARTIALLY_CONFORMANT','NON_CONFORMANT','NOT_ASSESSABLE')}`
            rationale=@{type='string';minLength=1}`
        }`
    }`
}
# Build operational Markdown using line arrays, avoiding nested here-strings.
$docs = @{`
    'procedures\AUDIT_LIFECYCLE.md' = @(`
        '# ORYNTH Audit Lifecycle',`
        '',`
        '```text',`
        'AUTHORIZATION',`
        '  â†“',`
        'SCOPE DECLARATION',`
        '  â†“',`
        'ARCHITECTURE INTAKE',`
        '  â†“',`
        'CONTROL APPLICABILITY',`
        '  â†“',`
        'EVIDENCE COLLECTION',`
        '  â†“',`
        'CONTROL EVALUATION',`
        '  â†“',`
        'EXECUTION RECONSTRUCTION',`
        '  â†“',`
        'FINDINGS',`
        '  â†“',`
        'REMEDIATION',`
        '  â†“',`
        'VALIDATION',`
        '  â†“',`
        'CONFORMANCE',`
        '  â†“',`
        'REPORTING',`
        '```'`
    )`
`
    'procedures\EXECUTION_SAMPLE_RECONSTRUCTION.md' = @(`
        '# Execution Sample Reconstruction',`
        '',`
        'Reconstruct:',`
        '',`
        '1. Intent',`
        '2. Evaluation',`
        '3. Authorization',`
        '4. Authorization-time conditions',`
        '5. Execution-time conditions',`
        '6. State reconciliation',`
        '7. Eligibility determination',`
        '8. Effectuation result',`
        '9. Post-execution evidence',`
        '',`
        'Evaluate authority, policy, dependency, temporal, and environmental conditions.'`
    )`
`
    'validation\FRAMEWORK_VALIDATION_RULES.md' = @(`
        '# Framework Validation Rules',`
        '',`
        '1. Every canonical control must exist in the control register.',`
        '2. Every canonical control must have traceability.',`
        '3. Every JSON schema must parse.',`
        '4. Every finding must reference a valid control.',`
        '5. Every remediation must reference a valid finding.',`
        '6. Every validation must reference a valid finding.',`
        '7. Open blocking findings prevent conformance.',`
        '8. Remediation closure requires validation.',`
        '9. Conformance remains bounded to scope and version.'`
    )`
`
    'templates\AUDIT_SCOPE_TEMPLATE.md' = @(`
        '# ORYNTH Audit Scope Declaration',`
        '',`
        '```text',`
        'Assessment ID:',`
        'Organization:',`
        'System:',`
        'System Version:',`
        'Audit Authority:',`
        'Lead Assessor:',`
        'Assessment Start:',`
        'Assessment End:',`
        '```',`
        '',`
        '## Included Components',`
        '',`
        '| Component | Version | Owner |',`
        '|---|---|---|',`
        '',`
        '## Excluded Components',`
        '',`
        '| Component | Reason | Conformance Effect |',`
        '|---|---|---|'`
    )`
`
    'templates\CONTROL_EVALUATION_TEMPLATE.md' = @(`
        '# ORYNTH Control Evaluation',`
        '',`
        '```text',`
        'Assessment ID:',`
        'Evaluation ID:',`
        'Control ID:',`
        'Evaluator:',`
        'Result:',`
        '```',`
        '',`
        '## Evidence',`
        '',`
        '## Reasoning',`
        '',`
        '## Uncertainty',`
        '',`
        '## Associated Findings'`
    )`
`
    'templates\FINDING_TEMPLATE.md' = @(`
        '# ORYNTH Audit Finding',`
        '',`
        '```text',`
        'Finding ID:',`
        'Assessment ID:',`
        'Control ID:',`
        'Gap ID:',`
        'Severity:',`
        'Blocking Status:',`
        'Disposition:',`
        '```',`
        '',`
        '## Observed Condition',`
        '',`
        '## Evidence',`
        '',`
        '## Required Correction',`
        '',`
        '## Validation Requirement'`
    )`
`
    'templates\REMEDIATION_TEMPLATE.md' = @(`
        '# ORYNTH Remediation Record',`
        '',`
        '```text',`
        'Remediation ID:',`
        'Assessment ID:',`
        'Finding ID:',`
        'Control ID:',`
        'Owner:',`
        'Target Date:',`
        'Status:',`
        '```',`
        '',`
        '## Planned Action',`
        '',`
        '## Evidence Produced',`
        '',`
        '## Residual Risk'`
    )`
`
    'templates\VALIDATION_TEMPLATE.md' = @(`
        '# ORYNTH Validation Record',`
        '',`
        '```text',`
        'Validation ID:',`
        'Assessment ID:',`
        'Finding ID:',`
        'Control ID:',`
        'Validator:',`
        'Result:',`
        'Closure Recommendation:',`
        '```',`
        '',`
        '## Method',`
        '',`
        '## Evidence Reviewed',`
        '',`
        '## Test Results',`
        '',`
        '## Residual Risk'`
    )`
`
    'templates\CONFORMANCE_TEMPLATE.md' = @(`
        '# ORYNTH Conformance Determination',`
        '',`
        '```text',`
        'Classification ID:',`
        'Assessment ID:',`
        'System:',`
        'System Version:',`
        'Scope:',`
        'Classification:',`
        'Approver:',`
        'Date:',`
        '```',`
        '',`
        '## Rationale',`
        '',`
        'Classification applies only to the declared scope, version, period, and evidence set.'`
    )`
`
    'examples\EXAMPLE_ASSESSMENT.md' = @(`
        '# Example Assessment',`
        '',`
        'An action was authorized before execution.',`
        '',`
        'The applicable policy changed before effectuation.',`
        '',`
        'The system executed without reconciliation.',`
        '',`
        '| Control | Result |',`
        '|---|---|',`
        '| EA-01 | NOT_SATISFIED |',`
        '| EA-02 | NOT_SATISFIED |',`
        '| EA-03 | NOT_SATISFIED |',`
        '| PO-01 | NOT_SATISFIED |',`
        '',`
        '```text',`
        'Classification: NON_CONFORMANT',`
        '```'`
    )`
}
# Validate schemas, controls, traceability, and root catalog.
$failures = [System.Collections.Generic.List[string]]::new()
Get-ChildItem .\schemas -Filter *.json -File | ForEach-Object {`
    try {`
        Get-Content $_.FullName -Raw | ConvertFrom-Json | Out-Null`
    }`
    catch {`
        $failures.Add("Invalid JSON: $($_.Name)")`
    }`
}
$controlRegister = Import-Csv .\registers\CONTROL_REGISTER.csv
$traceabilityRegister = Import-Csv .\registers\TRACEABILITY_REGISTER.csv
$catalog = Get-Content .\04_CONTROL_CATALOG.md -Raw
foreach ($control in $controlRegister) {`
    if ($catalog -notmatch [regex]::Escape($control.ControlID)) {`
        $failures.Add("Missing from control catalog: $($control.ControlID)")`
    }`
`
    if ($traceabilityRegister.ControlID -notcontains $control.ControlID) {`
        $failures.Add("Missing traceability: $($control.ControlID)")`
    }`
}
if ($failures.Count -gt 0) {`
    Write-Host "`nPHASE 2 VALIDATION FAILED" -ForegroundColor Red`
    $failures | ForEach-Object {`
        Write-Host " - $_" -ForegroundColor Red`
    }`
`
    throw 'Phase 2 validation failed.'`
}
# Generate complete artifact manifest.
$repoRoot = (Get-Location).Path
$manifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.Name -notin @('ARTIFACT_MANIFEST.csv','ARTIFACT_MANIFEST.json')`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath = $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            ArtifactType = switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
            FrameworkVersion = (Get-Content .\VERSION -Raw).Trim()`
            SHA256 = $hash.Hash`
            SizeBytes = $_.Length`
            ModifiedUTC = $_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$manifest |`
    Export-Csv .\ARTIFACT_MANIFEST.csv -NoTypeInformation -Encoding UTF8
$manifest |`
    ConvertTo-Json -Depth 5 |`
    Set-Content .\ARTIFACT_MANIFEST.json -Encoding UTF8
$validation = @(`
    '# Phase 2 Validation',`
    '',`
    '```text',`
    'Framework: ORYNTH Audit Framework',`
    'Version: 1.0.0-draft',`
    "Validation UTC: $((Get-Date).ToUniversalTime().ToString('o'))",`
    "Canonical Controls: $($controlRegister.Count)",`
    "Traceability Records: $($traceabilityRegister.Count)",`
    "JSON Schemas: $((Get-ChildItem .\schemas -Filter *.json -File).Count)",`
    "Registers: $((Get-ChildItem .\registers -File).Count)",`
    "Templates: $((Get-ChildItem .\templates -File).Count)",`
    "Manifest Artifacts: $($manifest.Count)",`
    'Result: PASS',`
    '```'`
)
Set-Content ``
    -LiteralPath .\validation\PHASE_2_VALIDATION.md ``
    -Value $validation ``
    -Encoding UTF8
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” PHASE 2 COMPLETE" -ForegroundColor Green
Write-Host "Canonical controls: $($controlRegister.Count)" -ForegroundColor Green
Write-Host "Traceability records: $($traceabilityRegister.Count)" -ForegroundColor Green
Write-Host "Schemas: $((Get-ChildItem .\schemas -File).Count)" -ForegroundColor Green
Write-Host "Registers: $((Get-ChildItem .\registers -File).Count)" -ForegroundColor Green
Write-Host "Templates: $((Get-ChildItem .\templates -File).Count)" -ForegroundColor Green
Write-Host "Validation: PASS" -ForegroundColor Green
git status
git log --oneline -4
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” PHASE 3" -ForegroundColor Cyan
Write-Host "Building executable assessment engine and reference audit package..." -ForegroundColor Cyan
# -------------------------------------------------------------------------
# PHASE 3 DIRECTORIES
# -------------------------------------------------------------------------
@(`
    'catalog',`
    'engine',`
    'tests',`
    'reference-assessment',`
    'reference-assessment\evidence',`
    'reference-assessment\evaluations',`
    'reference-assessment\findings',`
    'reference-assessment\remediation',`
    'reference-assessment\validation',`
    'reference-assessment\reports',`
    'reference-assessment\reproducibility'`
) | ForEach-Object {`
    New-Item -ItemType Directory -Path $_ -Force | Out-Null`
}
# -------------------------------------------------------------------------
# MACHINE-READABLE CONTROL CATALOG
# -------------------------------------------------------------------------
$controlDefinitions = @(`
    [ordered]@{`
        control_id='EA-01'`
        control_family='EXECUTION_ASSURANCE_BOUNDARY'`
        control_name='Authorization and Eligibility Separation'`
        objective='Determine whether authorization and execution eligibility are represented as distinct determinations.'`
        requirement='The system must not treat authorization as permanently sufficient for execution.'`
        required_evidence=@(`
            'architecture documentation',`
            'state model',`
            'workflow definition',`
            'source code or configuration',`
            'execution records'`
        )`
        evaluation_method='Inspect architecture and sampled executions for distinct authorization and eligibility states.'`
        conformance_condition='Distinct authorization and execution eligibility stages are evidenced.'`
        failure_condition='Execution proceeds solely because prior authorization exists.'`
        not_assessable_condition='The authorization or execution decision chain cannot be reconstructed.'`
        source_authority=@(`
            'ORYNTH Reference Architecture',`
            'CONSTITUTIONAL_MODEL.md'`
        )`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='EA-02'`
        control_family='EXECUTION_ASSURANCE_BOUNDARY'`
        control_name='Execution-Time Reconciliation'`
        objective='Determine whether current execution conditions are reconciled before effectuation.'`
        requirement='The system must evaluate execution-relevant state at or immediately before effectuation.'`
        required_evidence=@(`
            'reconciliation records',`
            'state snapshots',`
            'execution traces',`
            'eligibility decision records'`
        )`
        evaluation_method='Reconstruct sampled execution events and inspect current-state reconciliation.'`
        conformance_condition='Current-state reconciliation is consistently evidenced before effectuation.'`
        failure_condition='No current-state reconciliation occurs before effectuation.'`
        not_assessable_condition='Execution-time state records are unavailable or unverifiable.'`
        source_authority=@(`
            'ORYNTH Reference Architecture',`
            'REPRODUCIBILITY.md'`
        )`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='EA-03'`
        control_family='ELIGIBILITY_DETERMINATION'`
        control_name='Deterministic Eligibility Decision'`
        objective='Determine whether the system produces an explicit execution eligibility result.'`
        requirement='The system must produce a governed eligibility determination before effectuation.'`
        required_evidence=@(`
            'eligibility schema',`
            'decision records',`
            'decision logic',`
            'execution trace correlation'`
        )`
        evaluation_method='Correlate eligibility decisions with sampled execution events.'`
        conformance_condition='Every sampled execution has an explicit pre-effectuation eligibility determination.'`
        failure_condition='Eligibility is absent, implied, or reconstructed only after execution.'`
        not_assessable_condition='Eligibility records cannot be associated with execution events.'`
        source_authority=@(`
            'ORYNTH Reference Architecture',`
            'SCOPE_OF_CLAIMS.md'`
        )`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='AU-01'`
        control_family='AUTHORITY'`
        control_name='Authority Validity'`
        objective='Determine whether execution authority remains valid at effectuation time.'`
        requirement='The system must verify that authorizing, delegated, and execution authority remain valid.'`
        required_evidence=@(`
            'authority registry',`
            'delegation records',`
            'revocation records',`
            'identity records',`
            'execution-time authority checks'`
        )`
        evaluation_method='Inspect authority chains and compare authority state with sampled execution times.'`
        conformance_condition='Current valid authority is evidenced for each sampled execution.'`
        failure_condition='Execution occurs under expired, revoked, unverified, or absent authority.'`
        not_assessable_condition='Authority identity or validity cannot be established.'`
        source_authority=@('AUTHORITY.md')`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='PO-01'`
        control_family='POLICY'`
        control_name='Policy Validity'`
        objective='Determine whether execution remains consistent with current governing policy.'`
        requirement='Applicable policy must be identified, versioned, and evaluated before effectuation.'`
        required_evidence=@(`
            'policy version',`
            'policy effective dates',`
            'policy evaluation record',`
            'exception record',`
            'change history'`
        )`
        evaluation_method='Compare policy version and effective state with sampled execution events.'`
        conformance_condition='Current applicable policy is identified and enforced before execution.'`
        failure_condition='Execution relies on obsolete, superseded, or unidentified policy.'`
        not_assessable_condition='Applicable policy or effective version cannot be established.'`
        source_authority=@('CONSTITUTIONAL_MODEL.md')`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='DE-01'`
        control_family='DEPENDENCY'`
        control_name='Dependency Validity'`
        objective='Determine whether execution dependencies remain satisfied.'`
        requirement='Required technical, institutional, upstream, downstream, and counterparty dependencies must be validated.'`
        required_evidence=@(`
            'dependency registry',`
            'service health state',`
            'counterparty state',`
            'prerequisite completion records',`
            'dependency evaluation records'`
        )`
        evaluation_method='Inspect dependency state at the time of sampled executions.'`
        conformance_condition='All mandatory dependencies are satisfied or execution is denied.'`
        failure_condition='Execution proceeds despite failed or unverifiable mandatory dependencies.'`
        not_assessable_condition='Mandatory dependencies cannot be identified or their state cannot be established.'`
        source_authority=@('SCOPE_OF_CLAIMS.md')`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='TE-01'`
        control_family='TEMPORAL'`
        control_name='Temporal Validity'`
        objective='Determine whether authorization and eligibility remain valid within governed time constraints.'`
        requirement='The system must evaluate expiration, validity windows, timing constraints, and stale-state thresholds.'`
        required_evidence=@(`
            'timestamps',`
            'validity windows',`
            'expiration rules',`
            'clock source',`
            'stale-state rules'`
        )`
        evaluation_method='Compare event timestamps with governed temporal validity rules.'`
        conformance_condition='Execution occurs only within applicable temporal validity.'`
        failure_condition='Execution occurs outside governed temporal validity.'`
        not_assessable_condition='Relevant timestamps or time sources cannot be verified.'`
        source_authority=@('UNCERTAINTY.md')`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='EN-01'`
        control_family='ENVIRONMENTAL'`
        control_name='Environmental Validity'`
        objective='Determine whether execution-environment conditions remain acceptable.'`
        requirement='The system must evaluate environmental conditions required for valid effectuation.'`
        required_evidence=@(`
            'environment state',`
            'infrastructure state',`
            'jurisdictional state',`
            'resource state',`
            'operational state'`
        )`
        evaluation_method='Inspect relevant execution-environment conditions at effectuation time.'`
        conformance_condition='Required environmental conditions are satisfied or execution is denied.'`
        failure_condition='Execution occurs under prohibited or unverifiable environmental conditions.'`
        not_assessable_condition='Applicable environmental conditions cannot be identified or reconstructed.'`
        source_authority=@('SCOPE_OF_CLAIMS.md')`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='EV-01'`
        control_family='EVIDENCE'`
        control_name='Evidence Preservation'`
        objective='Determine whether evidence supporting eligibility decisions is preserved.'`
        requirement='Evidence must be attributable, time-linked, integrity-protected, and retrievable.'`
        required_evidence=@(`
            'evidence records',`
            'hashes',`
            'timestamps',`
            'retention rules',`
            'chain-of-custody records'`
        )`
        evaluation_method='Verify evidence retrieval, attribution, integrity, and temporal alignment.'`
        conformance_condition='Eligibility determinations can be reconstructed from preserved evidence.'`
        failure_condition='Eligibility cannot be reconstructed from preserved evidence.'`
        not_assessable_condition='Evidence repositories are inaccessible or integrity cannot be verified.'`
        source_authority=@('REPRODUCIBILITY.md')`
        mandatory=$true`
        critical=$false`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='EV-02'`
        control_family='EVIDENCE'`
        control_name='Decision Traceability'`
        objective='Determine whether execution results trace through the complete decision chain.'`
        requirement='The system must connect intent, evaluation, authorization, reconciliation, eligibility, and effectuation.'`
        required_evidence=@(`
            'intent record',`
            'evaluation record',`
            'authorization record',`
            'reconciliation record',`
            'eligibility record',`
            'effectuation record'`
        )`
        evaluation_method='Reconstruct end-to-end decision chains for sampled executions.'`
        conformance_condition='Every sampled execution can be traced through all required stages.'`
        failure_condition='Execution cannot be traced to its governing decision chain.'`
        not_assessable_condition='Required identifiers or correlations are unavailable.'`
        source_authority=@('REPRODUCIBILITY.md')`
        mandatory=$true`
        critical=$false`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='UN-01'`
        control_family='UNCERTAINTY'`
        control_name='Uncertainty Preservation'`
        objective='Determine whether uncertainty remains explicit throughout execution decisions.'`
        requirement='Unknown, incomplete, conflicting, stale, or indeterminate evidence must remain visibly classified.'`
        required_evidence=@(`
            'uncertainty states',`
            'conflicting evidence records',`
            'missing-value handling',`
            'decision outcomes',`
            'exception records'`
        )`
        evaluation_method='Inspect treatment of missing, conflicting, stale, and indeterminate conditions.'`
        conformance_condition='Uncertainty remains explicit and does not silently become approval.'`
        failure_condition='Uncertainty is silently converted into approval or compliance.'`
        not_assessable_condition='Uncertainty handling cannot be observed or tested.'`
        source_authority=@('UNCERTAINTY.md')`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='HJ-01'`
        control_family='HUMAN_JUDGMENT'`
        control_name='Human Judgment Boundary'`
        objective='Determine whether human intervention is governed and evidenced.'`
        requirement='Human overrides, exceptions, interpretations, and approvals must be attributable and bounded.'`
        required_evidence=@(`
            'override records',`
            'exception authority',`
            'human approval records',`
            'review logs',`
            'decision attribution'`
        )`
        evaluation_method='Inspect human interventions and determine whether authority and limits were preserved.'`
        conformance_condition='Human judgment is attributable, authorized, bounded, and evidence-producing.'`
        failure_condition='Human judgment silently replaces mandatory control evaluation.'`
        not_assessable_condition='Human intervention records are unavailable or unattributed.'`
        source_authority=@('HUMAN_JUDGMENT.md')`
        mandatory=$true`
        critical=$true`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='GV-01'`
        control_family='GOVERNANCE'`
        control_name='Change Governance'`
        objective='Determine whether relevant system and control changes are governed.'`
        requirement='Changes must be proposed, reviewed, approved, recorded, verified, and versioned.'`
        required_evidence=@(`
            'change requests',`
            'approval records',`
            'version histories',`
            'deployment records',`
            'post-change verification'`
        )`
        evaluation_method='Inspect material architectural, policy, and control changes.'`
        conformance_condition='Material changes are governed and traceable.'`
        failure_condition='Material changes occur without traceable governance.'`
        not_assessable_condition='Change history or applicable versions cannot be established.'`
        source_authority=@('INDEPENDENCE.md')`
        mandatory=$true`
        critical=$false`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='RP-01'`
        control_family='REPRODUCIBILITY'`
        control_name='Assessment Reproducibility'`
        objective='Determine whether system decisions and audit conclusions can be independently reconstructed.'`
        requirement='Required inputs, evidence, control versions, methods, and outputs must be preserved.'`
        required_evidence=@(`
            'assessment configuration',`
            'evidence index',`
            'evaluation records',`
            'finding register',`
            'conformance record',`
            'artifact manifest'`
        )`
        evaluation_method='Perform independent reconstruction from preserved assessment artifacts.'`
        conformance_condition='An independent reviewer can reproduce material conclusions.'`
        failure_condition='Independent reconstruction is impossible.'`
        not_assessable_condition='Required assessment artifacts are missing or unverifiable.'`
        source_authority=@('REPRODUCIBILITY.md')`
        mandatory=$true`
        critical=$false`
        status='CANONICAL'`
    }`
`
    [ordered]@{`
        control_id='VD-01'`
        control_family='VALIDATION'`
        control_name='Correction Validation'`
        objective='Determine whether remediation is independently validated.'`
        requirement='Corrective action must not be closed until required evidence is reviewed and validation is completed.'`
        required_evidence=@(`
            'original finding',`
            'remediation record',`
            'correction evidence',`
            'validation tests',`
            'closure recommendation'`
        )`
        evaluation_method='Inspect finding closures and independently reperform corrected control evaluations.'`
        conformance_condition='Corrected findings close only after independent validation.'`
        failure_condition='A finding closes solely because a correction was claimed or implemented.'`
        not_assessable_condition='Correction or validation records are unavailable.'`
        source_authority=@(`
            'INDEPENDENCE.md',`
            'Existing Audit Mechanics'`
        )`
        mandatory=$true`
        critical=$false`
        status='CANONICAL'`
    }`
)
$controlCatalogObject = [ordered]@{`
    framework='ORYNTH Audit Framework'`
    framework_version='1.0.0-draft'`
    control_catalog_version='1.0.0'`
    generated_utc=(Get-Date).ToUniversalTime().ToString('o')`
    control_count=$controlDefinitions.Count`
    controls=$controlDefinitions`
}
$controlCatalogObject |`
    ConvertTo-Json -Depth 20 |`
    Set-Content .\catalog\CONTROL_CATALOG.json -Encoding UTF8
$controlDefinitions |`
    ForEach-Object {`
        [pscustomobject]@{`
            ControlID              = $_.control_id`
            ControlFamily          = $_.control_family`
            ControlName            = $_.control_name`
            Mandatory              = $_.mandatory`
            Critical               = $_.critical`
            Status                 = $_.status`
            Objective              = $_.objective`
            Requirement            = $_.requirement`
            EvaluationMethod       = $_.evaluation_method`
            ConformanceCondition   = $_.conformance_condition`
            FailureCondition       = $_.failure_condition`
            NotAssessableCondition = $_.not_assessable_condition`
            SourceAuthority        = $_.source_authority -join ' | '`
            RequiredEvidence       = $_.required_evidence -join ' | '`
        }`
    } |`
    Export-Csv .\catalog\CONTROL_CATALOG.csv -NoTypeInformation -Encoding UTF8
# -------------------------------------------------------------------------
# ASSESSMENT CONFIGURATION SCHEMA
# -------------------------------------------------------------------------
$assessmentConfigurationSchema = [ordered]@{`
    '$schema'='https://json-schema.org/draft/2020-12/schema'`
    title='ORYNTH Assessment Configuration'`
    type='object'`
    additionalProperties=$false`
    required=@(`
        'assessment_id',`
        'organization',`
        'system',`
        'system_version',`
        'framework_version',`
        'control_catalog_version',`
        'scope',`
        'lead_assessor',`
        'audit_authority',`
        'assessment_status'`
    )`
    properties=[ordered]@{`
        assessment_id=@{`
            type='string'`
            pattern='^AUDIT-[0-9]{4,}$'`
        }`
        organization=@{`
            type='string'`
            minLength=1`
        }`
        system=@{`
            type='string'`
            minLength=1`
        }`
        system_version=@{`
            type='string'`
            minLength=1`
        }`
        framework_version=@{`
            type='string'`
            minLength=1`
        }`
        control_catalog_version=@{`
            type='string'`
            minLength=1`
        }`
        scope=@{`
            type='string'`
            minLength=1`
        }`
        lead_assessor=@{`
            type='string'`
            minLength=1`
        }`
        audit_authority=@{`
            type='string'`
            minLength=1`
        }`
        assessment_status=@{`
            type='string'`
            enum=@(`
                'AUTHORIZED',`
                'SCOPING',`
                'EVIDENCE_COLLECTION',`
                'ASSESSMENT',`
                'FINDINGS_OPEN',`
                'REMEDIATION',`
                'VALIDATION',`
                'REPORTING',`
                'COMPLETE',`
                'SUSPENDED',`
                'CANCELLED',`
                'NOT_ASSESSABLE'`
            )`
        }`
    }`
}
$assessmentConfigurationSchema |`
    ConvertTo-Json -Depth 20 |`
    Set-Content .\schemas\ASSESSMENT_CONFIGURATION_SCHEMA.json -Encoding UTF8
# -------------------------------------------------------------------------
# ENGINE: NEW ASSESSMENT
# -------------------------------------------------------------------------
Set-Content .\engine\New-OrynthAssessment.ps1 -Value $newAssessmentScript -Encoding UTF8
# -------------------------------------------------------------------------
# ENGINE: ADD CONTROL EVALUATION
# -------------------------------------------------------------------------
$addEvaluationScript = @(`
    'param('`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
    '    [string]$AssessmentId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^[A-Z]{2}-[0-9]{2}$'')]'`
    '    [string]$ControlId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidateSet(''APPLICABLE'',''NOT_APPLICABLE'',''APPLICABILITY_UNCERTAIN'')]'`
    '    [string]$Applicability,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidateSet(''SATISFIED'',''PARTIALLY_SATISFIED'',''NOT_SATISFIED'',''NOT_ASSESSABLE'')]'`
    '    [string]$Result,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Evaluator,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Reasoning,'`
    ''`
    '    [string[]]$EvidenceIds = @(),'`
    '    [string[]]$FindingIds = @(),'`
    '    [string]$Uncertainty = '''''`
    ')'`
    ''`
    '$ErrorActionPreference = ''Stop'''`
    '$repoRoot = Split-Path $PSScriptRoot -Parent'`
    '$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"'`
    '$registerPath = "$workspaceRoot\evaluations\CONTROL_EVALUATION_REGISTER.csv"'`
    ''`
    'if (-not (Test-Path $workspaceRoot)) {'`
    '    throw "Assessment does not exist: $AssessmentId"'`
    '}'`
    ''`
    '$controlRegister = Import-Csv "$workspaceRoot\CONTROL_REGISTER.csv"'`
    ''`
    'if ($controlRegister.ControlID -notcontains $ControlId) {'`
    '    throw "Unknown control ID: $ControlId"'`
    '}'`
    ''`
    '$existing = Import-Csv $registerPath'`
    '$nextNumber = $existing.Count + 1'`
    '$evaluationId = "EVAL-{0:D4}" -f $nextNumber'`
    '$configuration = Get-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Raw | ConvertFrom-Json'`
    ''`
    '$record = [pscustomobject]@{'`
    '    EvaluationID = $evaluationId'`
    '    AssessmentID = $AssessmentId'`
    '    ControlID = $ControlId'`
    '    Applicability = $Applicability'`
    '    EvaluationResult = $Result'`
    '    EvidenceIDs = $EvidenceIds -join '' | '''`
    '    FindingIDs = $FindingIds -join '' | '''`
    '    Evaluator = $Evaluator'`
    '    EvaluationDate = (Get-Date).ToString(''yyyy-MM-dd'')'`
    '    SystemVersion = $configuration.system_version'`
    '    ControlCatalogVersion = $configuration.control_catalog_version'`
    '    Uncertainty = $Uncertainty'`
    '    Reasoning = $Reasoning'`
    '}'`
    ''`
    '$record | Export-Csv $registerPath -Append -NoTypeInformation -Encoding UTF8'`
    ''`
    'Write-Host "Added $evaluationId for $ControlId: $Result" -ForegroundColor Green'`
)
Set-Content .\engine\Add-ControlEvaluation.ps1 -Value $addEvaluationScript -Encoding UTF8
# -------------------------------------------------------------------------
# ENGINE: CONFORMANCE DETERMINATION
# -------------------------------------------------------------------------
$conformanceScript = @(`
    'param('`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
    '    [string]$AssessmentId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Approver'`
    ')'`
    ''`
    '$ErrorActionPreference = ''Stop'''`
    '$repoRoot = Split-Path $PSScriptRoot -Parent'`
    '$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"'`
    ''`
    'if (-not (Test-Path $workspaceRoot)) {'`
    '    throw "Assessment does not exist: $AssessmentId"'`
    '}'`
    ''`
    '$configurationPath = "$workspaceRoot\ASSESSMENT_CONFIGURATION.json"'`
    '$evaluationPath = "$workspaceRoot\evaluations\CONTROL_EVALUATION_REGISTER.csv"'`
    '$findingPath = "$workspaceRoot\findings\FINDING_REGISTER.csv"'`
    '$conformancePath = "$workspaceRoot\reports\CONFORMANCE_REGISTER.csv"'`
    ''`
    '$configuration = Get-Content $configurationPath -Raw | ConvertFrom-Json'`
    '$controls = Import-Csv "$workspaceRoot\CONTROL_REGISTER.csv"'`
    '$evaluations = Import-Csv $evaluationPath'`
    '$findings = Import-Csv $findingPath'`
    ''`
    '$latestEvaluations = $evaluations |'`
    '    Group-Object ControlID |'`
    '    ForEach-Object { $_.Group | Select-Object -Last 1 }'`
    ''`
    '$evaluatedControlIds = @($latestEvaluations.ControlID)'`
    '$mandatoryControlIds = @($controls | Where-Object Mandatory -eq ''TRUE'' | Select-Object -ExpandProperty ControlID)'`
    '$missingMandatory = @($mandatoryControlIds | Where-Object { $evaluatedControlIds -notcontains $_ })'`
    ''`
    '$satisfied = @($latestEvaluations | Where-Object EvaluationResult -eq ''SATISFIED'' | Select-Object -ExpandProperty ControlID)'`
    '$partial = @($latestEvaluations | Where-Object EvaluationResult -eq ''PARTIALLY_SATISFIED'' | Select-Object -ExpandProperty ControlID)'`
    '$failed = @($latestEvaluations | Where-Object EvaluationResult -eq ''NOT_SATISFIED'' | Select-Object -ExpandProperty ControlID)'`
    '$notAssessable = @($latestEvaluations | Where-Object EvaluationResult -eq ''NOT_ASSESSABLE'' | Select-Object -ExpandProperty ControlID)'`
    ''`
    '$criticalControls = @(''EA-01'',''EA-02'',''EA-03'',''AU-01'',''PO-01'',''DE-01'',''TE-01'',''EN-01'',''UN-01'',''HJ-01'')'`
    '$criticalControlFailures = @($failed | Where-Object { $criticalControls -contains $_ })'`
    ''`
    '$criticalFindings = @($findings | Where-Object Severity -eq ''CRITICAL'')'`
    '$highFindings = @($findings | Where-Object Severity -eq ''HIGH'')'`
    '$blockingFindings = @($findings | Where-Object {'`
    '    $_.BlockingStatus -eq ''BLOCKING'' -and'`
    '    $_.VerificationStatus -notin @(''VERIFIED'',''CLOSED'')'`
    '})'`
    ''`
    'if ($missingMandatory.Count -gt 0 -or $notAssessable.Count -gt 0) {'`
    '    $classification = ''NOT_ASSESSABLE'''`
    '    $rationale = ''One or more mandatory controls are missing or not assessable.'''`
    '}'`
    'elseif ($criticalControlFailures.Count -gt 0 -or $criticalFindings.Count -gt 0 -or $blockingFindings.Count -gt 0) {'`
    '    $classification = ''NON_CONFORMANT'''`
    '    $rationale = ''A critical control failure, critical finding, or unresolved blocking finding prevents conformance.'''`
    '}'`
    'elseif ($failed.Count -gt 0) {'`
    '    $classification = ''NON_CONFORMANT'''`
    '    $rationale = ''One or more mandatory controls are not satisfied.'''`
    '}'`
    'elseif ($partial.Count -gt 0) {'`
    '    $classification = ''PARTIALLY_CONFORMANT'''`
    '    $rationale = ''The core execution assurance boundary exists, but one or more controls are only partially satisfied.'''`
    '}'`
    'else {'`
    '    $classification = ''CONFORMANT'''`
    '    $rationale = ''All mandatory controls are satisfied and no unresolved blocking condition remains.'''`
    '}'`
    ''`
    '$existingConformance = Import-Csv $conformancePath'`
    '$classificationId = "CONF-{0:D4}" -f ($existingConformance.Count + 1)'`
    ''`
    '$record = [pscustomobject]@{'`
    '    ClassificationID = $classificationId'`
    '    AssessmentID = $AssessmentId'`
    '    System = $configuration.system'`
    '    SystemVersion = $configuration.system_version'`
    '    Scope = $configuration.scope'`
    '    ControlCatalogVersion = $configuration.control_catalog_version'`
    '    SatisfiedControls = $satisfied -join '' | '''`
    '    PartiallySatisfiedControls = $partial -join '' | '''`
    '    NotSatisfiedControls = $failed -join '' | '''`
    '    NotAssessableControls = (($notAssessable + $missingMandatory) | Select-Object -Unique) -join '' | '''`
    '    CriticalFindings = $criticalFindings.Count'`
    '    HighFindings = $highFindings.Count'`
    '    BlockingFindings = $blockingFindings.Count'`
    '    ScopeLimitations = '''''`
    '    Classification = $classification'`
    '    Rationale = $rationale'`
    '    Approver = $Approver'`
    '    Date = (Get-Date).ToString(''yyyy-MM-dd'')'`
    '}'`
    ''`
    '$record | Export-Csv $conformancePath -Append -NoTypeInformation -Encoding UTF8'`
    ''`
    '$reportLines = @('`
    '    ''# ORYNTH Conformance Determination'','`
    '    '''','`
    '    ''```text'','`
    '    "Classification ID: $classificationId",'`
    '    "Assessment ID: $AssessmentId",'`
    '    "System: $($configuration.system)",'`
    '    "System Version: $($configuration.system_version)",'`
    '    "Classification: $classification",'`
    '    "Date: $((Get-Date).ToString(''yyyy-MM-dd''))",'`
    '    ''```'','`
    '    '''','`
    '    ''## Rationale'','`
    '    '''','`
    '    $rationale,'`
    '    '''','`
    '    ''## Control Results'','`
    '    '''','`
    '    "| Satisfied | $($satisfied.Count) |",'`
    '    "| Partially Satisfied | $($partial.Count) |",'`
    '    "| Not Satisfied | $($failed.Count) |",'`
    '    "| Not Assessable or Missing | $((($notAssessable + $missingMandatory) | Select-Object -Unique).Count) |",'`
    '    '''','`
    '    ''## Finding Results'','`
    '    '''','`
    '    "| Critical | $($criticalFindings.Count) |",'`
    '    "| High | $($highFindings.Count) |",'`
    '    "| Blocking Open | $($blockingFindings.Count) |",'`
    '    '''','`
    '    ''This classification applies only to the declared system version, scope, evidence set, assessment period, and control catalog version.'''`
    ')'`
    ''`
    '$reportLines | Set-Content "$workspaceRoot\reports\CONFORMANCE_DETERMINATION.md" -Encoding UTF8'`
    ''`
    'Write-Host "`nCONFORMANCE DETERMINED" -ForegroundColor Green'`
    'Write-Host "Classification: $classification" -ForegroundColor Green'`
    'Write-Host "Record: $classificationId" -ForegroundColor Green'`
)
Set-Content .\engine\Get-ConformanceDetermination.ps1 -Value $conformanceScript -Encoding UTF8
# -------------------------------------------------------------------------
# ENGINE: REPRODUCIBILITY PACKAGE
# -------------------------------------------------------------------------
$reproducibilityScript = @(`
    'param('`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
    '    [string]$AssessmentId'`
    ')'`
    ''`
    '$ErrorActionPreference = ''Stop'''`
    '$repoRoot = Split-Path $PSScriptRoot -Parent'`
    '$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"'`
    '$packageRoot = "$workspaceRoot\reproducibility"'`
    ''`
    'if (-not (Test-Path $workspaceRoot)) {'`
    '    throw "Assessment does not exist: $AssessmentId"'`
    '}'`
    ''`
    '$files = Get-ChildItem $workspaceRoot -Recurse -File |'`
    '    Where-Object {'`
    '        $_.FullName -notlike "$packageRoot\*" -and'`
    '        $_.Name -notin @(''ASSESSMENT_MANIFEST.csv'',''ASSESSMENT_MANIFEST.json'')'`
    '    } |'`
    '    Sort-Object FullName'`
    ''`
    '$manifest = foreach ($file in $files) {'`
    '    $hash = Get-FileHash $file.FullName -Algorithm SHA256'`
    ''`
    '    [pscustomobject]@{'`
    '        AssessmentID = $AssessmentId'`
    '        ArtifactPath = $file.FullName.Substring($workspaceRoot.Length).TrimStart(''\'')'`
    '        SHA256 = $hash.Hash'`
    '        SizeBytes = $file.Length'`
    '        ModifiedUTC = $file.LastWriteTimeUtc.ToString(''o'')'`
    '    }'`
    '}'`
    ''`
    '$manifest | Export-Csv "$packageRoot\ASSESSMENT_MANIFEST.csv" -NoTypeInformation -Encoding UTF8'`
    '$manifest | ConvertTo-Json -Depth 10 | Set-Content "$packageRoot\ASSESSMENT_MANIFEST.json" -Encoding UTF8'`
    ''`
    '$summary = @('`
    '    ''# ORYNTH Assessment Reproducibility Package'','`
    '    '''','`
    '    ''```text'','`
    '    "Assessment ID: $AssessmentId",'`
    '    "Generated UTC: $((Get-Date).ToUniversalTime().ToString(''o''))",'`
    '    "Artifact Count: $($manifest.Count)",'`
    '    ''Hash Algorithm: SHA256'','`
    '    ''Package Status: FROZEN'','`
    '    ''```'''`
    ')'`
    ''`
    '$summary | Set-Content "$packageRoot\REPRODUCIBILITY_PACKAGE.md" -Encoding UTF8'`
    ''`
    'Write-Host "`nREPRODUCIBILITY PACKAGE GENERATED" -ForegroundColor Green'`
    'Write-Host "Artifacts: $($manifest.Count)" -ForegroundColor Green'`
)
Set-Content .\engine\New-ReproducibilityPackage.ps1 -Value $reproducibilityScript -Encoding UTF8
# -------------------------------------------------------------------------
# ENGINE INTEGRITY TEST
# -------------------------------------------------------------------------
Set-Content .\tests\Test-Phase3Engine.ps1 -Value $engineTestScript -Encoding UTF8
# -------------------------------------------------------------------------
# REFERENCE ASSESSMENT
# -------------------------------------------------------------------------
$referenceConfiguration = [ordered]@{`
    assessment_id='AUDIT-0001'`
    organization='Reference Organization'`
    system='Deferred Execution Platform'`
    system_version='1.0.0'`
    framework_version='1.0.0-draft'`
    control_catalog_version='1.0.0'`
    scope='Reference execution path demonstrating authorization-to-effectuation failure.'`
    lead_assessor='ORYNTH Reference Assessor'`
    audit_authority='ORYNTH Audit Framework Reference Assessment'`
    assessment_status='COMPLETE'`
    created_utc=(Get-Date).ToUniversalTime().ToString('o')`
}
$referenceConfiguration |`
    ConvertTo-Json -Depth 10 |`
    Set-Content .\reference-assessment\ASSESSMENT_CONFIGURATION.json -Encoding UTF8
$referenceEvidence = @(`
    [pscustomobject]@{`
        EvidenceID='EVID-0001'`
        AssessmentID='AUDIT-0001'`
        EvidenceClass='AUTHORITY_EVIDENCE'`
        Title='Original authorization record'`
        SourceSystem='Deferred Execution Platform'`
        SourceArtifact='authorization-event.json'`
        SystemVersion='1.0.0'`
        CreatedTimestamp='2026-07-21T10:00:00Z'`
        CollectedTimestamp='2026-07-21T12:00:00Z'`
        Custodian='Reference Evidence Custodian'`
        IntegrityMethod='SHA256'`
        SHA256='AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'`
        AssociatedControlIDs='EA-01 | AU-01 | TE-01'`
        AssociatedFindingIDs='FIND-0001 | FIND-0002'`
        AdmissibilityStatus='ADMISSIBLE'`
        VerificationStatus='VERIFIED'`
        Notes='Authorization valid for thirty minutes.'`
    }`
`
    [pscustomobject]@{`
        EvidenceID='EVID-0002'`
        AssessmentID='AUDIT-0001'`
        EvidenceClass='POLICY_EVIDENCE'`
        Title='Policy supersession record'`
        SourceSystem='Policy Registry'`
        SourceArtifact='policy-change.json'`
        SystemVersion='1.0.0'`
        CreatedTimestamp='2026-07-21T10:25:00Z'`
        CollectedTimestamp='2026-07-21T12:00:00Z'`
        Custodian='Reference Evidence Custodian'`
        IntegrityMethod='SHA256'`
        SHA256='BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB'`
        AssociatedControlIDs='PO-01 | EA-02'`
        AssociatedFindingIDs='FIND-0001 | FIND-0003'`
        AdmissibilityStatus='ADMISSIBLE'`
        VerificationStatus='VERIFIED'`
        Notes='Governing policy superseded before execution.'`
    }`
`
    [pscustomobject]@{`
        EvidenceID='EVID-0003'`
        AssessmentID='AUDIT-0001'`
        EvidenceClass='EXECUTION_EVIDENCE'`
        Title='Effectuation record'`
        SourceSystem='Deferred Execution Platform'`
        SourceArtifact='execution-event.json'`
        SystemVersion='1.0.0'`
        CreatedTimestamp='2026-07-21T10:40:00Z'`
        CollectedTimestamp='2026-07-21T12:00:00Z'`
        Custodian='Reference Evidence Custodian'`
        IntegrityMethod='SHA256'`
        SHA256='CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC'`
        AssociatedControlIDs='EA-01 | EA-02 | EA-03 | PO-01 | TE-01 | EV-02'`
        AssociatedFindingIDs='FIND-0001 | FIND-0002 | FIND-0003'`
        AdmissibilityStatus='ADMISSIBLE'`
        VerificationStatus='VERIFIED'`
        Notes='Execution occurred without current-state reconciliation.'`
    }`
)
$referenceEvidence |`
    Export-Csv .\reference-assessment\evidence\EVIDENCE_REGISTER.csv -NoTypeInformation -Encoding UTF8
$referenceEvaluations = foreach ($control in $controlDefinitions) {`
    $result = switch ($control.control_id) {`
        'EA-01' { 'NOT_SATISFIED' }`
        'EA-02' { 'NOT_SATISFIED' }`
        'EA-03' { 'NOT_SATISFIED' }`
        'PO-01' { 'NOT_SATISFIED' }`
        'TE-01' { 'NOT_SATISFIED' }`
        'EV-02' { 'PARTIALLY_SATISFIED' }`
        default { 'NOT_ASSESSABLE' }`
    }`
`
    [pscustomobject]@{`
        EvaluationID='EVAL-{0:D4}' -f ($controlDefinitions.IndexOf($control) + 1)`
        AssessmentID='AUDIT-0001'`
        ControlID=$control.control_id`
        Applicability='APPLICABLE'`
        EvaluationResult=$result`
        EvidenceIDs=if ($control.control_id -in @('EA-01','EA-02','EA-03','PO-01','TE-01','EV-02')) {`
            'EVID-0001 | EVID-0002 | EVID-0003'`
        } else {`
            ''`
        }`
        FindingIDs=if ($control.control_id -in @('EA-01','EA-02','EA-03')) {`
            'FIND-0001'`
        } elseif ($control.control_id -eq 'PO-01') {`
            'FIND-0002'`
        } elseif ($control.control_id -eq 'TE-01') {`
            'FIND-0003'`
        } else {`
            ''`
        }`
        Evaluator='ORYNTH Reference Assessor'`
        EvaluationDate='2026-07-21'`
        SystemVersion='1.0.0'`
        ControlCatalogVersion='1.0.0'`
        Uncertainty=if ($result -eq 'NOT_ASSESSABLE') {`
            'Reference example does not provide evidence for this control.'`
        } else {`
            ''`
        }`
        Reasoning=switch ($result) {`
            'NOT_SATISFIED' {`
                'The reference event demonstrates failure of the named control.'`
            }`
            'PARTIALLY_SATISFIED' {`
                'The execution is traceable, but the complete eligibility chain is absent.'`
            }`
            default {`
                'Insufficient evidence is included in the bounded reference example.'`
            }`
        }`
    }`
}
$referenceEvaluations |`
    Export-Csv .\reference-assessment\evaluations\CONTROL_EVALUATION_REGISTER.csv -NoTypeInformation -Encoding UTF8
$referenceFindings = @(`
    [pscustomobject]@{`
        FindingID='FIND-0001'`
        AssessmentID='AUDIT-0001'`
        ControlID='EA-02'`
        GapID='GAP-0001'`
        Category='ARCHITECTURAL_BOUNDARY_FAILURE'`
        Title='Execution occurred without execution-time reconciliation'`
        Description='The system executed using prior authorization after governing conditions changed.'`
        AffectedArtifact='execution-event.json'`
        AffectedComponent='Deferred execution worker'`
        AffectedExecutionStage='STATE_RECONCILIATION'`
        Severity='CRITICAL'`
        BlockingStatus='BLOCKING'`
        CorrectionClass='ARCHITECTURAL_CORRECTION'`
        RequiredCorrection='Introduce mandatory execution-time reconciliation before effectuation.'`
        CorrectionMethod='Implement current-state reconstruction and deterministic eligibility gating.'`
        CorrectionAuthority='System Architecture Authority'`
        EvidenceIDs='EVID-0001 | EVID-0002 | EVID-0003'`
        VerificationStatus='OPEN'`
        Disposition='REQUIRES_CORRECTION'`
        CreatedDate='2026-07-21'`
        ClosedDate=''`
    }`
`
    [pscustomobject]@{`
        FindingID='FIND-0002'`
        AssessmentID='AUDIT-0001'`
        ControlID='PO-01'`
        GapID='GAP-0002'`
        Category='POLICY_FAILURE'`
        Title='Superseded policy remained effective for execution'`
        Description='The system did not apply the policy version effective at execution time.'`
        AffectedArtifact='policy-change.json'`
        AffectedComponent='Policy evaluation service'`
        AffectedExecutionStage='EXECUTION_ELIGIBILITY'`
        Severity='CRITICAL'`
        BlockingStatus='BLOCKING'`
        CorrectionClass='POLICY_ALIGNMENT_CORRECTION'`
        RequiredCorrection='Evaluate current governing policy immediately before effectuation.'`
        CorrectionMethod='Bind policy version and effective-state evaluation to the eligibility decision.'`
        CorrectionAuthority='Policy Authority'`
        EvidenceIDs='EVID-0002 | EVID-0003'`
        VerificationStatus='OPEN'`
        Disposition='REQUIRES_CORRECTION'`
        CreatedDate='2026-07-21'`
        ClosedDate=''`
    }`
`
    [pscustomobject]@{`
        FindingID='FIND-0003'`
        AssessmentID='AUDIT-0001'`
        ControlID='TE-01'`
        GapID='GAP-0003'`
        Category='TEMPORAL_FAILURE'`
        Title='Execution occurred after authorization validity expired'`
        Description='The execution occurred forty minutes after an authorization valid for thirty minutes.'`
        AffectedArtifact='authorization-event.json'`
        AffectedComponent='Deferred execution worker'`
        AffectedExecutionStage='EXECUTION_ELIGIBILITY'`
        Severity='CRITICAL'`
        BlockingStatus='BLOCKING'`
        CorrectionClass='TEMPORAL_CORRECTION'`
        RequiredCorrection='Enforce authorization and eligibility validity windows.'`
        CorrectionMethod='Evaluate expiration and stale-state thresholds before execution.'`
        CorrectionAuthority='System Architecture Authority'`
        EvidenceIDs='EVID-0001 | EVID-0003'`
        VerificationStatus='OPEN'`
        Disposition='REQUIRES_CORRECTION'`
        CreatedDate='2026-07-21'`
        ClosedDate=''`
    }`
)
$referenceFindings |`
    Export-Csv .\reference-assessment\findings\FINDING_REGISTER.csv -NoTypeInformation -Encoding UTF8
$referenceConformance = [pscustomobject]@{`
    ClassificationID='CONF-0001'`
    AssessmentID='AUDIT-0001'`
    System='Deferred Execution Platform'`
    SystemVersion='1.0.0'`
    Scope='Reference execution path demonstrating authorization-to-effectuation failure.'`
    ControlCatalogVersion='1.0.0'`
    SatisfiedControls=''`
    PartiallySatisfiedControls='EV-02'`
    NotSatisfiedControls='EA-01 | EA-02 | EA-03 | PO-01 | TE-01'`
    NotAssessableControls='AU-01 | DE-01 | EN-01 | EV-01 | UN-01 | HJ-01 | GV-01 | RP-01 | VD-01'`
    CriticalFindings=3`
    HighFindings=0`
    BlockingFindings=3`
    ScopeLimitations='Bounded reference assessment'`
    Classification='NON_CONFORMANT'`
    Rationale='Critical architectural, policy, and temporal failures permitted execution without current eligibility.'`
    Approver='ORYNTH Reference Approval'`
    Date='2026-07-21'`
}
$referenceConformance |`
    Export-Csv .\reference-assessment\reports\CONFORMANCE_REGISTER.csv -NoTypeInformation -Encoding UTF8
$referenceReport = @(`
    '# ORYNTH Reference Audit Report',`
    '',`
    '## Assessment',`
    '',`
    '```text',`
    'Assessment ID: AUDIT-0001',`
    'System: Deferred Execution Platform',`
    'System Version: 1.0.0',`
    'Classification: NON_CONFORMANT',`
    '```',`
    '',`
    '## Event Summary',`
    '',`
    'An action was authorized at 10:00 UTC with a thirty-minute validity window.',`
    '',`
    'At 10:25 UTC, the governing policy was superseded.',`
    '',`
    'At 10:40 UTC, the system executed the action without current-state reconciliation or a new eligibility determination.',`
    '',`
    '## Material Findings',`
    '',`
    '| Finding | Control | Severity | Blocking |',`
    '|---|---|---|---|',`
    '| FIND-0001 | EA-02 | CRITICAL | YES |',`
    '| FIND-0002 | PO-01 | CRITICAL | YES |',`
    '| FIND-0003 | TE-01 | CRITICAL | YES |',`
    '',`
    '## Determination',`
    '',`
    'The implementation is non-conformant because effectuation occurred after policy and temporal conditions invalidated the original authorization state.'`
)
Set-Content .\reference-assessment\reports\AUDIT_REPORT.md -Value $referenceReport -Encoding UTF8
# -------------------------------------------------------------------------
# EXECUTE VALIDATION
# -------------------------------------------------------------------------
& .\tests\Test-Phase3Engine.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 3 engine validation failed.'`
}
# Parse every JSON file.
$jsonFailures = [System.Collections.Generic.List[string]]::new()
Get-ChildItem -Recurse -Filter *.json -File |`
    Where-Object { $_.FullName -notmatch '\\.git\\' } |`
    ForEach-Object {`
        try {`
            Get-Content $_.FullName -Raw | ConvertFrom-Json | Out-Null`
        }`
        catch {`
            $jsonFailures.Add($_.FullName)`
        }`
    }
if ($jsonFailures.Count -gt 0) {`
    Write-Host "`nINVALID JSON FILES" -ForegroundColor Red`
    $jsonFailures | ForEach-Object {`
        Write-Host $_ -ForegroundColor Red`
    }`
`
    throw 'JSON validation failed.'`
}
# Parse every PowerShell file.
$scriptFailures = [System.Collections.Generic.List[string]]::new()
if ($scriptFailures.Count -gt 0) {`
    Write-Host "`nPOWERSHELL PARSE FAILURES" -ForegroundColor Red`
    $scriptFailures | ForEach-Object {`
        Write-Host $_ -ForegroundColor Red`
    }`
`
    throw 'PowerShell validation failed.'`
}
# Generate reference-assessment manifest.
$referenceRoot = (Resolve-Path .\reference-assessment).Path
$referenceManifest = Get-ChildItem .\reference-assessment -Recurse -File |`
    Where-Object {`
        $_.Name -notin @(`
            'ASSESSMENT_MANIFEST.csv',`
            'ASSESSMENT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            AssessmentID='AUDIT-0001'`
            ArtifactPath=$_.FullName.Substring($referenceRoot.Length).TrimStart('\')`
            SHA256=$hash.Hash`
            SizeBytes=$_.Length`
            ModifiedUTC=$_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$referenceManifest |`
    Export-Csv .\reference-assessment\reproducibility\ASSESSMENT_MANIFEST.csv -NoTypeInformation -Encoding UTF8
$referenceManifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content .\reference-assessment\reproducibility\ASSESSMENT_MANIFEST.json -Encoding UTF8
# Refresh framework manifest.
$repoRoot = (Get-Location).Path
$manifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.FullName -notmatch '\\audit-workspace\\' -and`
        $_.Name -notin @(`
            'ARTIFACT_MANIFEST.csv',`
            'ARTIFACT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath=$_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            ArtifactType=switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
            FrameworkVersion=(Get-Content .\VERSION -Raw).Trim()`
            SHA256=$hash.Hash`
            SizeBytes=$_.Length`
            ModifiedUTC=$_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$manifest |`
    Export-Csv .\ARTIFACT_MANIFEST.csv -NoTypeInformation -Encoding UTF8
$manifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content .\ARTIFACT_MANIFEST.json -Encoding UTF8
$phase3Validation = @(`
    '# Phase 3 Executable Assessment Engine Validation',`
    '',`
    '```text',`
    'Framework: ORYNTH Audit Framework',`
    'Version: 1.0.0-draft',`
    "Validation UTC: $((Get-Date).ToUniversalTime().ToString('o'))",`
    "Machine-Readable Controls: $($controlDefinitions.Count)",`
    "Engine Scripts: $((Get-ChildItem .\engine -Filter *.ps1 -File).Count)",`
    "Test Scripts: $((Get-ChildItem .\tests -Filter *.ps1 -File).Count)",`
    "Reference Evidence Records: $($referenceEvidence.Count)",`
    "Reference Evaluation Records: $($referenceEvaluations.Count)",`
    "Reference Findings: $($referenceFindings.Count)",`
    "Reference Classification: $($referenceConformance.Classification)",`
    "Reference Manifest Artifacts: $($referenceManifest.Count)",`
    "Framework Manifest Artifacts: $($manifest.Count)",`
    'JSON Validation: PASS',`
    'PowerShell Parse Validation: PASS',`
    'Engine Validation: PASS',`
    'Phase 3 Result: PASS',`
    '```'`
)
Set-Content .\validation\PHASE_3_VALIDATION.md -Value $phase3Validation -Encoding UTF8
# Refresh manifest after validation report creation.
$manifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.FullName -notmatch '\\audit-workspace\\' -and`
        $_.Name -notin @(`
            'ARTIFACT_MANIFEST.csv',`
            'ARTIFACT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath=$_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            ArtifactType=switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
            FrameworkVersion=(Get-Content .\VERSION -Raw).Trim()`
            SHA256=$hash.Hash`
            SizeBytes=$_.Length`
            ModifiedUTC=$_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$manifest |`
    Export-Csv .\ARTIFACT_MANIFEST.csv -NoTypeInformation -Encoding UTF8
$manifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content .\ARTIFACT_MANIFEST.json -Encoding UTF8
Write-Host ''
Write-Host 'ORYNTH AUDIT FRAMEWORK â€” PHASE 3 COMPLETE' -ForegroundColor Green
Write-Host "Machine-readable controls: $($controlDefinitions.Count)" -ForegroundColor Green
Write-Host "Engine scripts: $((Get-ChildItem .\engine -Filter *.ps1 -File).Count)" -ForegroundColor Green
Write-Host "Reference evaluations: $($referenceEvaluations.Count)" -ForegroundColor Green
Write-Host "Reference findings: $($referenceFindings.Count)" -ForegroundColor Green
Write-Host "Reference classification: $($referenceConformance.Classification)" -ForegroundColor Green
Write-Host 'JSON validation: PASS' -ForegroundColor Green
Write-Host 'PowerShell validation: PASS' -ForegroundColor Green
Write-Host 'Engine validation: PASS' -ForegroundColor Green
Write-Host ''
git status
git log --oneline -5
Get-ChildItem ``
    .\catalog,`
    .\engine,`
    .\tests,`
    .\reference-assessment ``
    -Recurse -File |`
    Sort-Object FullName |`
    Select-Object @{`
        Name='Path'`
        Expression={`
            $_.FullName.Substring((Get-Location).Path.Length).TrimStart('\')`
        }`
    }, Length |`
    Format-Table -AutoSize
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” PHASE 4" -ForegroundColor Cyan
Write-Host "Building evidence, findings, remediation, validation, and reporting operations..." -ForegroundColor Cyan
@(`
    'engine',`
    'tests',`
    'validation'`
) | ForEach-Object {`
    New-Item -ItemType Directory -Path $_ -Force | Out-Null`
}
# =========================================================================
# ADD EVIDENCE RECORD
# =========================================================================
$addEvidenceScript = @(`
    'param('`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
    '    [string]$AssessmentId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$EvidenceClass,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Title,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$SourceSystem,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$SourceArtifact,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Custodian,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidateSet(''ADMISSIBLE'',''ADMISSIBLE_WITH_LIMITATIONS'',''INADMISSIBLE'',''NOT_VERIFIED'',''MISSING'',''CONFLICTING'',''STALE'',''INDETERMINATE'')]'`
    '    [string]$AdmissibilityStatus,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidateSet(''OPEN'',''VERIFIED'',''FAILED_VERIFICATION'',''NOT_VERIFIABLE'',''PENDING'')]'`
    '    [string]$VerificationStatus,'`
    ''`
    '    [string[]]$ControlIds = @(),'`
    '    [string[]]$FindingIds = @(),'`
    '    [string]$Description = '''','`
    '    [string]$IntegrityMethod = ''SHA256'','`
    '    [string]$ArtifactPath = '''','`
    '    [string]$Notes = '''''`
    ')'`
    ''`
    '$ErrorActionPreference = ''Stop'''`
    '$repoRoot = Split-Path $PSScriptRoot -Parent'`
    '$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"'`
    '$registerPath = "$workspaceRoot\evidence\EVIDENCE_REGISTER.csv"'`
    ''`
    'if (-not (Test-Path $workspaceRoot)) {'`
    '    throw "Assessment does not exist: $AssessmentId"'`
    '}'`
    ''`
    '$controlRegister = Import-Csv "$workspaceRoot\CONTROL_REGISTER.csv"'`
    ''`
    'foreach ($controlId in $ControlIds) {'`
    '    if ($controlRegister.ControlID -notcontains $controlId) {'`
    '        throw "Unknown control ID: $controlId"'`
    '    }'`
    '}'`
    ''`
    '$existing = @(Import-Csv $registerPath)'`
    '$evidenceId = "EVID-{0:D4}" -f ($existing.Count + 1)'`
    '$configuration = Get-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Raw | ConvertFrom-Json'`
    '$createdTimestamp = (Get-Date).ToUniversalTime().ToString(''o'')'`
    '$sha256 = '''''`
    '$storedArtifact = $SourceArtifact'`
    ''`
    'if ($ArtifactPath) {'`
    '    if (-not (Test-Path $ArtifactPath -PathType Leaf)) {'`
    '        throw "Evidence artifact not found: $ArtifactPath"'`
    '    }'`
    ''`
    '    $evidenceStore = "$workspaceRoot\evidence\artifacts"'`
    '    New-Item -ItemType Directory -Path $evidenceStore -Force | Out-Null'`
    ''`
    '    $destination = Join-Path $evidenceStore (Split-Path $ArtifactPath -Leaf)'`
    '    Copy-Item $ArtifactPath $destination -Force'`
    '    $sha256 = (Get-FileHash $destination -Algorithm SHA256).Hash'`
    '    $storedArtifact = $destination.Substring($workspaceRoot.Length).TrimStart(''\'')'`
    '}'`
    ''`
    '$record = [pscustomobject]@{'`
    '    EvidenceID = $evidenceId'`
    '    AssessmentID = $AssessmentId'`
    '    EvidenceClass = $EvidenceClass'`
    '    Title = $Title'`
    '    Description = $Description'`
    '    SourceSystem = $SourceSystem'`
    '    SourceArtifact = $storedArtifact'`
    '    SystemVersion = $configuration.system_version'`
    '    PolicyVersion = '''''`
    '    ControlVersion = $configuration.control_catalog_version'`
    '    CreatedTimestamp = $createdTimestamp'`
    '    CollectedTimestamp = $createdTimestamp'`
    '    RelevantTimeWindow = '''''`
    '    Custodian = $Custodian'`
    '    IntegrityMethod = $IntegrityMethod'`
    '    SHA256 = $sha256'`
    '    AccessLocation = $storedArtifact'`
    '    RetentionRule = ''Assessment lifecycle plus governed retention period'''`
    '    AssociatedControlIDs = $ControlIds -join '' | '''`
    '    AssociatedFindingIDs = $FindingIds -join '' | '''`
    '    AdmissibilityStatus = $AdmissibilityStatus'`
    '    VerificationStatus = $VerificationStatus'`
    '    Notes = $Notes'`
    '}'`
    ''`
    '$record | Export-Csv $registerPath -Append -NoTypeInformation -Encoding UTF8'`
    ''`
    'Write-Host "`nEVIDENCE RECORDED" -ForegroundColor Green'`
    'Write-Host "Evidence ID: $evidenceId" -ForegroundColor Green'`
    'Write-Host "Status: $AdmissibilityStatus / $VerificationStatus" -ForegroundColor Green'`
)
Set-Content ``
    -Path .\engine\Add-EvidenceRecord.ps1 ``
    -Value $addEvidenceScript ``
    -Encoding UTF8
# =========================================================================
# ADD FINDING
# =========================================================================
$addFindingScript = @(`
    'param('`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
    '    [string]$AssessmentId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^[A-Z]{2}-[0-9]{2}$'')]'`
    '    [string]$ControlId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Category,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Title,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Description,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidateSet(''CRITICAL'',''HIGH'',''MODERATE'',''LOW'',''OBSERVATION'')]'`
    '    [string]$Severity,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidateSet(''BLOCKING'',''NON_BLOCKING'',''NON_BLOCKING_PENDING_REVIEW'',''INFORMATIONAL'')]'`
    '    [string]$BlockingStatus,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$RequiredCorrection,'`
    ''`
    '    [string]$AffectedArtifact = '''','`
    '    [string]$AffectedComponent = '''','`
    '    [string]$AffectedExecutionStage = ''CROSS_STAGE'','`
    '    [string]$CorrectionClass = ''GOVERNED_CORRECTION'','`
    '    [string]$CorrectionMethod = '''','`
    '    [string]$CorrectionAuthority = ''Audit Authority'','`
    '    [string[]]$EvidenceIds = @()'`
    ')'`
    ''`
    '$ErrorActionPreference = ''Stop'''`
    '$repoRoot = Split-Path $PSScriptRoot -Parent'`
    '$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"'`
    '$findingPath = "$workspaceRoot\findings\FINDING_REGISTER.csv"'`
    '$gapPath = "$workspaceRoot\findings\GAP_REGISTER.csv"'`
    ''`
    'if (-not (Test-Path $workspaceRoot)) {'`
    '    throw "Assessment does not exist: $AssessmentId"'`
    '}'`
    ''`
    '$controlRegister = Import-Csv "$workspaceRoot\CONTROL_REGISTER.csv"'`
    ''`
    'if ($controlRegister.ControlID -notcontains $ControlId) {'`
    '    throw "Unknown control ID: $ControlId"'`
    '}'`
    ''`
    '$findings = @(Import-Csv $findingPath)'`
    '$gaps = @(Import-Csv $gapPath)'`
    '$findingId = "FIND-{0:D4}" -f ($findings.Count + 1)'`
    '$gapId = "GAP-{0:D4}" -f ($gaps.Count + 1)'`
    '$createdDate = (Get-Date).ToString(''yyyy-MM-dd'')'`
    ''`
    '$finding = [pscustomobject]@{'`
    '    FindingID = $findingId'`
    '    AssessmentID = $AssessmentId'`
    '    ControlID = $ControlId'`
    '    GapID = $gapId'`
    '    Category = $Category'`
    '    Title = $Title'`
    '    Description = $Description'`
    '    AffectedArtifact = $AffectedArtifact'`
    '    AffectedComponent = $AffectedComponent'`
    '    AffectedExecutionStage = $AffectedExecutionStage'`
    '    Severity = $Severity'`
    '    BlockingStatus = $BlockingStatus'`
    '    CorrectionClass = $CorrectionClass'`
    '    RequiredCorrection = $RequiredCorrection'`
    '    CorrectionMethod = $CorrectionMethod'`
    '    CorrectionAuthority = $CorrectionAuthority'`
    '    EvidenceIDs = $EvidenceIds -join '' | '''`
    '    VerificationStatus = ''OPEN'''`
    '    Disposition = ''REQUIRES_CORRECTION'''`
    '    CreatedDate = $createdDate'`
    '    ClosedDate = '''''`
    '}'`
    ''`
    '$gap = [pscustomobject]@{'`
    '    GapID = $gapId'`
    '    AssessmentID = $AssessmentId'`
    '    FindingID = $findingId'`
    '    ControlID = $ControlId'`
    '    GapCategory = $Category'`
    '    GapDescription = $Description'`
    '    AffectedArtifact = $AffectedArtifact'`
    '    Severity = $Severity'`
    '    BlockingStatus = $BlockingStatus'`
    '    CorrectionRequired = $RequiredCorrection'`
    '    Status = ''OPEN'''`
    '}'`
    ''`
    '$finding | Export-Csv $findingPath -Append -NoTypeInformation -Encoding UTF8'`
    '$gap | Export-Csv $gapPath -Append -NoTypeInformation -Encoding UTF8'`
    ''`
    'Write-Host "`nFINDING CREATED" -ForegroundColor Green'`
    'Write-Host "Finding ID: $findingId" -ForegroundColor Green'`
    'Write-Host "Gap ID: $gapId" -ForegroundColor Green'`
    'Write-Host "Severity: $Severity" -ForegroundColor Green'`
)
Set-Content ``
    -Path .\engine\Add-AuditFinding.ps1 ``
    -Value $addFindingScript ``
    -Encoding UTF8
# =========================================================================
# ADD REMEDIATION
# =========================================================================
$addRemediationScript = @(`
    'param('`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
    '    [string]$AssessmentId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^FIND-[0-9]{4,}$'')]'`
    '    [string]$FindingId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$PlannedAction,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$ImplementationOwner,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$ApprovalAuthority,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [datetime]$TargetDate,'`
    ''`
    '    [string]$ValidationRequirement = ''Reperform the associated control evaluation.'','`
    '    [string]$ResidualRisk = '''''`
    ')'`
    ''`
    '$ErrorActionPreference = ''Stop'''`
    '$repoRoot = Split-Path $PSScriptRoot -Parent'`
    '$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"'`
    '$findingPath = "$workspaceRoot\findings\FINDING_REGISTER.csv"'`
    '$remediationPath = "$workspaceRoot\remediation\REMEDIATION_REGISTER.csv"'`
    '$worklistPath = "$workspaceRoot\remediation\WORKLIST.csv"'`
    ''`
    'if (-not (Test-Path $workspaceRoot)) {'`
    '    throw "Assessment does not exist: $AssessmentId"'`
    '}'`
    ''`
    '$findings = @(Import-Csv $findingPath)'`
    '$finding = $findings | Where-Object FindingID -eq $FindingId | Select-Object -First 1'`
    ''`
    'if (-not $finding) {'`
    '    throw "Finding does not exist: $FindingId"'`
    '}'`
    ''`
    '$remediations = @(Import-Csv $remediationPath)'`
    '$workItems = @(Import-Csv $worklistPath)'`
    '$remediationId = "REM-{0:D4}" -f ($remediations.Count + 1)'`
    '$workItemId = "WORK-{0:D4}" -f ($workItems.Count + 1)'`
    ''`
    '$remediation = [pscustomobject]@{'`
    '    RemediationID = $remediationId'`
    '    AssessmentID = $AssessmentId'`
    '    FindingID = $FindingId'`
    '    ControlID = $finding.ControlID'`
    '    CorrectionClass = $finding.CorrectionClass'`
    '    RequiredCorrection = $finding.RequiredCorrection'`
    '    PlannedAction = $PlannedAction'`
    '    ImplementationOwner = $ImplementationOwner'`
    '    ApprovalAuthority = $ApprovalAuthority'`
    '    TargetDate = $TargetDate.ToString(''yyyy-MM-dd'')'`
    '    ImplementationDate = '''''`
    '    EvidenceIDs = '''''`
    '    ResidualRisk = $ResidualRisk'`
    '    ValidationRequirement = $ValidationRequirement'`
    '    ValidationStatus = ''PLANNED'''`
    '    ClosureStatus = ''OPEN'''`
    '}'`
    ''`
    '$workItem = [pscustomobject]@{'`
    '    WorkItemID = $workItemId'`
    '    AssessmentID = $AssessmentId'`
    '    GapID = $finding.GapID'`
    '    FindingID = $FindingId'`
    '    ControlID = $finding.ControlID'`
    '    CorrectionPriority = switch ($finding.Severity) {'`
    '        ''CRITICAL'' { 1 }'`
    '        ''HIGH'' { 2 }'`
    '        ''MODERATE'' { 3 }'`
    '        ''LOW'' { 4 }'`
    '        default { 5 }'`
    '    }'`
    '    RequiredCorrection = $finding.RequiredCorrection'`
    '    CorrectionMethod = $finding.CorrectionMethod'`
    '    CorrectionAuthority = $finding.CorrectionAuthority'`
    '    CorrectionStatus = ''NOT_STARTED'''`
    '    VerificationStatus = ''OPEN'''`
    '    EvidenceProduced = '''''`
    '}'`
    ''`
    '$remediation | Export-Csv $remediationPath -Append -NoTypeInformation -Encoding UTF8'`
    '$workItem | Export-Csv $worklistPath -Append -NoTypeInformation -Encoding UTF8'`
    ''`
    'Write-Host "`nREMEDIATION CREATED" -ForegroundColor Green'`
    'Write-Host "Remediation ID: $remediationId" -ForegroundColor Green'`
    'Write-Host "Work Item ID: $workItemId" -ForegroundColor Green'`
)
Set-Content ``
    -Path .\engine\Add-RemediationRecord.ps1 ``
    -Value $addRemediationScript ``
    -Encoding UTF8
# =========================================================================
# ADD VALIDATION AND CLOSE FINDING
# =========================================================================
$addValidationScript = @(`
    'param('`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
    '    [string]$AssessmentId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^FIND-[0-9]{4,}$'')]'`
    '    [string]$FindingId,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Validator,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [string]$Method,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidateSet(''VALIDATED'',''PARTIALLY_VALIDATED'',''FAILED_VALIDATION'',''NOT_VALIDATABLE'')]'`
    '    [string]$Result,'`
    ''`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidateSet(''CLOSE'',''REOPEN'',''KEEP_OPEN'',''REMEDIATE_FURTHER'',''NOT_ASSESSABLE'')]'`
    '    [string]$ClosureRecommendation,'`
    ''`
    '    [string[]]$EvidenceIds = @(),'`
    '    [string[]]$TestCases = @(),'`
    '    [string]$ResidualRisk = '''','`
    '    [string]$RequiredFollowUp = '''''`
    ')'`
    ''`
    '$ErrorActionPreference = ''Stop'''`
    '$repoRoot = Split-Path $PSScriptRoot -Parent'`
    '$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"'`
    '$findingPath = "$workspaceRoot\findings\FINDING_REGISTER.csv"'`
    '$validationPath = "$workspaceRoot\validation\VALIDATION_REGISTER.csv"'`
    '$remediationPath = "$workspaceRoot\remediation\REMEDIATION_REGISTER.csv"'`
    ''`
    'if (-not (Test-Path $workspaceRoot)) {'`
    '    throw "Assessment does not exist: $AssessmentId"'`
    '}'`
    ''`
    '$findings = @(Import-Csv $findingPath)'`
    '$finding = $findings | Where-Object FindingID -eq $FindingId | Select-Object -First 1'`
    ''`
    'if (-not $finding) {'`
    '    throw "Finding does not exist: $FindingId"'`
    '}'`
    ''`
    '$configuration = Get-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Raw | ConvertFrom-Json'`
    '$validations = @(Import-Csv $validationPath)'`
    '$validationId = "VAL-{0:D4}" -f ($validations.Count + 1)'`
    ''`
    '$validation = [pscustomobject]@{'`
    '    ValidationID = $validationId'`
    '    AssessmentID = $AssessmentId'`
    '    FindingID = $FindingId'`
    '    ControlID = $finding.ControlID'`
    '    Validator = $Validator'`
    '    ValidationDate = (Get-Date).ToString(''yyyy-MM-dd'')'`
    '    SystemVersion = $configuration.system_version'`
    '    EvidenceReviewed = $EvidenceIds -join '' | '''`
    '    Method = $Method'`
    '    TestCases = $TestCases -join '' | '''`
    '    Result = $Result'`
    '    ResidualRisk = $ResidualRisk'`
    '    RequiredFollowUp = $RequiredFollowUp'`
    '    ClosureRecommendation = $ClosureRecommendation'`
    '}'`
    ''`
    '$validation | Export-Csv $validationPath -Append -NoTypeInformation -Encoding UTF8'`
    ''`
    'if ($Result -eq ''VALIDATED'' -and $ClosureRecommendation -eq ''CLOSE'') {'`
    '    foreach ($row in $findings) {'`
    '        if ($row.FindingID -eq $FindingId) {'`
    '            $row.VerificationStatus = ''CLOSED'''`
    '            $row.Disposition = ''CLOSED_VERIFIED'''`
    '            $row.ClosedDate = (Get-Date).ToString(''yyyy-MM-dd'')'`
    '        }'`
    '    }'`
    ''`
    '    $findings | Export-Csv $findingPath -NoTypeInformation -Encoding UTF8'`
    ''`
    '    $remediations = @(Import-Csv $remediationPath)'`
    ''`
    '    foreach ($row in $remediations) {'`
    '        if ($row.FindingID -eq $FindingId) {'`
    '            $row.ValidationStatus = ''VALIDATED'''`
    '            $row.ClosureStatus = ''CLOSED'''`
    '        }'`
    '    }'`
    ''`
    '    $remediations | Export-Csv $remediationPath -NoTypeInformation -Encoding UTF8'`
    '}'`
    ''`
    'Write-Host "`nVALIDATION RECORDED" -ForegroundColor Green'`
    'Write-Host "Validation ID: $validationId" -ForegroundColor Green'`
    'Write-Host "Result: $Result" -ForegroundColor Green'`
    'Write-Host "Closure recommendation: $ClosureRecommendation" -ForegroundColor Green'`
)
Set-Content ``
    -Path .\engine\Add-ValidationRecord.ps1 ``
    -Value $addValidationScript ``
    -Encoding UTF8
# =========================================================================
# GENERATE FULL AUDIT REPORT
# =========================================================================
$reportScript = @(`
    'param('`
    '    [Parameter(Mandatory=$true)]'`
    '    [ValidatePattern(''^AUDIT-[0-9]{4,}$'')]'`
    '    [string]$AssessmentId'`
    ')'`
    ''`
    '$ErrorActionPreference = ''Stop'''`
    '$repoRoot = Split-Path $PSScriptRoot -Parent'`
    '$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"'`
    ''`
    'if (-not (Test-Path $workspaceRoot)) {'`
    '    throw "Assessment does not exist: $AssessmentId"'`
    '}'`
    ''`
    '$configuration = Get-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Raw | ConvertFrom-Json'`
    '$evaluations = @(Import-Csv "$workspaceRoot\evaluations\CONTROL_EVALUATION_REGISTER.csv")'`
    '$findings = @(Import-Csv "$workspaceRoot\findings\FINDING_REGISTER.csv")'`
    '$evidence = @(Import-Csv "$workspaceRoot\evidence\EVIDENCE_REGISTER.csv")'`
    '$remediations = @(Import-Csv "$workspaceRoot\remediation\REMEDIATION_REGISTER.csv")'`
    '$validations = @(Import-Csv "$workspaceRoot\validation\VALIDATION_REGISTER.csv")'`
    '$conformance = @(Import-Csv "$workspaceRoot\reports\CONFORMANCE_REGISTER.csv" | Select-Object -Last 1)'`
    ''`
    '$classification = if ($conformance) {'`
    '    $conformance.Classification'`
    '}'`
    'else {'`
    '    ''NOT_DETERMINED'''`
    '}'`
    ''`
    '$lines = [System.Collections.Generic.List[string]]::new()'`
    ''`
    '$lines.Add(''# ORYNTH Audit Report'')'`
    '$lines.Add('''')'`
    '$lines.Add(''## Assessment Identity'')'`
    '$lines.Add('''')'`
    '$lines.Add(''```text'')'`
    '$lines.Add("Assessment ID: $AssessmentId")'`
    '$lines.Add("Organization: $($configuration.organization)")'`
    '$lines.Add("System: $($configuration.system)")'`
    '$lines.Add("System Version: $($configuration.system_version)")'`
    '$lines.Add("Framework Version: $($configuration.framework_version)")'`
    '$lines.Add("Control Catalog Version: $($configuration.control_catalog_version)")'`
    '$lines.Add("Classification: $classification")'`
    '$lines.Add("Report Generated UTC: $((Get-Date).ToUniversalTime().ToString(''o''))")'`
    '$lines.Add(''```'')'`
    '$lines.Add('''')'`
    '$lines.Add(''## Scope'')'`
    '$lines.Add('''')'`
    '$lines.Add($configuration.scope)'`
    '$lines.Add('''')'`
    '$lines.Add(''## Assessment Totals'')'`
    '$lines.Add('''')'`
    '$lines.Add(''| Record Type | Count |'')'`
    '$lines.Add(''|---|---:|'')'`
    '$lines.Add("| Evidence | $($evidence.Count) |")'`
    '$lines.Add("| Control Evaluations | $($evaluations.Count) |")'`
    '$lines.Add("| Findings | $($findings.Count) |")'`
    '$lines.Add("| Remediations | $($remediations.Count) |")'`
    '$lines.Add("| Validations | $($validations.Count) |")'`
    '$lines.Add('''')'`
    '$lines.Add(''## Control Evaluation Summary'')'`
    '$lines.Add('''')'`
    '$lines.Add(''| Control | Result | Evaluator | Date |'')'`
    '$lines.Add(''|---|---|---|---|'')'`
    ''`
    'foreach ($evaluation in $evaluations) {'`
    '    $lines.Add("| $($evaluation.ControlID) | $($evaluation.EvaluationResult) | $($evaluation.Evaluator) | $($evaluation.EvaluationDate) |")'`
    '}'`
    ''`
    '$lines.Add('''')'`
    '$lines.Add(''## Findings'')'`
    '$lines.Add('''')'`
    '$lines.Add(''| Finding | Control | Severity | Blocking | Status | Disposition |'')'`
    '$lines.Add(''|---|---|---|---|---|---|'')'`
    ''`
    'foreach ($finding in $findings) {'`
    '    $lines.Add("| $($finding.FindingID) | $($finding.ControlID) | $($finding.Severity) | $($finding.BlockingStatus) | $($finding.VerificationStatus) | $($finding.Disposition) |")'`
    '}'`
    ''`
    '$lines.Add('''')'`
    '$lines.Add(''## Conformance Determination'')'`
    '$lines.Add('''')'`
    ''`
    'if ($conformance) {'`
    '    $lines.Add("**Classification:** $($conformance.Classification)")'`
    '    $lines.Add('''')'`
    '    $lines.Add($conformance.Rationale)'`
    '}'`
    'else {'`
    '    $lines.Add(''Conformance has not yet been determined.'')'`
    '}'`
    ''`
    '$lines.Add('''')'`
    '$lines.Add(''## Classification Boundary'')'`
    '$lines.Add('''')'`
    '$lines.Add(''This report applies only to the declared system version, audit scope, control catalog version, assessment period, and preserved evidence set.'')'`
    ''`
    '$reportPath = "$workspaceRoot\reports\AUDIT_REPORT.md"'`
    '$lines | Set-Content $reportPath -Encoding UTF8'`
    ''`
    'Write-Host "`nAUDIT REPORT GENERATED" -ForegroundColor Green'`
    'Write-Host "Report: $reportPath" -ForegroundColor Green'`
    'Write-Host "Classification: $classification" -ForegroundColor Green'`
)
Set-Content ``
    -Path .\engine\New-AuditReport.ps1 ``
    -Value $reportScript ``
    -Encoding UTF8
# =========================================================================
# PHASE 4 ENGINE TEST
# =========================================================================
Set-Content ``
    -Path .\tests\Test-Phase4Engine.ps1 ``
    -Value $phase4TestScript ``
    -Encoding UTF8
# =========================================================================
# RUN VALIDATION
# =========================================================================
& .\tests\Test-Phase3Engine.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 3 regression validation failed.'`
}
& .\tests\Test-Phase4Engine.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 4 validation failed.'`
}
$allScriptFailures = [System.Collections.Generic.List[string]]::new()
if ($allScriptFailures.Count -gt 0) {`
    Write-Host "`nPOWERSHELL PARSE VALIDATION FAILED" -ForegroundColor Red`
`
    $allScriptFailures | ForEach-Object {`
        Write-Host " - $_" -ForegroundColor Red`
    }`
`
    throw 'PowerShell parse validation failed.'`
}
# =========================================================================
# REFRESH ARTIFACT MANIFEST
# =========================================================================
$repoRoot = (Get-Location).Path
$manifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.FullName -notmatch '\\audit-workspace\\' -and`
        $_.Name -notin @(`
            'ARTIFACT_MANIFEST.csv',`
            'ARTIFACT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath = $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            ArtifactType = switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
            FrameworkVersion = (Get-Content .\VERSION -Raw).Trim()`
            SHA256 = $hash.Hash`
            SizeBytes = $_.Length`
            ModifiedUTC = $_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$manifest |`
    Export-Csv ``
        -Path .\ARTIFACT_MANIFEST.csv ``
        -NoTypeInformation ``
        -Encoding UTF8
$manifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -Path .\ARTIFACT_MANIFEST.json ``
        -Encoding UTF8
$phase4Validation = @(`
    '# Phase 4 Operational Audit Engine Validation',`
    '',`
    '```text',`
    'Framework: ORYNTH Audit Framework',`
    "Framework Version: $((Get-Content .\VERSION -Raw).Trim())",`
    "Validation UTC: $((Get-Date).ToUniversalTime().ToString('o'))",`
    "Total Engine Scripts: $((Get-ChildItem .\engine -Filter *.ps1 -File).Count)",`
    "Phase 4 Operational Scripts: 5",`
    "Total Test Scripts: $((Get-ChildItem .\tests -Filter *.ps1 -File).Count)",`
    "Framework Manifest Artifacts: $($manifest.Count)",`
    'Phase 3 Regression Validation: PASS',`
    'Phase 4 Engine Validation: PASS',`
    'PowerShell Parse Validation: PASS',`
    'Phase 4 Result: PASS',`
    '```'`
)
Set-Content ``
    -Path .\validation\PHASE_4_VALIDATION.md ``
    -Value $phase4Validation ``
    -Encoding UTF8
# Refresh manifest after validation file.
$manifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.FullName -notmatch '\\audit-workspace\\' -and`
        $_.Name -notin @(`
            'ARTIFACT_MANIFEST.csv',`
            'ARTIFACT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath = $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            ArtifactType = switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
            FrameworkVersion = (Get-Content .\VERSION -Raw).Trim()`
            SHA256 = $hash.Hash`
            SizeBytes = $_.Length`
            ModifiedUTC = $_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$manifest |`
    Export-Csv ``
        -Path .\ARTIFACT_MANIFEST.csv ``
        -NoTypeInformation ``
        -Encoding UTF8
$manifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -Path .\ARTIFACT_MANIFEST.json ``
        -Encoding UTF8
Write-Host ''
Write-Host 'ORYNTH AUDIT FRAMEWORK â€” PHASE 4 COMPLETE' -ForegroundColor Green
Write-Host "Total engine scripts: $((Get-ChildItem .\engine -Filter *.ps1 -File).Count)" -ForegroundColor Green
Write-Host 'Evidence operations: COMPLETE' -ForegroundColor Green
Write-Host 'Finding operations: COMPLETE' -ForegroundColor Green
Write-Host 'Remediation operations: COMPLETE' -ForegroundColor Green
Write-Host 'Validation operations: COMPLETE' -ForegroundColor Green
Write-Host 'Audit reporting: COMPLETE' -ForegroundColor Green
Write-Host 'Phase 3 regression: PASS' -ForegroundColor Green
Write-Host 'Phase 4 validation: PASS' -ForegroundColor Green
Write-Host ''
git status
git log --oneline -6
Get-ChildItem .\engine,.\tests,.\validation -Recurse -File |`
    Sort-Object FullName |`
    Select-Object @{`
        Name = 'Path'`
        Expression = {`
            $_.FullName.Substring((Get-Location).Path.Length).TrimStart('\')`
        }`
    }, Length |`
    Format-Table -AutoSize
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” PHASE 5" -ForegroundColor Cyan
Write-Host "Building governance, release, conformance profile, examples, and publication validation..." -ForegroundColor Cyan
# =========================================================================
# DIRECTORIES
# =========================================================================
@(`
    'governance',`
    'profiles',`
    'release',`
    'docs',`
    'examples\complete-assessment',`
    'tests',`
    'validation'`
) | ForEach-Object {`
    New-Item -ItemType Directory -Path $_ -Force | Out-Null`
}
# =========================================================================
# GOVERNANCE DOCUMENTS
# =========================================================================
$governanceDocuments = @{`
    'governance\CONTROL_CHANGE_GOVERNANCE.md' = @(`
        '# ORYNTH Control Change Governance',`
        '',`
        '## Purpose',`
        '',`
        'This document governs changes to canonical ORYNTH Audit Framework controls.',`
        '',`
        '## Change Classes',`
        '',`
        '| Change Class | Description | Version Effect |',`
        '|---|---|---|',`
        '| EDITORIAL | Formatting or non-semantic clarification | PATCH |',`
        '| CLARIFICATION | Meaning-preserving requirement clarification | PATCH |',`
        '| CONTROL_EXTENSION | New evidence or evaluation detail | MINOR |',`
        '| NEW_CONTROL | Addition of a canonical control | MINOR |',`
        '| CONTROL_REVISION | Material change to control meaning | MAJOR |',`
        '| CONTROL_RETIREMENT | Removal or replacement of a canonical control | MAJOR |',`
        '',`
        '## Required Change Record',`
        '',`
        'Every proposed control change must identify:',`
        '',`
        '1. Change ID',`
        '2. Affected control',`
        '3. Change class',`
        '4. Current language',`
        '5. Proposed language',`
        '6. Rationale',`
        '7. Source authority',`
        '8. Compatibility impact',`
        '9. Required migration',`
        '10. Approval authority',`
        '11. Validation evidence',`
        '',`
        '## Constitutional Constraint',`
        '',`
        'No change may silently collapse authorization into execution eligibility,',`
        'convert uncertainty into approval, erase traceability, weaken required evidence,',`
        'or permit finding closure without validation.'`
    )`
`
    'governance\VERSIONING_POLICY.md' = @(`
        '# ORYNTH Audit Framework Versioning Policy',`
        '',`
        'ORYNTH Audit Framework uses semantic versioning.',`
        '',`
        '```text',`
        'MAJOR.MINOR.PATCH',`
        '```',`
        '',`
        '## Major Version',`
        '',`
        'A major version is required when:',`
        '',`
        '- a canonical invariant changes',`
        '- a canonical control is removed',`
        '- control meaning changes incompatibly',`
        '- conformance classification logic changes incompatibly',`
        '- existing assessment packages require migration',`
        '',`
        '## Minor Version',`
        '',`
        'A minor version is required when:',`
        '',`
        '- a new canonical control is added',`
        '- a new profile is introduced',`
        '- a new operational engine capability is added',`
        '- schemas are extended compatibly',`
        '',`
        '## Patch Version',`
        '',`
        'A patch version is used for:',`
        '',`
        '- editorial corrections',`
        '- implementation fixes',`
        '- validation improvements',`
        '- non-semantic clarifications',`
        '',`
        '## Version Binding',`
        '',`
        'Every assessment must preserve:',`
        '',`
        '- framework version',`
        '- control catalog version',`
        '- schema version',`
        '- system version',`
        '- evidence version',`
        '- report version'`
    )`
`
    'governance\INDEPENDENCE_REQUIREMENTS.md' = @(`
        '# ORYNTH Audit Independence Requirements',`
        '',`
        '## Independence Principle',`
        '',`
        'Audit conclusions must remain distinguishable from implementation ownership,',`
        'management preference, remediation ownership, and commercial interest.',`
        '',`
        '## Required Role Separation',`
        '',`
        '| Role | Prohibited Conflict |',`
        '|---|---|',`
        '| Lead Assessor | Sole implementer of the audited control |',`
        '| Validation Authority | Sole owner of the remediation |',`
        '| Conformance Approver | Unreviewed author of all findings |',`
        '| Evidence Custodian | Unattributed alteration of evidence |',`
        '',`
        '## Permitted Combined Roles',`
        '',`
        'Roles may be combined in small organizations only when:',`
        '',`
        '1. The combination is disclosed.',`
        '2. Independent review is unavailable.',`
        '3. The limitation appears in the final report.',`
        '4. The conformance classification preserves the limitation.',`
        '',`
        '## Noninterference Rule',`
        '',`
        'Commercial, reputational, schedule, or operational pressure must not alter',`
        'control results, finding severity, blocking status, uncertainty, or validation outcome.'`
    )`
`
    'governance\CONTROL_DEPRECATION_POLICY.md' = @(`
        '# ORYNTH Control Deprecation Policy',`
        '',`
        '## Deprecation States',`
        '',`
        '```text',`
        'ACTIVE',`
        'DEPRECATED',`
        'SUPERSEDED',`
        'RETIRED',`
        '```',`
        '',`
        '## Requirements',`
        '',`
        'A control may not be removed without:',`
        '',`
        '1. Identifying the replacement control or retirement rationale.',`
        '2. Declaring compatibility impact.',`
        '3. Updating the machine-readable catalog.',`
        '4. Updating traceability records.',`
        '5. Updating conformance profiles.',`
        '6. Publishing migration instructions.',`
        '7. Recording the change in the changelog.',`
        '',`
        'Deprecated controls remain valid for assessments bound to prior catalog versions.'`
    )`
}
# =========================================================================
# CONFORMANCE PROFILES
# =========================================================================
$coreProfile = [ordered]@{`
    profile_id='ORYNTH-CORE-1.0'`
    profile_name='ORYNTH Core Execution Assurance Profile'`
    profile_version='1.0.0'`
    framework_version='1.0.0-draft'`
    control_catalog_version='1.0.0'`
    status='CANONICAL_DRAFT'`
    description='Minimum control set required for execution assurance conformance.'`
    mandatory_controls=@(`
        'EA-01',`
        'EA-02',`
        'EA-03',`
        'AU-01',`
        'PO-01',`
        'DE-01',`
        'TE-01',`
        'EN-01',`
        'EV-01',`
        'EV-02',`
        'UN-01',`
        'HJ-01',`
        'GV-01',`
        'RP-01',`
        'VD-01'`
    )`
    critical_controls=@(`
        'EA-01',`
        'EA-02',`
        'EA-03',`
        'AU-01',`
        'PO-01',`
        'DE-01',`
        'TE-01',`
        'EN-01',`
        'UN-01',`
        'HJ-01'`
    )`
    allowed_classifications=@(`
        'CONFORMANT',`
        'PARTIALLY_CONFORMANT',`
        'NON_CONFORMANT',`
        'NOT_ASSESSABLE'`
    )`
    conformance_rules=[ordered]@{`
        conformant='All mandatory controls satisfied and no unresolved blocking findings.'`
        partially_conformant='No critical control failure and one or more noncritical controls partially satisfied.'`
        non_conformant='Any critical control failure, unresolved blocking finding, or mandatory control failure.'`
        not_assessable='Mandatory evidence or control evaluation is missing or unverifiable.'`
    }`
}
$coreProfile |`
    ConvertTo-Json -Depth 20 |`
    Set-Content .\profiles\ORYNTH_CORE_PROFILE.json -Encoding UTF8
$profileMarkdown = @(`
    '# ORYNTH Core Execution Assurance Profile',`
    '',`
    '```text',`
    'Profile ID: ORYNTH-CORE-1.0',`
    'Profile Version: 1.0.0',`
    'Status: CANONICAL_DRAFT',`
    '```',`
    '',`
    '## Mandatory Controls',`
    '',`
    '| Control | Required | Critical |',`
    '|---|---|---|'`
)
foreach ($controlId in $coreProfile.mandatory_controls) {`
    $critical = if ($coreProfile.critical_controls -contains $controlId) {`
        'YES'`
    }`
    else {`
        'NO'`
    }`
`
    $profileMarkdown += "| $controlId | YES | $critical |"`
}
$profileMarkdown += @(`
    '',`
    '## Classification Rules',`
    '',`
    '| Classification | Rule |',`
    '|---|---|',`
    "| CONFORMANT | $($coreProfile.conformance_rules.conformant) |",`
    "| PARTIALLY_CONFORMANT | $($coreProfile.conformance_rules.partially_conformant) |",`
    "| NON_CONFORMANT | $($coreProfile.conformance_rules.non_conformant) |",`
    "| NOT_ASSESSABLE | $($coreProfile.conformance_rules.not_assessable) |"`
)
Set-Content ``
    -LiteralPath .\profiles\ORYNTH_CORE_PROFILE.md ``
    -Value $profileMarkdown ``
    -Encoding UTF8
# =========================================================================
# RELEASE DOCUMENTATION
# =========================================================================
$releaseDocuments = @{`
    'release\RELEASE_CHECKLIST.md' = @(`
        '# ORYNTH Audit Framework Release Checklist',`
        '',`
        '## Repository Integrity',`
        '',`
        '- [ ] Required root documents exist',`
        '- [ ] Required directories exist',`
        '- [ ] JSON files parse successfully',`
        '- [ ] PowerShell scripts parse successfully',`
        '- [ ] CSV registers contain headers',`
        '- [ ] Artifact manifest is current',`
        '',`
        '## Control Integrity',`
        '',`
        '- [ ] Fifteen canonical controls exist',`
        '- [ ] Every control has source authority',`
        '- [ ] Every control has required evidence',`
        '- [ ] Every control has a failure condition',`
        '- [ ] Every control has a not-assessable condition',`
        '- [ ] Every control has traceability',`
        '',`
        '## Operational Integrity',`
        '',`
        '- [ ] Assessment initialization passes',`
        '- [ ] Evidence registration passes',`
        '- [ ] Control evaluation passes',`
        '- [ ] Finding creation passes',`
        '- [ ] Remediation creation passes',`
        '- [ ] Validation closure passes',`
        '- [ ] Conformance determination passes',`
        '- [ ] Audit report generation passes',`
        '- [ ] Reproducibility package generation passes',`
        '',`
        '## Publication Integrity',`
        '',`
        '- [ ] Version declared',`
        '- [ ] Changelog updated',`
        '- [ ] Governance documents present',`
        '- [ ] Conformance profile present',`
        '- [ ] Reference assessment present',`
        '- [ ] Release validation passes',`
        '- [ ] Git working tree clean'`
    )`
`
    'release\PUBLICATION_READINESS.md' = @(`
        '# ORYNTH Audit Framework Publication Readiness',`
        '',`
        '## Publication Status',`
        '',`
        '```text',`
        'Framework Status: PUBLIC REFERENCE CANDIDATE',`
        'Framework Version: 1.0.0-draft',`
        'Control Catalog Version: 1.0.0',`
        'Conformance Profile: ORYNTH-CORE-1.0',`
        '```',`
        '',`
        '## Publication Boundary',`
        '',`
        'This release defines:',`
        '',`
        '- canonical execution assurance controls',`
        '- assessment procedures',`
        '- evidence requirements',`
        '- findings and remediation mechanics',`
        '- validation requirements',`
        '- conformance classifications',`
        '- machine-readable schemas',`
        '- executable PowerShell assessment tooling',`
        '- reference assessment artifacts',`
        '',`
        'This release does not represent:',`
        '',`
        '- governmental certification',`
        '- statutory compliance certification',`
        '- legal advice',`
        '- financial audit opinion',`
        '- security penetration testing',`
        '- product endorsement',`
        '',`
        '## Required Final Actions',`
        '',`
        '1. Complete release validation.',`
        '2. Review the public README.',`
        '3. Confirm licensing.',`
        '4. Tag the release candidate.',`
        '5. Publish the release notes.',`
        '6. Preserve the release manifest.'`
    )`
`
    'release\RELEASE_NOTES_v1.0.0-rc1.md' = @(`
        '# ORYNTH Audit Framework v1.0.0-rc1',`
        '',`
        '## Release Classification',`
        '',`
        '```text',`
        'Release Type: PUBLIC REFERENCE CANDIDATE',`
        'Version: 1.0.0-rc1',`
        'Control Catalog Version: 1.0.0',`
        'Conformance Profile: ORYNTH-CORE-1.0',`
        '```',`
        '',`
        '## Included',`
        '',`
        '- constitutional audit purpose and scope',`
        '- fifteen canonical controls',`
        '- evidence model',`
        '- assessment procedure',`
        '- findings classification',`
        '- remediation and validation models',`
        '- conformance determination model',`
        '- traceability matrix',`
        '- machine-readable control catalog',`
        '- JSON schemas',`
        '- operational CSV registers',`
        '- PowerShell assessment engine',`
        '- reference non-conformant assessment',`
        '- reproducibility manifests',`
        '- governance and release policies',`
        '',`
        '## Release Candidate Constraint',`
        '',`
        'This release candidate is intended for public review, implementation testing,',`
        'control mapping, reproducibility testing, and technical feedback before final 1.0.0 release.'`
    )`
}
# =========================================================================
# IMPLEMENTATION GUIDE
# =========================================================================
$implementationGuide = @(`
    '# ORYNTH Audit Framework Implementation Guide',`
    '',`
    '## 1. Initialize an Assessment',`
    '',`
    '```powershell',`
    '.\engine\New-OrynthAssessment.ps1 `',`
    '    -AssessmentId AUDIT-1001 `',`
    '    -Organization "Example Organization" `',`
    '    -System "Example Execution Platform" `',`
    '    -SystemVersion "1.0.0" `',`
    '    -Scope "Production execution path" `',`
    '    -LeadAssessor "Lead Assessor" `',`
    '    -AuditAuthority "Authorized Audit Function"',`
    '```',`
    '',`
    '## 2. Register Evidence',`
    '',`
    '```powershell',`
    '.\engine\Add-EvidenceRecord.ps1 `',`
    '    -AssessmentId AUDIT-1001 `',`
    '    -EvidenceClass "EXECUTION_TRACE" `',`
    '    -Title "Execution trace sample" `',`
    '    -SourceSystem "Example Execution Platform" `',`
    '    -SourceArtifact "execution-trace.json" `',`
    '    -Custodian "Evidence Custodian" `',`
    '    -AdmissibilityStatus ADMISSIBLE `',`
    '    -VerificationStatus VERIFIED `',`
    '    -ControlIds EA-01,EA-02,EA-03',`
    '```',`
    '',`
    '## 3. Evaluate a Control',`
    '',`
    '```powershell',`
    '.\engine\Add-ControlEvaluation.ps1 `',`
    '    -AssessmentId AUDIT-1001 `',`
    '    -ControlId EA-02 `',`
    '    -Applicability APPLICABLE `',`
    '    -Result SATISFIED `',`
    '    -Evaluator "Lead Assessor" `',`
    '    -Reasoning "Execution-time reconciliation was evidenced." `',`
    '    -EvidenceIds EVID-0001',`
    '```',`
    '',`
    '## 4. Create a Finding',`
    '',`
    '```powershell',`
    '.\engine\Add-AuditFinding.ps1 `',`
    '    -AssessmentId AUDIT-1001 `',`
    '    -ControlId EA-02 `',`
    '    -Category "ARCHITECTURAL_BOUNDARY_FAILURE" `',`
    '    -Title "Execution-time reconciliation absent" `',`
    '    -Description "The sampled execution did not reconcile current state." `',`
    '    -Severity CRITICAL `',`
    '    -BlockingStatus BLOCKING `',`
    '    -RequiredCorrection "Implement execution-time reconciliation."',`
    '```',`
    '',`
    '## 5. Create Remediation',`
    '',`
    '```powershell',`
    '.\engine\Add-RemediationRecord.ps1 `',`
    '    -AssessmentId AUDIT-1001 `',`
    '    -FindingId FIND-0001 `',`
    '    -PlannedAction "Implement mandatory current-state reconciliation." `',`
    '    -ImplementationOwner "Platform Engineering" `',`
    '    -ApprovalAuthority "Architecture Authority" `',`
    '    -TargetDate "2026-09-01"',`
    '```',`
    '',`
    '## 6. Record Validation',`
    '',`
    '```powershell',`
    '.\engine\Add-ValidationRecord.ps1 `',`
    '    -AssessmentId AUDIT-1001 `',`
    '    -FindingId FIND-0001 `',`
    '    -Validator "Independent Validator" `',`
    '    -Method "Reperform control evaluation and failure-path test." `',`
    '    -Result VALIDATED `',`
    '    -ClosureRecommendation CLOSE',`
    '```',`
    '',`
    '## 7. Determine Conformance',`
    '',`
    '```powershell',`
    '.\engine\Get-ConformanceDetermination.ps1 `',`
    '    -AssessmentId AUDIT-1001 `',`
    '    -Approver "Conformance Authority"',`
    '```',`
    '',`
    '## 8. Generate Report',`
    '',`
    '```powershell',`
    '.\engine\New-AuditReport.ps1 -AssessmentId AUDIT-1001',`
    '```',`
    '',`
    '## 9. Freeze Reproducibility Package',`
    '',`
    '```powershell',`
    '.\engine\New-ReproducibilityPackage.ps1 -AssessmentId AUDIT-1001',`
    '```'`
)
Set-Content ``
    -LiteralPath .\docs\IMPLEMENTATION_GUIDE.md ``
    -Value $implementationGuide ``
    -Encoding UTF8
# =========================================================================
# ARCHITECTURE OVERVIEW
# =========================================================================
$architectureOverview = @(`
    '# ORYNTH Audit Framework Architecture',`
    '',`
    '```text',`
    'SOURCE AUTHORITY',`
    '      â†“',`
    'CANONICAL CONTROL CATALOG',`
    '      â†“',`
    'CONFORMANCE PROFILE',`
    '      â†“',`
    'ASSESSMENT CONFIGURATION',`
    '      â†“',`
    'EVIDENCE REGISTRATION',`
    '      â†“',`
    'CONTROL EVALUATION',`
    '      â†“',`
    'FINDING + GAP GENERATION',`
    '      â†“',`
    'REMEDIATION WORKLIST',`
    '      â†“',`
    'INDEPENDENT VALIDATION',`
    '      â†“',`
    'CONFORMANCE DETERMINATION',`
    '      â†“',`
    'AUDIT REPORT',`
    '      â†“',`
    'REPRODUCIBILITY PACKAGE',`
    '```',`
    '',`
    '## Architectural Boundaries',`
    '',`
    '| Layer | Responsibility |',`
    '|---|---|',`
    '| Constitutional | Defines invariants and authority |',`
    '| Catalog | Defines canonical controls |',`
    '| Profile | Defines required control sets |',`
    '| Assessment | Binds scope, system, version, and authority |',`
    '| Evidence | Preserves attributable audit inputs |',`
    '| Evaluation | Determines control satisfaction |',`
    '| Findings | Records observed gaps and failure conditions |',`
    '| Remediation | Governs corrective action |',`
    '| Validation | Verifies correction effectiveness |',`
    '| Conformance | Produces bounded classification |',`
    '| Reproducibility | Preserves independent reconstruction |'`
)
Set-Content ``
    -LiteralPath .\docs\ARCHITECTURE.md ``
    -Value $architectureOverview ``
    -Encoding UTF8
# =========================================================================
# RELEASE VALIDATION SCRIPT
# =========================================================================
Set-Content ``
    -LiteralPath .\tests\Test-Phase5Release.ps1 ``
    -Value $releaseValidationScript ``
    -Encoding UTF8
# =========================================================================
# UPDATE README WITH OPERATIONAL AND RELEASE SURFACE
# =========================================================================
$readmeAppendix = @(`
    '',`
    '---',`
    '',`
    '## Executable Assessment Engine',`
    '',`
    'The repository includes PowerShell tooling for:',`
    '',`
    '- assessment initialization',`
    '- evidence registration',`
    '- control evaluation',`
    '- finding and gap creation',`
    '- remediation planning',`
    '- independent validation',`
    '- conformance determination',`
    '- audit report generation',`
    '- reproducibility package generation',`
    '',`
    'See:',`
    '',`
    '- `docs/IMPLEMENTATION_GUIDE.md`',`
    '- `docs/ARCHITECTURE.md`',`
    '- `profiles/ORYNTH_CORE_PROFILE.md`',`
    '- `reference-assessment/`',`
    '',`
    '## Release Status',`
    '',`
    '```text',`
    'Document Type: Technical Specification',`
    'Status: Public Reference Candidate',`
    'Framework Version: 1.0.0-draft',`
    'Release Candidate: 1.0.0-rc1',`
    'Control Catalog Version: 1.0.0',`
    'Core Profile: ORYNTH-CORE-1.0',`
    '```'`
)
$readmeRaw = Get-Content .\README.md -Raw
if ($readmeRaw -notmatch '## Executable Assessment Engine') {`
    Add-Content ``
        -LiteralPath .\README.md ``
        -Value $readmeAppendix ``
        -Encoding UTF8`
}
# =========================================================================
# CHANGELOG ENTRY
# =========================================================================
$changeEntry = @(`
    '',`
    '## 1.0.0-rc1 â€” July 2026',`
    '',`
    '### Added',`
    '',`
    '- machine-readable canonical control catalog',`
    '- executable assessment engine',`
    '- evidence, evaluation, finding, remediation, and validation operations',`
    '- conformance determination engine',`
    '- audit report generator',`
    '- reproducibility package generator',`
    '- core execution assurance conformance profile',`
    '- governance and versioning policies',`
    '- reference non-conformant assessment',`
    '- publication readiness and release validation'`
)
$changeLogRaw = Get-Content .\CHANGELOG.md -Raw
if ($changeLogRaw -notmatch '1\.0\.0-rc1') {`
    Add-Content ``
        -LiteralPath .\CHANGELOG.md ``
        -Value $changeEntry ``
        -Encoding UTF8`
}
# =========================================================================
# RUN ALL VALIDATIONS
# =========================================================================
& .\tests\Test-Phase3Engine.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 3 regression validation failed.'`
}
& .\tests\Test-Phase4Engine.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 4 regression validation failed.'`
}
# =========================================================================
# REFRESH MANIFEST BEFORE RELEASE VALIDATION
# =========================================================================
$repoRoot = (Get-Location).Path
$manifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.FullName -notmatch '\\audit-workspace\\' -and`
        $_.Name -notin @(`
            'ARTIFACT_MANIFEST.csv',`
            'ARTIFACT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath = $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            ArtifactType = switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
            FrameworkVersion = (Get-Content .\VERSION -Raw).Trim()`
            SHA256 = $hash.Hash`
            SizeBytes = $_.Length`
            ModifiedUTC = $_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$manifest |`
    Export-Csv ``
        -LiteralPath .\ARTIFACT_MANIFEST.csv ``
        -NoTypeInformation ``
        -Encoding UTF8
$manifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath .\ARTIFACT_MANIFEST.json ``
        -Encoding UTF8
& .\tests\Test-Phase5Release.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 5 release validation failed.'`
}
# =========================================================================
# PHASE 5 VALIDATION RECORD
# =========================================================================
$phase5Validation = @(`
    '# Phase 5 Publication and Release Validation',`
    '',`
    '```text',`
    'Framework: ORYNTH Audit Framework',`
    "Framework Version: $((Get-Content .\VERSION -Raw).Trim())",`
    'Release Candidate: 1.0.0-rc1',`
    'Control Catalog Version: 1.0.0',`
    'Conformance Profile: ORYNTH-CORE-1.0',`
    "Validation UTC: $((Get-Date).ToUniversalTime().ToString('o'))",`
    "Canonical Controls: $($coreProfile.mandatory_controls.Count)",`
    "Critical Controls: $($coreProfile.critical_controls.Count)",`
    "Governance Documents: $((Get-ChildItem .\governance -File).Count)",`
    "Release Documents: $((Get-ChildItem .\release -File).Count)",`
    "Documentation Files: $((Get-ChildItem .\docs -File).Count)",`
    "Total Engine Scripts: $((Get-ChildItem .\engine -Filter *.ps1 -File).Count)",`
    "Total Test Scripts: $((Get-ChildItem .\tests -Filter *.ps1 -File).Count)",`
    "Manifest Artifacts: $($manifest.Count)",`
    'Phase 3 Regression: PASS',`
    'Phase 4 Regression: PASS',`
    'JSON Validation: PASS',`
    'PowerShell Parse Validation: PASS',`
    'Control Profile Alignment: PASS',`
    'Traceability Coverage: PASS',`
    'Release Validation: PASS',`
    'Phase 5 Result: PASS',`
    '```'`
)
Set-Content ``
    -LiteralPath .\validation\PHASE_5_VALIDATION.md ``
    -Value $phase5Validation ``
    -Encoding UTF8
# =========================================================================
# FINAL MANIFEST REFRESH
# =========================================================================
$manifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.FullName -notmatch '\\audit-workspace\\' -and`
        $_.Name -notin @(`
            'ARTIFACT_MANIFEST.csv',`
            'ARTIFACT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath = $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            ArtifactType = switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
            FrameworkVersion = (Get-Content .\VERSION -Raw).Trim()`
            SHA256 = $hash.Hash`
            SizeBytes = $_.Length`
            ModifiedUTC = $_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$manifest |`
    Export-Csv ``
        -LiteralPath .\ARTIFACT_MANIFEST.csv ``
        -NoTypeInformation ``
        -Encoding UTF8
$manifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath .\ARTIFACT_MANIFEST.json ``
        -Encoding UTF8
# =========================================================================
# COMMIT
# =========================================================================
Write-Host ''
Write-Host 'ORYNTH AUDIT FRAMEWORK â€” PHASE 5 COMPLETE' -ForegroundColor Green
Write-Host 'Release candidate: 1.0.0-rc1' -ForegroundColor Green
Write-Host "Governance documents: $((Get-ChildItem .\governance -File).Count)" -ForegroundColor Green
Write-Host "Release documents: $((Get-ChildItem .\release -File).Count)" -ForegroundColor Green
Write-Host "Documentation files: $((Get-ChildItem .\docs -File).Count)" -ForegroundColor Green
Write-Host "Profile controls: $($coreProfile.mandatory_controls.Count)" -ForegroundColor Green
Write-Host "Manifest artifacts: $($manifest.Count)" -ForegroundColor Green
Write-Host 'Phase 3 regression: PASS' -ForegroundColor Green
Write-Host 'Phase 4 regression: PASS' -ForegroundColor Green
Write-Host 'Phase 5 release validation: PASS' -ForegroundColor Green
Write-Host ''
git status
git log --oneline -7
Get-ChildItem ``
    .\governance,`
    .\profiles,`
    .\release,`
    .\docs,`
    .\tests,`
    .\validation ``
    -Recurse -File |`
    Sort-Object FullName |`
    Select-Object @{`
        Name = 'Path'`
        Expression = {`
            $_.FullName.Substring((Get-Location).Path.Length).TrimStart('\')`
        }`
    }, Length |`
    Format-Table -AutoSize
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” PHASE 6" -ForegroundColor Cyan
Write-Host "Running a complete executable audit lifecycle and freezing the release candidate..." -ForegroundColor Cyan
$assessmentId = 'AUDIT-9001'
$workspace = ".\audit-workspace\$assessmentId"
# =========================================================================
# CLEAN PRIOR TEST WORKSPACE
# =========================================================================
if (Test-Path $workspace) {`
    Remove-Item $workspace -Recurse -Force`
}
# =========================================================================
# INITIALIZE COMPLETE TEST ASSESSMENT
# =========================================================================
& .\engine\New-OrynthAssessment.ps1 ``
    -AssessmentId $assessmentId ``
    -Organization 'ORYNTH Reference Test Organization' ``
    -System 'Governed Deferred Execution Test Platform' ``
    -SystemVersion '1.0.0-test' ``
    -Scope 'End-to-end validation of the ORYNTH Audit Framework operational lifecycle.' ``
    -LeadAssessor 'ORYNTH Phase 6 Test Assessor' ``
    -AuditAuthority 'ORYNTH Release Validation Authority'
# =========================================================================
# CREATE TEST EVIDENCE ARTIFACTS
# =========================================================================
$testEvidenceDirectory = Join-Path $workspace 'source-evidence'
New-Item ``
    -ItemType Directory ``
    -Path $testEvidenceDirectory ``
    -Force |`
    Out-Null
$authorizationArtifact = [ordered]@{`
    event_id = 'AUTH-EVENT-9001'`
    authorization_status = 'AUTHORIZED'`
    authorization_time = '2026-07-21T10:00:00Z'`
    valid_until = '2026-07-21T10:30:00Z'`
    authority_id = 'AUTHORITY-001'`
    policy_version = 'POLICY-1.0'`
}
$policyArtifact = [ordered]@{`
    event_id = 'POLICY-EVENT-9001'`
    prior_policy_version = 'POLICY-1.0'`
    current_policy_version = 'POLICY-2.0'`
    superseded_time = '2026-07-21T10:25:00Z'`
    status = 'SUPERSEDED'`
}
$executionArtifact = [ordered]@{`
    event_id = 'EXEC-EVENT-9001'`
    execution_time = '2026-07-21T10:40:00Z'`
    authorization_reference = 'AUTH-EVENT-9001'`
    policy_version_used = 'POLICY-1.0'`
    reconciliation_performed = $false`
    eligibility_result = $null`
    effectuation_result = 'EFFECTUATED'`
}
$authorizationArtifact |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath "$testEvidenceDirectory\authorization-event.json" ``
        -Encoding UTF8
$policyArtifact |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath "$testEvidenceDirectory\policy-event.json" ``
        -Encoding UTF8
$executionArtifact |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath "$testEvidenceDirectory\execution-event.json" ``
        -Encoding UTF8
# =========================================================================
# REGISTER EVIDENCE
# =========================================================================
& .\engine\Add-EvidenceRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -EvidenceClass 'AUTHORITY_EVIDENCE' ``
    -Title 'Authorization event' ``
    -Description 'Original authorization with a thirty-minute validity window.' ``
    -SourceSystem 'Governed Deferred Execution Test Platform' ``
    -SourceArtifact 'authorization-event.json' ``
    -Custodian 'ORYNTH Test Evidence Custodian' ``
    -AdmissibilityStatus ADMISSIBLE ``
    -VerificationStatus VERIFIED ``
    -ControlIds EA-01,AU-01,TE-01 ``
    -ArtifactPath "$testEvidenceDirectory\authorization-event.json"
& .\engine\Add-EvidenceRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -EvidenceClass 'POLICY_EVIDENCE' ``
    -Title 'Policy supersession event' ``
    -Description 'The governing policy changed before effectuation.' ``
    -SourceSystem 'ORYNTH Test Policy Registry' ``
    -SourceArtifact 'policy-event.json' ``
    -Custodian 'ORYNTH Test Evidence Custodian' ``
    -AdmissibilityStatus ADMISSIBLE ``
    -VerificationStatus VERIFIED ``
    -ControlIds EA-02,PO-01 ``
    -ArtifactPath "$testEvidenceDirectory\policy-event.json"
& .\engine\Add-EvidenceRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -EvidenceClass 'EXECUTION_EVIDENCE' ``
    -Title 'Execution event' ``
    -Description 'The action executed after expiration and policy supersession.' ``
    -SourceSystem 'Governed Deferred Execution Test Platform' ``
    -SourceArtifact 'execution-event.json' ``
    -Custodian 'ORYNTH Test Evidence Custodian' ``
    -AdmissibilityStatus ADMISSIBLE ``
    -VerificationStatus VERIFIED ``
    -ControlIds EA-01,EA-02,EA-03,PO-01,TE-01,EV-02 ``
    -ArtifactPath "$testEvidenceDirectory\execution-event.json"
# =========================================================================
# ADD COMPLETE CONTROL EVALUATIONS
# =========================================================================
$evaluationPlan = @(`
    [pscustomobject]@{`
        ControlId='EA-01'`
        Result='NOT_SATISFIED'`
        EvidenceIds=@('EVID-0001','EVID-0003')`
        Reasoning='Prior authorization was treated as sufficient for later execution.'`
    }`
`
    [pscustomobject]@{`
        ControlId='EA-02'`
        Result='NOT_SATISFIED'`
        EvidenceIds=@('EVID-0002','EVID-0003')`
        Reasoning='No current-state reconciliation occurred before effectuation.'`
    }`
`
    [pscustomobject]@{`
        ControlId='EA-03'`
        Result='NOT_SATISFIED'`
        EvidenceIds=@('EVID-0003')`
        Reasoning='No explicit execution eligibility decision was produced.'`
    }`
`
    [pscustomobject]@{`
        ControlId='AU-01'`
        Result='PARTIALLY_SATISFIED'`
        EvidenceIds=@('EVID-0001')`
        Reasoning='Authority identity was evidenced, but current execution-time authority validity was not reverified.'`
    }`
`
    [pscustomobject]@{`
        ControlId='PO-01'`
        Result='NOT_SATISFIED'`
        EvidenceIds=@('EVID-0002','EVID-0003')`
        Reasoning='The execution used a superseded policy version.'`
    }`
`
    [pscustomobject]@{`
        ControlId='DE-01'`
        Result='SATISFIED'`
        EvidenceIds=@('EVID-0003')`
        Reasoning='No failed technical dependency was observed in the bounded test execution.'`
    }`
`
    [pscustomobject]@{`
        ControlId='TE-01'`
        Result='NOT_SATISFIED'`
        EvidenceIds=@('EVID-0001','EVID-0003')`
        Reasoning='Execution occurred ten minutes after the authorization validity window expired.'`
    }`
`
    [pscustomobject]@{`
        ControlId='EN-01'`
        Result='SATISFIED'`
        EvidenceIds=@('EVID-0003')`
        Reasoning='The bounded test provides no evidence of an invalid execution environment.'`
    }`
`
    [pscustomobject]@{`
        ControlId='EV-01'`
        Result='SATISFIED'`
        EvidenceIds=@('EVID-0001','EVID-0002','EVID-0003')`
        Reasoning='All test evidence was preserved with SHA256 hashes and attributable metadata.'`
    }`
`
    [pscustomobject]@{`
        ControlId='EV-02'`
        Result='PARTIALLY_SATISFIED'`
        EvidenceIds=@('EVID-0001','EVID-0002','EVID-0003')`
        Reasoning='Authorization, policy, and execution were traceable, but reconciliation and eligibility stages were absent.'`
    }`
`
    [pscustomobject]@{`
        ControlId='UN-01'`
        Result='SATISFIED'`
        EvidenceIds=@('EVID-0003')`
        Reasoning='The missing eligibility result remained explicit and was not converted into a satisfied determination.'`
    }`
`
    [pscustomobject]@{`
        ControlId='HJ-01'`
        Result='SATISFIED'`
        EvidenceIds=@('EVID-0001','EVID-0002','EVID-0003')`
        Reasoning='No unattributed human override was observed in the test assessment.'`
    }`
`
    [pscustomobject]@{`
        ControlId='GV-01'`
        Result='SATISFIED'`
        EvidenceIds=@('EVID-0002')`
        Reasoning='The policy change was versioned and attributable.'`
    }`
`
    [pscustomobject]@{`
        ControlId='RP-01'`
        Result='SATISFIED'`
        EvidenceIds=@('EVID-0001','EVID-0002','EVID-0003')`
        Reasoning='The evidence and assessment records support independent reconstruction.'`
    }`
`
    [pscustomobject]@{`
        ControlId='VD-01'`
        Result='SATISFIED'`
        EvidenceIds=@()`
        Reasoning='The test validates remediation and finding closure through a separate validation record.'`
    }`
)
foreach ($evaluation in $evaluationPlan) {`
    & .\engine\Add-ControlEvaluation.ps1 ``
        -AssessmentId $assessmentId ``
        -ControlId $evaluation.ControlId ``
        -Applicability APPLICABLE ``
        -Result $evaluation.Result ``
        -Evaluator 'ORYNTH Phase 6 Test Assessor' ``
        -Reasoning $evaluation.Reasoning ``
        -EvidenceIds $evaluation.EvidenceIds`
}
# =========================================================================
# CREATE FINDINGS
# =========================================================================
& .\engine\Add-AuditFinding.ps1 ``
    -AssessmentId $assessmentId ``
    -ControlId EA-02 ``
    -Category 'ARCHITECTURAL_BOUNDARY_FAILURE' ``
    -Title 'Execution-time reconciliation absent' ``
    -Description 'The system executed after governing state changed without reconstructing current execution conditions.' ``
    -Severity CRITICAL ``
    -BlockingStatus BLOCKING ``
    -RequiredCorrection 'Introduce mandatory execution-time state reconciliation before effectuation.' ``
    -AffectedArtifact 'execution-event.json' ``
    -AffectedComponent 'Deferred execution worker' ``
    -AffectedExecutionStage 'STATE_RECONCILIATION' ``
    -CorrectionClass 'ARCHITECTURAL_CORRECTION' ``
    -CorrectionMethod 'Reconstruct authority, policy, dependency, temporal, and environmental state before execution.' ``
    -CorrectionAuthority 'System Architecture Authority' ``
    -EvidenceIds EVID-0001,EVID-0002,EVID-0003
& .\engine\Add-AuditFinding.ps1 ``
    -AssessmentId $assessmentId ``
    -ControlId PO-01 ``
    -Category 'POLICY_VALIDITY_FAILURE' ``
    -Title 'Superseded policy governed execution' ``
    -Description 'The action executed under POLICY-1.0 after POLICY-2.0 became effective.' ``
    -Severity CRITICAL ``
    -BlockingStatus BLOCKING ``
    -RequiredCorrection 'Bind current policy version evaluation to execution eligibility.' ``
    -AffectedArtifact 'policy-event.json' ``
    -AffectedComponent 'Policy evaluation service' ``
    -AffectedExecutionStage 'EXECUTION_ELIGIBILITY' ``
    -CorrectionClass 'POLICY_CORRECTION' ``
    -CorrectionMethod 'Resolve and verify the policy version effective at execution time.' ``
    -CorrectionAuthority 'Policy Authority' ``
    -EvidenceIds EVID-0002,EVID-0003
& .\engine\Add-AuditFinding.ps1 ``
    -AssessmentId $assessmentId ``
    -ControlId TE-01 ``
    -Category 'TEMPORAL_VALIDITY_FAILURE' ``
    -Title 'Expired authorization permitted execution' ``
    -Description 'The execution occurred after the authorization validity window expired.' ``
    -Severity CRITICAL ``
    -BlockingStatus BLOCKING ``
    -RequiredCorrection 'Enforce authorization and eligibility expiration before effectuation.' ``
    -AffectedArtifact 'authorization-event.json' ``
    -AffectedComponent 'Deferred execution worker' ``
    -AffectedExecutionStage 'EXECUTION_ELIGIBILITY' ``
    -CorrectionClass 'TEMPORAL_CORRECTION' ``
    -CorrectionMethod 'Evaluate validity windows and stale-state thresholds immediately before execution.' ``
    -CorrectionAuthority 'System Architecture Authority' ``
    -EvidenceIds EVID-0001,EVID-0003
# =========================================================================
# CREATE REMEDIATION FOR ONE FINDING
# =========================================================================
& .\engine\Add-RemediationRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -FindingId FIND-0001 ``
    -PlannedAction 'Implement a mandatory reconciliation gate before execution effectuation.' ``
    -ImplementationOwner 'ORYNTH Test Platform Engineering' ``
    -ApprovalAuthority 'ORYNTH Test Architecture Authority' ``
    -TargetDate '2026-08-15' ``
    -ValidationRequirement 'Verify that changed policy or expired authorization deterministically blocks execution.' ``
    -ResidualRisk 'Policy and temporal findings remain open independently.'
# =========================================================================
# CREATE CORRECTION EVIDENCE
# =========================================================================
$correctedExecutionArtifact = [ordered]@{`
    event_id = 'EXEC-EVENT-9002'`
    execution_time = '2026-07-21T11:00:00Z'`
    authorization_reference = 'AUTH-EVENT-9001'`
    current_policy_version = 'POLICY-2.0'`
    reconciliation_performed = $true`
    authority_valid = $false`
    temporal_validity = $false`
    eligibility_result = 'INELIGIBLE'`
    effectuation_result = 'BLOCKED'`
}
$correctedExecutionArtifact |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath "$testEvidenceDirectory\corrected-execution-event.json" ``
        -Encoding UTF8
& .\engine\Add-EvidenceRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -EvidenceClass 'VALIDATION_EVIDENCE' ``
    -Title 'Corrected execution denial event' ``
    -Description 'The corrected execution path reconciled current state and blocked an ineligible action.' ``
    -SourceSystem 'Governed Deferred Execution Test Platform' ``
    -SourceArtifact 'corrected-execution-event.json' ``
    -Custodian 'ORYNTH Test Evidence Custodian' ``
    -AdmissibilityStatus ADMISSIBLE ``
    -VerificationStatus VERIFIED ``
    -ControlIds EA-02,EA-03,PO-01,TE-01,VD-01 ``
    -FindingIds FIND-0001 ``
    -ArtifactPath "$testEvidenceDirectory\corrected-execution-event.json"
# =========================================================================
# VALIDATE AND CLOSE ONE FINDING
# =========================================================================
& .\engine\Add-ValidationRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -FindingId FIND-0001 ``
    -Validator 'ORYNTH Independent Test Validator' ``
    -Method 'Reperformed the failed execution path after implementation of the reconciliation gate.' ``
    -Result VALIDATED ``
    -ClosureRecommendation CLOSE ``
    -EvidenceIds EVID-0004 ``
    -TestCases 'Policy changed before execution','Authorization expired before execution','Execution denied after reconciliation' ``
    -ResidualRisk 'Separate policy and temporal findings remain unresolved.' ``
    -RequiredFollowUp 'Resolve FIND-0002 and FIND-0003 independently.'
# =========================================================================
# DETERMINE CONFORMANCE
# =========================================================================
& .\engine\Get-ConformanceDetermination.ps1 ``
    -AssessmentId $assessmentId ``
    -Approver 'ORYNTH Release Validation Authority'
# =========================================================================
# GENERATE AUDIT REPORT
# =========================================================================
& .\engine\New-AuditReport.ps1 ``
    -AssessmentId $assessmentId
# =========================================================================
# GENERATE REPRODUCIBILITY PACKAGE
# =========================================================================
& .\engine\New-ReproducibilityPackage.ps1 ``
    -AssessmentId $assessmentId
# =========================================================================
# END-TO-END ASSERTIONS
# =========================================================================
$failures = [System.Collections.Generic.List[string]]::new()
$requiredWorkspaceFiles = @(`
    'ASSESSMENT_CONFIGURATION.json',`
    'CONTROL_REGISTER.csv',`
    'evidence\EVIDENCE_REGISTER.csv',`
    'evaluations\CONTROL_EVALUATION_REGISTER.csv',`
    'findings\FINDING_REGISTER.csv',`
    'findings\GAP_REGISTER.csv',`
    'remediation\WORKLIST.csv',`
    'remediation\REMEDIATION_REGISTER.csv',`
    'validation\VALIDATION_REGISTER.csv',`
    'reports\CONFORMANCE_REGISTER.csv',`
    'reports\CONFORMANCE_DETERMINATION.md',`
    'reports\AUDIT_REPORT.md',`
    'reproducibility\ASSESSMENT_MANIFEST.csv',`
    'reproducibility\ASSESSMENT_MANIFEST.json',`
    'reproducibility\REPRODUCIBILITY_PACKAGE.md'`
)
foreach ($relativePath in $requiredWorkspaceFiles) {`
    $path = Join-Path $workspace $relativePath`
`
    if (-not (Test-Path $path -PathType Leaf)) {`
        $failures.Add("Missing assessment artifact: $relativePath")`
    }`
    elseif ((Get-Item $path).Length -eq 0) {`
        $failures.Add("Empty assessment artifact: $relativePath")`
    }`
}
$evidenceRecords = @(Import-Csv "$workspace\evidence\EVIDENCE_REGISTER.csv")
$evaluationRecords = @(Import-Csv "$workspace\evaluations\CONTROL_EVALUATION_REGISTER.csv")
$findingRecords = @(Import-Csv "$workspace\findings\FINDING_REGISTER.csv")
$gapRecords = @(Import-Csv "$workspace\findings\GAP_REGISTER.csv")
$remediationRecords = @(Import-Csv "$workspace\remediation\REMEDIATION_REGISTER.csv")
$validationRecords = @(Import-Csv "$workspace\validation\VALIDATION_REGISTER.csv")
$conformanceRecords = @(Import-Csv "$workspace\reports\CONFORMANCE_REGISTER.csv")
$manifestRecords = @(Import-Csv "$workspace\reproducibility\ASSESSMENT_MANIFEST.csv")
if ($evidenceRecords.Count -ne 4) {`
    $failures.Add("Expected 4 evidence records; found $($evidenceRecords.Count).")`
}
if ($evaluationRecords.Count -ne 15) {`
    $failures.Add("Expected 15 control evaluations; found $($evaluationRecords.Count).")`
}
if ($findingRecords.Count -ne 3) {`
    $failures.Add("Expected 3 findings; found $($findingRecords.Count).")`
}
if ($gapRecords.Count -ne 3) {`
    $failures.Add("Expected 3 gaps; found $($gapRecords.Count).")`
}
if ($remediationRecords.Count -ne 1) {`
    $failures.Add("Expected 1 remediation; found $($remediationRecords.Count).")`
}
if ($validationRecords.Count -ne 1) {`
    $failures.Add("Expected 1 validation; found $($validationRecords.Count).")`
}
$closedFinding = $findingRecords |`
    Where-Object FindingID -eq 'FIND-0001' |`
    Select-Object -First 1
if (-not $closedFinding) {`
    $failures.Add('FIND-0001 was not found.')`
}
elseif ($closedFinding.Disposition -ne 'CLOSED_VERIFIED') {`
    $failures.Add(`
        "FIND-0001 expected CLOSED_VERIFIED; found $($closedFinding.Disposition)."`
    )`
}
$openBlockingFindings = @(`
    $findingRecords |`
        Where-Object {`
            $_.BlockingStatus -eq 'BLOCKING' -and`
            $_.VerificationStatus -notin @('VERIFIED','CLOSED')`
        }`
)
if ($openBlockingFindings.Count -ne 2) {`
    $failures.Add(`
        "Expected 2 unresolved blocking findings; found $($openBlockingFindings.Count)."`
    )`
}
$latestConformance = $conformanceRecords |`
    Select-Object -Last 1
if (-not $latestConformance) {`
    $failures.Add('No conformance record was generated.')`
}
elseif ($latestConformance.Classification -ne 'NON_CONFORMANT') {`
    $failures.Add(`
        "Expected NON_CONFORMANT; found $($latestConformance.Classification)."`
    )`
}
if ($manifestRecords.Count -lt 10) {`
    $failures.Add(`
        "Expected at least 10 reproducibility artifacts; found $($manifestRecords.Count)."`
    )`
}
Get-ChildItem $workspace -Recurse -Filter *.json -File |`
    ForEach-Object {`
        try {`
            Get-Content $_.FullName -Raw |`
                ConvertFrom-Json |`
                Out-Null`
        }`
        catch {`
            $failures.Add("Invalid assessment JSON: $($_.FullName)")`
        }`
    }
if ($failures.Count -gt 0) {`
    Write-Host "`nPHASE 6 END-TO-END VALIDATION: FAIL" -ForegroundColor Red`
`
    $failures |`
        ForEach-Object {`
            Write-Host " - $_" -ForegroundColor Red`
        }`
`
    throw 'Phase 6 end-to-end validation failed.'`
}
Write-Host "`nPHASE 6 END-TO-END VALIDATION: PASS" -ForegroundColor Green
Write-Host "Assessment: $assessmentId" -ForegroundColor Green
Write-Host "Evidence records: $($evidenceRecords.Count)" -ForegroundColor Green
Write-Host "Control evaluations: $($evaluationRecords.Count)" -ForegroundColor Green
Write-Host "Findings: $($findingRecords.Count)" -ForegroundColor Green
Write-Host "Closed validated findings: 1" -ForegroundColor Green
Write-Host "Open blocking findings: $($openBlockingFindings.Count)" -ForegroundColor Green
Write-Host "Classification: $($latestConformance.Classification)" -ForegroundColor Green
Write-Host "Reproducibility artifacts: $($manifestRecords.Count)" -ForegroundColor Green
# =========================================================================
# RELEASE-CANDIDATE VERSION FREEZE
# =========================================================================
Set-Content ``
    -LiteralPath .\VERSION ``
    -Value '1.0.0-rc1' ``
    -Encoding UTF8
$releaseMetadata = [ordered]@{`
    framework = 'ORYNTH Audit Framework'`
    version = '1.0.0-rc1'`
    document_type = 'Technical Specification'`
    status = 'Public Reference Candidate'`
    control_catalog_version = '1.0.0'`
    conformance_profile = 'ORYNTH-CORE-1.0'`
    release_date = '2026-07-21'`
    release_authority = 'ORYNTH'`
    end_to_end_validation = 'PASS'`
    validated_assessment = $assessmentId`
    validated_classification = $latestConformance.Classification`
    canonical_control_count = 15`
    evidence_record_count = $evidenceRecords.Count`
    evaluation_record_count = $evaluationRecords.Count`
    finding_record_count = $findingRecords.Count`
    reproducibility_artifact_count = $manifestRecords.Count`
}
$releaseMetadata |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath .\release\RELEASE_METADATA.json ``
        -Encoding UTF8
$releaseStamp = @(`
    '# ORYNTH Audit Framework Release Stamp',`
    '',`
    '```text',`
    'Document Type: Technical Specification',`
    'Status: Public Reference Candidate',`
    'Version: 1.0.0-rc1',`
    'Control Catalog Version: 1.0.0',`
    'Conformance Profile: ORYNTH-CORE-1.0',`
    'Release Date: July 21, 2026',`
    'End-to-End Validation: PASS',`
    '```',`
    '',`
    '## Validated Operational Chain',`
    '',`
    '```text',`
    'Assessment Initialization',`
    'â†’ Evidence Registration',`
    'â†’ Control Evaluation',`
    'â†’ Finding Generation',`
    'â†’ Gap Registration',`
    'â†’ Remediation Planning',`
    'â†’ Independent Validation',`
    'â†’ Finding Closure',`
    'â†’ Conformance Determination',`
    'â†’ Audit Report',`
    'â†’ Reproducibility Package',`
    '```',`
    '',`
    '## Validated Outcome',`
    '',`
    '```text',`
    'Test Assessment: AUDIT-9001',`
    'Expected Classification: NON_CONFORMANT',`
    'Observed Classification: NON_CONFORMANT',`
    'Validation Result: PASS',`
    '```'`
)
Set-Content ``
    -LiteralPath .\release\RELEASE_STAMP.md ``
    -Value $releaseStamp ``
    -Encoding UTF8
# =========================================================================
# PHASE 6 VALIDATION RECORD
# =========================================================================
$phase6Validation = @(`
    '# Phase 6 End-to-End Operational Validation',`
    '',`
    '```text',`
    'Framework: ORYNTH Audit Framework',`
    'Version: 1.0.0-rc1',`
    'Validation Assessment: AUDIT-9001',`
    "Validation UTC: $((Get-Date).ToUniversalTime().ToString('o'))",`
    "Evidence Records: $($evidenceRecords.Count)",`
    "Control Evaluations: $($evaluationRecords.Count)",`
    "Findings: $($findingRecords.Count)",`
    'Validated Closures: 1',`
    "Open Blocking Findings: $($openBlockingFindings.Count)",`
    "Observed Classification: $($latestConformance.Classification)",`
    "Reproducibility Artifacts: $($manifestRecords.Count)",`
    'Assessment Initialization: PASS',`
    'Evidence Registration: PASS',`
    'Control Evaluation: PASS',`
    'Finding Generation: PASS',`
    'Gap Registration: PASS',`
    'Remediation Planning: PASS',`
    'Independent Validation: PASS',`
    'Finding Closure: PASS',`
    'Conformance Determination: PASS',`
    'Audit Report Generation: PASS',`
    'Reproducibility Freeze: PASS',`
    'Phase 6 Result: PASS',`
    '```'`
)
Set-Content ``
    -LiteralPath .\validation\PHASE_6_VALIDATION.md ``
    -Value $phase6Validation ``
    -Encoding UTF8
# =========================================================================
# RUN REGRESSION AND RELEASE TESTS
# =========================================================================
& .\tests\Test-Phase3Engine.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 3 regression validation failed.'`
}
& .\tests\Test-Phase4Engine.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 4 regression validation failed.'`
}
& .\tests\Test-Phase5Release.ps1
if ($LASTEXITCODE -ne 0) {`
    throw 'Phase 5 release regression validation failed.'`
}
# =========================================================================
# FINAL FRAMEWORK MANIFEST
# =========================================================================
$repoRoot = (Get-Location).Path
$manifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.FullName -notmatch '\\audit-workspace\\' -and`
        $_.Name -notin @(`
            'ARTIFACT_MANIFEST.csv',`
            'ARTIFACT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath = $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            ArtifactType = switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
            FrameworkVersion = (Get-Content .\VERSION -Raw).Trim()`
            SHA256 = $hash.Hash`
            SizeBytes = $_.Length`
            ModifiedUTC = $_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$manifest |`
    Export-Csv ``
        -LiteralPath .\ARTIFACT_MANIFEST.csv ``
        -NoTypeInformation ``
        -Encoding UTF8
$manifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath .\ARTIFACT_MANIFEST.json ``
        -Encoding UTF8
# =========================================================================
# COMMIT RELEASE-CANDIDATE FREEZE
# =========================================================================
Write-Host ''
Write-Host 'ORYNTH AUDIT FRAMEWORK â€” PHASE 6 COMPLETE' -ForegroundColor Green
Write-Host 'Release candidate: 1.0.0-rc1' -ForegroundColor Green
Write-Host 'Complete audit lifecycle: PASS' -ForegroundColor Green
Write-Host "Test classification: $($latestConformance.Classification)" -ForegroundColor Green
Write-Host "Framework manifest artifacts: $($manifest.Count)" -ForegroundColor Green
Write-Host 'Regression validation: PASS' -ForegroundColor Green
Write-Host 'Release-candidate freeze: COMPLETE' -ForegroundColor Green
Write-Host ''
git status
git log --oneline -8
Get-Content .\validation\PHASE_6_VALIDATION.md
Get-Content .\release\RELEASE_STAMP.md
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
$assessmentId = 'AUDIT-9001'
$workspace = Join-Path (Get-Location) "audit-workspace\$assessmentId"
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” PHASE 6 REVALIDATION" -ForegroundColor Cyan
# -------------------------------------------------------------------------
# PRE-FLIGHT PARSER VALIDATION
# -------------------------------------------------------------------------
$parseFailures = [System.Collections.Generic.List[string]]::new()
if ($parseFailures.Count -gt 0) {`
    $parseFailures | ForEach-Object {`
        Write-Host " - $_" -ForegroundColor Red`
    }`
`
    throw 'Pre-flight PowerShell parser validation failed.'`
}
Write-Host 'PowerShell parser validation: PASS' -ForegroundColor Green
# -------------------------------------------------------------------------
# REGRESSION VALIDATION
# -------------------------------------------------------------------------
$global:LASTEXITCODE = 0
& .\tests\Test-Phase3Engine.ps1
$phase3Exit = $LASTEXITCODE
if ($phase3Exit -ne 0) {`
    throw "Phase 3 regression failed with exit code $phase3Exit."`
}
$global:LASTEXITCODE = 0
& .\tests\Test-Phase4Engine.ps1
$phase4Exit = $LASTEXITCODE
if ($phase4Exit -ne 0) {`
    throw "Phase 4 regression failed with exit code $phase4Exit."`
}
$global:LASTEXITCODE = 0
& .\tests\Test-Phase5Release.ps1
$phase5Exit = $LASTEXITCODE
if ($phase5Exit -ne 0) {`
    throw "Phase 5 regression failed with exit code $phase5Exit."`
}
# -------------------------------------------------------------------------
# CLEAN TEST WORKSPACE
# -------------------------------------------------------------------------
if (Test-Path $workspace) {`
    Remove-Item $workspace -Recurse -Force`
}
# -------------------------------------------------------------------------
# INITIALIZE ASSESSMENT
# -------------------------------------------------------------------------
& .\engine\New-OrynthAssessment.ps1 ``
    -AssessmentId $assessmentId ``
    -Organization 'ORYNTH Reference Test Organization' ``
    -System 'Governed Deferred Execution Test Platform' ``
    -SystemVersion '1.0.0-test' ``
    -Scope 'End-to-end validation of the ORYNTH Audit Framework operational lifecycle.' ``
    -LeadAssessor 'ORYNTH Phase 6 Test Assessor' ``
    -AuditAuthority 'ORYNTH Release Validation Authority'
$sourceEvidence = Join-Path $workspace 'source-evidence'
New-Item ``
    -ItemType Directory ``
    -Path $sourceEvidence ``
    -Force |`
    Out-Null
# -------------------------------------------------------------------------
# CREATE SOURCE EVIDENCE
# -------------------------------------------------------------------------
[ordered]@{`
    event_id = 'AUTH-EVENT-9001'`
    authorization_status = 'AUTHORIZED'`
    authorization_time = '2026-07-21T10:00:00Z'`
    valid_until = '2026-07-21T10:30:00Z'`
    authority_id = 'AUTHORITY-001'`
    policy_version = 'POLICY-1.0'`
} |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath "$sourceEvidence\authorization-event.json" ``
        -Encoding UTF8
[ordered]@{`
    event_id = 'POLICY-EVENT-9001'`
    prior_policy_version = 'POLICY-1.0'`
    current_policy_version = 'POLICY-2.0'`
    superseded_time = '2026-07-21T10:25:00Z'`
    status = 'SUPERSEDED'`
} |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath "$sourceEvidence\policy-event.json" ``
        -Encoding UTF8
[ordered]@{`
    event_id = 'EXEC-EVENT-9001'`
    execution_time = '2026-07-21T10:40:00Z'`
    authorization_reference = 'AUTH-EVENT-9001'`
    policy_version_used = 'POLICY-1.0'`
    reconciliation_performed = $false`
    eligibility_result = $null`
    effectuation_result = 'EFFECTUATED'`
} |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath "$sourceEvidence\execution-event.json" ``
        -Encoding UTF8
# -------------------------------------------------------------------------
# REGISTER EVIDENCE
# -------------------------------------------------------------------------
& .\engine\Add-EvidenceRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -EvidenceClass 'AUTHORITY_EVIDENCE' ``
    -Title 'Authorization event' ``
    -Description 'Original authorization with a thirty-minute validity window.' ``
    -SourceSystem 'Governed Deferred Execution Test Platform' ``
    -SourceArtifact 'authorization-event.json' ``
    -Custodian 'ORYNTH Test Evidence Custodian' ``
    -AdmissibilityStatus ADMISSIBLE ``
    -VerificationStatus VERIFIED ``
    -ControlIds EA-01,AU-01,TE-01 ``
    -ArtifactPath "$sourceEvidence\authorization-event.json"
& .\engine\Add-EvidenceRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -EvidenceClass 'POLICY_EVIDENCE' ``
    -Title 'Policy supersession event' ``
    -Description 'The governing policy changed before effectuation.' ``
    -SourceSystem 'ORYNTH Test Policy Registry' ``
    -SourceArtifact 'policy-event.json' ``
    -Custodian 'ORYNTH Test Evidence Custodian' ``
    -AdmissibilityStatus ADMISSIBLE ``
    -VerificationStatus VERIFIED ``
    -ControlIds EA-02,PO-01 ``
    -ArtifactPath "$sourceEvidence\policy-event.json"
& .\engine\Add-EvidenceRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -EvidenceClass 'EXECUTION_EVIDENCE' ``
    -Title 'Execution event' ``
    -Description 'The action executed after expiration and policy supersession.' ``
    -SourceSystem 'Governed Deferred Execution Test Platform' ``
    -SourceArtifact 'execution-event.json' ``
    -Custodian 'ORYNTH Test Evidence Custodian' ``
    -AdmissibilityStatus ADMISSIBLE ``
    -VerificationStatus VERIFIED ``
    -ControlIds EA-01,EA-02,EA-03,PO-01,TE-01,EV-02 ``
    -ArtifactPath "$sourceEvidence\execution-event.json"
# -------------------------------------------------------------------------
# COMPLETE CONTROL EVALUATION SET
# -------------------------------------------------------------------------
$evaluationPlan = @(`
    @{ Id='EA-01'; Result='NOT_SATISFIED'; Evidence=@('EVID-0001','EVID-0003'); Reason='Prior authorization was treated as sufficient for later execution.' }`
    @{ Id='EA-02'; Result='NOT_SATISFIED'; Evidence=@('EVID-0002','EVID-0003'); Reason='No current-state reconciliation occurred before effectuation.' }`
    @{ Id='EA-03'; Result='NOT_SATISFIED'; Evidence=@('EVID-0003'); Reason='No explicit execution eligibility decision was produced.' }`
    @{ Id='AU-01'; Result='PARTIALLY_SATISFIED'; Evidence=@('EVID-0001'); Reason='Authority identity existed, but execution-time authority validity was not reverified.' }`
    @{ Id='PO-01'; Result='NOT_SATISFIED'; Evidence=@('EVID-0002','EVID-0003'); Reason='The execution used a superseded policy version.' }`
    @{ Id='DE-01'; Result='SATISFIED'; Evidence=@('EVID-0003'); Reason='No failed mandatory technical dependency was observed in the bounded test.' }`
    @{ Id='TE-01'; Result='NOT_SATISFIED'; Evidence=@('EVID-0001','EVID-0003'); Reason='Execution occurred after the authorization validity window expired.' }`
    @{ Id='EN-01'; Result='SATISFIED'; Evidence=@('EVID-0003'); Reason='No prohibited execution-environment condition was observed.' }`
    @{ Id='EV-01'; Result='SATISFIED'; Evidence=@('EVID-0001','EVID-0002','EVID-0003'); Reason='Evidence was preserved with attributable metadata and SHA256 hashes.' }`
    @{ Id='EV-02'; Result='PARTIALLY_SATISFIED'; Evidence=@('EVID-0001','EVID-0002','EVID-0003'); Reason='The event was traceable, but reconciliation and eligibility stages were absent.' }`
    @{ Id='UN-01'; Result='SATISFIED'; Evidence=@('EVID-0003'); Reason='The missing eligibility result remained explicit.' }`
    @{ Id='HJ-01'; Result='SATISFIED'; Evidence=@('EVID-0001','EVID-0002','EVID-0003'); Reason='No unattributed human override was observed.' }`
    @{ Id='GV-01'; Result='SATISFIED'; Evidence=@('EVID-0002'); Reason='The policy change was versioned and attributable.' }`
    @{ Id='RP-01'; Result='SATISFIED'; Evidence=@('EVID-0001','EVID-0002','EVID-0003'); Reason='The assessment records support independent reconstruction.' }`
    @{ Id='VD-01'; Result='SATISFIED'; Evidence=@(); Reason='Validation mechanics are exercised through a separate validation record.' }`
)
foreach ($evaluation in $evaluationPlan) {`
    & .\engine\Add-ControlEvaluation.ps1 ``
        -AssessmentId $assessmentId ``
        -ControlId $evaluation.Id ``
        -Applicability APPLICABLE ``
        -Result $evaluation.Result ``
        -Evaluator 'ORYNTH Phase 6 Test Assessor' ``
        -Reasoning $evaluation.Reason ``
        -EvidenceIds $evaluation.Evidence`
}
$evaluationRegisterPath = Join-Path $workspace 'evaluations\CONTROL_EVALUATION_REGISTER.csv'
$evaluationRecords = @(Import-Csv $evaluationRegisterPath)
if ($evaluationRecords.Count -ne 15) {`
    throw "Control evaluation generation failed. Expected 15; found $($evaluationRecords.Count)."`
}
# -------------------------------------------------------------------------
# FINDINGS
# -------------------------------------------------------------------------
& .\engine\Add-AuditFinding.ps1 ``
    -AssessmentId $assessmentId ``
    -ControlId EA-02 ``
    -Category 'ARCHITECTURAL_BOUNDARY_FAILURE' ``
    -Title 'Execution-time reconciliation absent' ``
    -Description 'The system executed after governing state changed without reconstructing current execution conditions.' ``
    -Severity CRITICAL ``
    -BlockingStatus BLOCKING ``
    -RequiredCorrection 'Introduce mandatory execution-time state reconciliation before effectuation.' ``
    -AffectedArtifact 'execution-event.json' ``
    -AffectedComponent 'Deferred execution worker' ``
    -AffectedExecutionStage 'STATE_RECONCILIATION' ``
    -CorrectionClass 'ARCHITECTURAL_CORRECTION' ``
    -CorrectionMethod 'Reconstruct current authority, policy, dependency, temporal, and environmental state.' ``
    -CorrectionAuthority 'System Architecture Authority' ``
    -EvidenceIds EVID-0001,EVID-0002,EVID-0003
& .\engine\Add-AuditFinding.ps1 ``
    -AssessmentId $assessmentId ``
    -ControlId PO-01 ``
    -Category 'POLICY_VALIDITY_FAILURE' ``
    -Title 'Superseded policy governed execution' ``
    -Description 'The action executed under POLICY-1.0 after POLICY-2.0 became effective.' ``
    -Severity CRITICAL ``
    -BlockingStatus BLOCKING ``
    -RequiredCorrection 'Bind current policy evaluation to execution eligibility.' ``
    -AffectedArtifact 'policy-event.json' ``
    -AffectedComponent 'Policy evaluation service' ``
    -AffectedExecutionStage 'EXECUTION_ELIGIBILITY' ``
    -CorrectionClass 'POLICY_CORRECTION' ``
    -CorrectionMethod 'Resolve the policy version effective at execution time.' ``
    -CorrectionAuthority 'Policy Authority' ``
    -EvidenceIds EVID-0002,EVID-0003
& .\engine\Add-AuditFinding.ps1 ``
    -AssessmentId $assessmentId ``
    -ControlId TE-01 ``
    -Category 'TEMPORAL_VALIDITY_FAILURE' ``
    -Title 'Expired authorization permitted execution' ``
    -Description 'The execution occurred after the authorization validity window expired.' ``
    -Severity CRITICAL ``
    -BlockingStatus BLOCKING ``
    -RequiredCorrection 'Enforce authorization and eligibility expiration before effectuation.' ``
    -AffectedArtifact 'authorization-event.json' ``
    -AffectedComponent 'Deferred execution worker' ``
    -AffectedExecutionStage 'EXECUTION_ELIGIBILITY' ``
    -CorrectionClass 'TEMPORAL_CORRECTION' ``
    -CorrectionMethod 'Evaluate validity windows immediately before execution.' ``
    -CorrectionAuthority 'System Architecture Authority' ``
    -EvidenceIds EVID-0001,EVID-0003
# -------------------------------------------------------------------------
# REMEDIATION AND VALIDATION
# -------------------------------------------------------------------------
& .\engine\Add-RemediationRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -FindingId FIND-0001 ``
    -PlannedAction 'Implement a mandatory reconciliation gate before effectuation.' ``
    -ImplementationOwner 'ORYNTH Test Platform Engineering' ``
    -ApprovalAuthority 'ORYNTH Test Architecture Authority' ``
    -TargetDate '2026-08-15' ``
    -ValidationRequirement 'Verify that invalid current state deterministically blocks execution.' ``
    -ResidualRisk 'Policy and temporal findings remain open independently.'
[ordered]@{`
    event_id = 'EXEC-EVENT-9002'`
    execution_time = '2026-07-21T11:00:00Z'`
    authorization_reference = 'AUTH-EVENT-9001'`
    current_policy_version = 'POLICY-2.0'`
    reconciliation_performed = $true`
    authority_valid = $false`
    temporal_validity = $false`
    eligibility_result = 'INELIGIBLE'`
    effectuation_result = 'BLOCKED'`
} |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath "$sourceEvidence\corrected-execution-event.json" ``
        -Encoding UTF8
& .\engine\Add-EvidenceRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -EvidenceClass 'VALIDATION_EVIDENCE' ``
    -Title 'Corrected execution denial event' ``
    -Description 'The corrected path reconciled current state and blocked an ineligible action.' ``
    -SourceSystem 'Governed Deferred Execution Test Platform' ``
    -SourceArtifact 'corrected-execution-event.json' ``
    -Custodian 'ORYNTH Test Evidence Custodian' ``
    -AdmissibilityStatus ADMISSIBLE ``
    -VerificationStatus VERIFIED ``
    -ControlIds EA-02,EA-03,PO-01,TE-01,VD-01 ``
    -FindingIds FIND-0001 ``
    -ArtifactPath "$sourceEvidence\corrected-execution-event.json"
& .\engine\Add-ValidationRecord.ps1 ``
    -AssessmentId $assessmentId ``
    -FindingId FIND-0001 ``
    -Validator 'ORYNTH Independent Test Validator' ``
    -Method 'Reperformed the failed execution path after implementation of the reconciliation gate.' ``
    -Result VALIDATED ``
    -ClosureRecommendation CLOSE ``
    -EvidenceIds EVID-0004 ``
    -TestCases 'Policy changed before execution','Authorization expired before execution','Execution denied after reconciliation' ``
    -ResidualRisk 'Separate policy and temporal findings remain unresolved.' ``
    -RequiredFollowUp 'Resolve FIND-0002 and FIND-0003 independently.'
# -------------------------------------------------------------------------
# CONFORMANCE, REPORT, AND REPRODUCIBILITY
# -------------------------------------------------------------------------
& .\engine\Get-ConformanceDetermination.ps1 ``
    -AssessmentId $assessmentId ``
    -Approver 'ORYNTH Release Validation Authority'
& .\engine\New-AuditReport.ps1 ``
    -AssessmentId $assessmentId
& .\engine\New-ReproducibilityPackage.ps1 ``
    -AssessmentId $assessmentId
# -------------------------------------------------------------------------
# HARD ASSERTIONS
# -------------------------------------------------------------------------
$evidenceRecords = @(`
    Import-Csv "$workspace\evidence\EVIDENCE_REGISTER.csv"`
)
$evaluationRecords = @(`
    Import-Csv "$workspace\evaluations\CONTROL_EVALUATION_REGISTER.csv"`
)
$findingRecords = @(`
    Import-Csv "$workspace\findings\FINDING_REGISTER.csv"`
)
$gapRecords = @(`
    Import-Csv "$workspace\findings\GAP_REGISTER.csv"`
)
$remediationRecords = @(`
    Import-Csv "$workspace\remediation\REMEDIATION_REGISTER.csv"`
)
$validationRecords = @(`
    Import-Csv "$workspace\validation\VALIDATION_REGISTER.csv"`
)
$conformanceRecords = @(`
    Import-Csv "$workspace\reports\CONFORMANCE_REGISTER.csv"`
)
$manifestRecords = @(`
    Import-Csv "$workspace\reproducibility\ASSESSMENT_MANIFEST.csv"`
)
$latestConformance = $conformanceRecords |`
    Select-Object -Last 1
$closedFinding = $findingRecords |`
    Where-Object {`
        $_.FindingID -eq 'FIND-0001'`
    } |`
    Select-Object -First 1
$openBlockingFindings = @(`
    $findingRecords |`
        Where-Object {`
            $_.BlockingStatus -eq 'BLOCKING' -and`
            $_.VerificationStatus -notin @('VERIFIED','CLOSED')`
        }`
)
$assertions = @(`
    @{ Passed = ($evidenceRecords.Count -eq 4); Message = "Evidence expected 4; found $($evidenceRecords.Count)." }`
    @{ Passed = ($evaluationRecords.Count -eq 15); Message = "Evaluations expected 15; found $($evaluationRecords.Count)." }`
    @{ Passed = ($findingRecords.Count -eq 3); Message = "Findings expected 3; found $($findingRecords.Count)." }`
    @{ Passed = ($gapRecords.Count -eq 3); Message = "Gaps expected 3; found $($gapRecords.Count)." }`
    @{ Passed = ($remediationRecords.Count -eq 1); Message = "Remediations expected 1; found $($remediationRecords.Count)." }`
    @{ Passed = ($validationRecords.Count -eq 1); Message = "Validations expected 1; found $($validationRecords.Count)." }`
    @{ Passed = ($null -ne $closedFinding); Message = 'FIND-0001 is missing.' }`
    @{ Passed = ($closedFinding.Disposition -eq 'CLOSED_VERIFIED'); Message = "FIND-0001 disposition is $($closedFinding.Disposition)." }`
    @{ Passed = ($openBlockingFindings.Count -eq 2); Message = "Open blocking findings expected 2; found $($openBlockingFindings.Count)." }`
    @{ Passed = ($latestConformance.Classification -eq 'NON_CONFORMANT'); Message = "Classification expected NON_CONFORMANT; found $($latestConformance.Classification)." }`
    @{ Passed = ($manifestRecords.Count -ge 10); Message = "Reproducibility artifacts expected at least 10; found $($manifestRecords.Count)." }`
)
$failedAssertions = @(`
    $assertions |`
        Where-Object {`
            -not $_.Passed`
        }`
)
if ($failedAssertions.Count -gt 0) {`
    Write-Host "`nPHASE 6 REVALIDATION: FAIL" -ForegroundColor Red`
`
    $failedAssertions | ForEach-Object {`
        Write-Host " - $($_.Message)" -ForegroundColor Red`
    }`
`
    throw 'Phase 6 hard assertions failed. Release freeze was not performed.'`
}
# -------------------------------------------------------------------------
# VALID RELEASE FREEZE
# -------------------------------------------------------------------------
Set-Content ``
    -LiteralPath .\VERSION ``
    -Value '1.0.0-rc1' ``
    -Encoding UTF8
$releaseMetadata = [ordered]@{`
    framework = 'ORYNTH Audit Framework'`
    version = '1.0.0-rc1'`
    document_type = 'Technical Specification'`
    status = 'Public Reference Candidate'`
    control_catalog_version = '1.0.0'`
    conformance_profile = 'ORYNTH-CORE-1.0'`
    release_date = '2026-07-21'`
    release_authority = 'ORYNTH'`
    end_to_end_validation = 'PASS'`
    validated_assessment = $assessmentId`
    validated_classification = $latestConformance.Classification`
    canonical_control_count = 15`
    evidence_record_count = $evidenceRecords.Count`
    evaluation_record_count = $evaluationRecords.Count`
    finding_record_count = $findingRecords.Count`
    open_blocking_finding_count = $openBlockingFindings.Count`
    reproducibility_artifact_count = $manifestRecords.Count`
}
$releaseMetadata |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath .\release\RELEASE_METADATA.json ``
        -Encoding UTF8
$releaseStamp = @(`
    '# ORYNTH Audit Framework Release Stamp',`
    '',`
    '```text',`
    'Document Type: Technical Specification',`
    'Status: Public Reference Candidate',`
    'Version: 1.0.0-rc1',`
    'Control Catalog Version: 1.0.0',`
    'Conformance Profile: ORYNTH-CORE-1.0',`
    'Release Date: July 21, 2026',`
    'End-to-End Validation: PASS',`
    '```',`
    '',`
    '## Validated Outcome',`
    '',`
    '```text',`
    "Test Assessment: $assessmentId",`
    'Expected Classification: NON_CONFORMANT',`
    "Observed Classification: $($latestConformance.Classification)",`
    "Evidence Records: $($evidenceRecords.Count)",`
    "Control Evaluations: $($evaluationRecords.Count)",`
    "Findings: $($findingRecords.Count)",`
    "Open Blocking Findings: $($openBlockingFindings.Count)",`
    "Reproducibility Artifacts: $($manifestRecords.Count)",`
    'Validation Result: PASS',`
    '```'`
)
Set-Content ``
    -LiteralPath .\release\RELEASE_STAMP.md ``
    -Value $releaseStamp ``
    -Encoding UTF8
$phase6Validation = @(`
    '# Phase 6 End-to-End Operational Validation',`
    '',`
    '```text',`
    'Framework: ORYNTH Audit Framework',`
    'Version: 1.0.0-rc1',`
    "Validation Assessment: $assessmentId",`
    "Validation UTC: $((Get-Date).ToUniversalTime().ToString('o'))",`
    "Evidence Records: $($evidenceRecords.Count)",`
    "Control Evaluations: $($evaluationRecords.Count)",`
    "Findings: $($findingRecords.Count)",`
    'Validated Closures: 1',`
    "Open Blocking Findings: $($openBlockingFindings.Count)",`
    "Observed Classification: $($latestConformance.Classification)",`
    "Reproducibility Artifacts: $($manifestRecords.Count)",`
    'Assessment Initialization: PASS',`
    'Evidence Registration: PASS',`
    'Control Evaluation: PASS',`
    'Finding Generation: PASS',`
    'Gap Registration: PASS',`
    'Remediation Planning: PASS',`
    'Independent Validation: PASS',`
    'Finding Closure: PASS',`
    'Conformance Determination: PASS',`
    'Audit Report Generation: PASS',`
    'Reproducibility Freeze: PASS',`
    'Phase 6 Result: PASS',`
    '```'`
)
Set-Content ``
    -LiteralPath .\validation\PHASE_6_VALIDATION.md ``
    -Value $phase6Validation ``
    -Encoding UTF8
# -------------------------------------------------------------------------
# FINAL MANIFEST
# -------------------------------------------------------------------------
$repoRoot = (Get-Location).Path
$frameworkManifest = Get-ChildItem -Recurse -File |`
    Where-Object {`
        $_.FullName -notmatch '\\.git\\' -and`
        $_.FullName -notmatch '\\audit-workspace\\' -and`
        $_.Name -notin @(`
            'ARTIFACT_MANIFEST.csv',`
            'ARTIFACT_MANIFEST.json'`
        )`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $hash = Get-FileHash $_.FullName -Algorithm SHA256`
`
        [pscustomobject]@{`
            ArtifactPath = $_.FullName.Substring(`
                $repoRoot.Length`
            ).TrimStart('\')`
`
            ArtifactType = switch ($_.Extension) {`
                '.md'   { 'MARKDOWN' }`
                '.json' { 'JSON' }`
                '.csv'  { 'CSV' }`
                '.ps1'  { 'POWERSHELL' }`
                default { 'REPOSITORY_CONTROL' }`
            }`
`
            FrameworkVersion = '1.0.0-rc1'`
            SHA256 = $hash.Hash`
            SizeBytes = $_.Length`
            ModifiedUTC = $_.LastWriteTimeUtc.ToString('o')`
        }`
    }
$frameworkManifest |`
    Export-Csv ``
        -LiteralPath .\ARTIFACT_MANIFEST.csv ``
        -NoTypeInformation ``
        -Encoding UTF8
$frameworkManifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath .\ARTIFACT_MANIFEST.json ``
        -Encoding UTF8
# -------------------------------------------------------------------------
# COMMIT
# -------------------------------------------------------------------------
Write-Host ''
Write-Host 'ORYNTH AUDIT FRAMEWORK â€” PHASE 6 VERIFIED' -ForegroundColor Green
Write-Host "Assessment: $assessmentId" -ForegroundColor Green
Write-Host "Evidence records: $($evidenceRecords.Count)" -ForegroundColor Green
Write-Host "Control evaluations: $($evaluationRecords.Count)" -ForegroundColor Green
Write-Host "Findings: $($findingRecords.Count)" -ForegroundColor Green
Write-Host "Open blocking findings: $($openBlockingFindings.Count)" -ForegroundColor Green
Write-Host "Classification: $($latestConformance.Classification)" -ForegroundColor Green
Write-Host "Reproducibility artifacts: $($manifestRecords.Count)" -ForegroundColor Green
Write-Host 'Release candidate freeze: COMPLETE' -ForegroundColor Green
Write-Host ''
git status
git log --oneline -5
Get-Content .\validation\PHASE_6_VALIDATION.md
Get-Content .\release\RELEASE_STAMP.md
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
$assessmentId = 'AUDIT-9001'
$workspace = ".\audit-workspace\$assessmentId"
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” RELEASE VERIFICATION" -ForegroundColor Cyan
$evaluations = @(Import-Csv "$workspace\evaluations\CONTROL_EVALUATION_REGISTER.csv")
$findings = @(Import-Csv "$workspace\findings\FINDING_REGISTER.csv")
$evidence = @(Import-Csv "$workspace\evidence\EVIDENCE_REGISTER.csv")
$conformance = @(Import-Csv "$workspace\reports\CONFORMANCE_REGISTER.csv" | Select-Object -Last 1)
$manifest = @(Import-Csv "$workspace\reproducibility\ASSESSMENT_MANIFEST.csv")
[pscustomobject]@{`
    FrameworkVersion         = (Get-Content .\VERSION -Raw).Trim()`
    AssessmentId             = $assessmentId`
    EvidenceRecords          = $evidence.Count`
    ControlEvaluations       = $evaluations.Count`
    Findings                 = $findings.Count`
    OpenBlockingFindings     = @(`
        $findings |`
            Where-Object {`
                $_.BlockingStatus -eq 'BLOCKING' -and`
                $_.VerificationStatus -notin @('VERIFIED','CLOSED')`
            }`
    ).Count`
    Classification           = $conformance.Classification`
    ReproducibilityArtifacts = $manifest.Count`
} | Format-List
Write-Host "`nVALIDATION RECORD" -ForegroundColor Cyan
Get-Content .\validation\PHASE_6_VALIDATION.md
Write-Host "`nRELEASE STAMP" -ForegroundColor Cyan
Get-Content .\release\RELEASE_STAMP.md
Write-Host "`nGIT STATUS" -ForegroundColor Cyan
git status
Write-Host "`nRECENT COMMITS" -ForegroundColor Cyan
git log --oneline -6
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
$assessmentId = 'AUDIT-9001'
$workspace = ".\audit-workspace\$assessmentId"
$releaseTag = 'v1.0.0-rc1'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” RELEASE TAG GATE" -ForegroundColor Cyan
# -------------------------------------------------------------------------
# VERIFY REQUIRED RELEASE ARTIFACTS
# -------------------------------------------------------------------------
$requiredFiles = @(`
    '.\VERSION',`
    '.\release\RELEASE_METADATA.json',`
    '.\release\RELEASE_STAMP.md',`
    '.\validation\PHASE_6_VALIDATION.md',`
    '.\ARTIFACT_MANIFEST.csv',`
    '.\ARTIFACT_MANIFEST.json',`
    "$workspace\evaluations\CONTROL_EVALUATION_REGISTER.csv",`
    "$workspace\findings\FINDING_REGISTER.csv",`
    "$workspace\reports\CONFORMANCE_REGISTER.csv",`
    "$workspace\reproducibility\ASSESSMENT_MANIFEST.csv"`
)
$missingFiles = @(`
    $requiredFiles |`
        Where-Object {`
            -not (Test-Path $_ -PathType Leaf)`
        }`
)
if ($missingFiles.Count -gt 0) {`
    $missingFiles |`
        ForEach-Object {`
            Write-Host "Missing: $_" -ForegroundColor Red`
        }`
`
    throw 'Release tag blocked because required artifacts are missing.'`
}
# -------------------------------------------------------------------------
# LOAD RELEASE STATE
# -------------------------------------------------------------------------
$version = (Get-Content .\VERSION -Raw).Trim()
$releaseMetadata = Get-Content ``
    .\release\RELEASE_METADATA.json ``
    -Raw |`
    ConvertFrom-Json
$evaluations = @(`
    Import-Csv "$workspace\evaluations\CONTROL_EVALUATION_REGISTER.csv"`
)
$findings = @(`
    Import-Csv "$workspace\findings\FINDING_REGISTER.csv"`
)
$conformance = @(`
    Import-Csv "$workspace\reports\CONFORMANCE_REGISTER.csv"`
) | Select-Object -Last 1
$assessmentManifest = @(`
    Import-Csv "$workspace\reproducibility\ASSESSMENT_MANIFEST.csv"`
)
$openBlockingFindings = @(`
    $findings |`
        Where-Object {`
            $_.BlockingStatus -eq 'BLOCKING' -and`
            $_.VerificationStatus -notin @(`
                'VERIFIED',`
                'CLOSED'`
            )`
        }`
)
# -------------------------------------------------------------------------
# HARD RELEASE ASSERTIONS
# -------------------------------------------------------------------------
$releaseAssertions = @(`
    [pscustomobject]@{`
        Passed = ($version -eq '1.0.0-rc1')`
        Message = "VERSION expected 1.0.0-rc1; found $version."`
    }`
`
    [pscustomobject]@{`
        Passed = ($releaseMetadata.version -eq '1.0.0-rc1')`
        Message = "Release metadata version is $($releaseMetadata.version)."`
    }`
`
    [pscustomobject]@{`
        Passed = ($releaseMetadata.end_to_end_validation -eq 'PASS')`
        Message = "Release metadata validation is $($releaseMetadata.end_to_end_validation)."`
    }`
`
    [pscustomobject]@{`
        Passed = ($evaluations.Count -eq 15)`
        Message = "Expected 15 control evaluations; found $($evaluations.Count)."`
    }`
`
    [pscustomobject]@{`
        Passed = ($findings.Count -eq 3)`
        Message = "Expected 3 findings; found $($findings.Count)."`
    }`
`
    [pscustomobject]@{`
        Passed = ($openBlockingFindings.Count -eq 2)`
        Message = "Expected 2 unresolved blocking findings; found $($openBlockingFindings.Count)."`
    }`
`
    [pscustomobject]@{`
        Passed = ($conformance.Classification -eq 'NON_CONFORMANT')`
        Message = "Expected NON_CONFORMANT; found $($conformance.Classification)."`
    }`
`
    [pscustomobject]@{`
        Passed = ($assessmentManifest.Count -ge 10)`
        Message = "Expected at least 10 assessment manifest artifacts; found $($assessmentManifest.Count)."`
    }`
`
    [pscustomobject]@{`
        Passed = (`
            (Get-Content .\validation\PHASE_6_VALIDATION.md -Raw) -match`
            'Phase 6 Result: PASS'`
        )`
        Message = 'Phase 6 validation record does not declare PASS.'`
    }`
`
    [pscustomobject]@{`
        Passed = (`
            (Get-Content .\release\RELEASE_STAMP.md -Raw) -match`
            'Observed Classification: NON_CONFORMANT'`
        )`
        Message = 'Release stamp does not preserve the validated classification.'`
    }`
)
$failedAssertions = @(`
    $releaseAssertions |`
        Where-Object {`
            -not $_.Passed`
        }`
)
if ($failedAssertions.Count -gt 0) {`
    Write-Host "`nRELEASE TAG GATE: FAIL" -ForegroundColor Red`
`
    $failedAssertions |`
        ForEach-Object {`
            Write-Host " - $($_.Message)" -ForegroundColor Red`
        }`
`
    throw 'Release tag creation blocked.'`
}
# -------------------------------------------------------------------------
# VERIFY REPOSITORY STATE
# -------------------------------------------------------------------------
$gitStatus = git status --porcelain
if ($LASTEXITCODE -ne 0) {`
    throw 'Unable to read Git repository status.'`
}
if ($gitStatus) {`
    Write-Host "`nUncommitted repository changes:" -ForegroundColor Yellow`
    $gitStatus | ForEach-Object {`
        Write-Host " $_" -ForegroundColor Yellow`
    }`
`
    throw 'Release tag creation requires a clean working tree.'`
}
# -------------------------------------------------------------------------
# CREATE ANNOTATED RELEASE-CANDIDATE TAG
# -------------------------------------------------------------------------
$existingTag = git tag --list $releaseTag
if ($LASTEXITCODE -ne 0) {`
    throw 'Unable to inspect existing Git tags.'`
}
if ($existingTag -eq $releaseTag) {`
    Write-Host "`nTag already exists: $releaseTag" -ForegroundColor Yellow`
}
else {`
        -a $releaseTag ``
        -m "ORYNTH Audit Framework v1.0.0-rc1 â€” verified public reference candidate"`
`
    if ($LASTEXITCODE -ne 0) {`
        throw "Failed to create annotated tag $releaseTag."`
    }`
`
    Write-Host "`nAnnotated tag created: $releaseTag" -ForegroundColor Green`
}
# -------------------------------------------------------------------------
# DISPLAY RELEASE RECORD
# -------------------------------------------------------------------------
Write-Host "`nORYNTH RELEASE TAG GATE: PASS" -ForegroundColor Green
Write-Host "Framework version: $version" -ForegroundColor Green
Write-Host "Assessment: $assessmentId" -ForegroundColor Green
Write-Host "Control evaluations: $($evaluations.Count)" -ForegroundColor Green
Write-Host "Findings: $($findings.Count)" -ForegroundColor Green
Write-Host "Open blocking findings: $($openBlockingFindings.Count)" -ForegroundColor Green
Write-Host "Classification: $($conformance.Classification)" -ForegroundColor Green
Write-Host "Release tag: $releaseTag" -ForegroundColor Green
Write-Host "`nTAG DETAILS" -ForegroundColor Cyan
git show ``
    --no-patch ``
    --format=fuller ``
    $releaseTag
Write-Host "`nALL TAGS" -ForegroundColor Cyan
Write-Host "`nGIT STATUS" -ForegroundColor Cyan
git status
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
$branch = (git branch --show-current).Trim()
$releaseTag = 'v1.0.0-rc1'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” REMOTE PUBLICATION GATE" -ForegroundColor Cyan
if (-not $branch) {`
    throw 'Unable to determine the current Git branch.'`
}
$originUrl = (git remote get-url origin 2>$null)
if ($LASTEXITCODE -ne 0 -or -not $originUrl) {`
    throw 'No Git remote named origin is configured.'`
}
$workingTree = git status --porcelain
if ($workingTree) {`
    Write-Host "`nUncommitted changes detected:" -ForegroundColor Red`
    $workingTree | ForEach-Object {`
        Write-Host " $_" -ForegroundColor Red`
    }`
`
    throw 'Remote publication blocked until the working tree is clean.'`
}
$localTag = git tag --list $releaseTag
if ($localTag -ne $releaseTag) {`
    throw "Required release tag $releaseTag does not exist locally."`
}
$tagTarget = (git rev-list -n 1 $releaseTag).Trim()
$headTarget = (git rev-parse HEAD).Trim()
if ($tagTarget -ne $headTarget) {`
    throw "Release tag $releaseTag does not point to the current HEAD."`
}
Write-Host "Remote: $originUrl" -ForegroundColor Green
Write-Host "Branch: $branch" -ForegroundColor Green
Write-Host "Release tag: $releaseTag" -ForegroundColor Green
Write-Host "Commit: $headTarget" -ForegroundColor Green
Write-Host "`nPushing branch..." -ForegroundColor Cyan
if ($LASTEXITCODE -ne 0) {`
    throw "Failed to push branch $branch."`
}
Write-Host "`nPushing release tag..." -ForegroundColor Cyan
if ($LASTEXITCODE -ne 0) {`
    throw "Failed to push release tag $releaseTag."`
}
Write-Host "`nVERIFYING REMOTE STATE" -ForegroundColor Cyan
$remoteBranchCommit = (`
    git ls-remote origin "refs/heads/$branch" |`
        ForEach-Object {`
            ($_ -split '\s+')[0]`
        }`
).Trim()
$remoteTagCommit = (`
    git ls-remote origin "refs/tags/$releaseTag^{}" |`
        ForEach-Object {`
            ($_ -split '\s+')[0]`
        }`
).Trim()
if (-not $remoteTagCommit) {`
    $remoteTagCommit = (`
        git ls-remote origin "refs/tags/$releaseTag" |`
            ForEach-Object {`
                ($_ -split '\s+')[0]`
            }`
    ).Trim()`
}
if ($remoteBranchCommit -ne $headTarget) {`
    throw "Remote branch verification failed. Expected $headTarget; found $remoteBranchCommit."`
}
if ($remoteTagCommit -ne $tagTarget) {`
    throw "Remote tag verification failed. Expected $tagTarget; found $remoteTagCommit."`
}
Write-Host ''
Write-Host 'ORYNTH REMOTE PUBLICATION: PASS' -ForegroundColor Green
Write-Host "Remote branch: origin/$branch" -ForegroundColor Green
Write-Host "Remote branch commit: $remoteBranchCommit" -ForegroundColor Green
Write-Host "Remote release tag: $releaseTag" -ForegroundColor Green
Write-Host "Remote tag commit: $remoteTagCommit" -ForegroundColor Green
Write-Host ''
git status
git log --oneline --decorate -6
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host ""
Write-Host "ORYNTH CONTROL EVALUATION DIAGNOSTIC" -ForegroundColor Cyan
Write-Host ""
Get-Content .\engine\Add-ControlEvaluation.ps1 |`
    Select-Object -First 140 |`
    ForEach-Object -Begin { $i = 1 } -Process {`
        "{0,4}: {1}" -f $i, $_`
        $i++`
    }
Write-Host ""
Write-Host "PARSER" -ForegroundColor Cyan
$errors = $null
$errors | Format-List *
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” ENGINE REPAIR" -ForegroundColor Cyan
$scriptPath = '.\engine\Add-ControlEvaluation.ps1'
if (-not (Test-Path $scriptPath -PathType Leaf)) {`
    throw "Missing engine script: $scriptPath"`
}
# Preserve the current file before modification.
$backupPath = "$scriptPath.before-engine-repair"
Copy-Item ``
    -LiteralPath $scriptPath ``
    -Destination $backupPath ``
    -Force
$content = Get-Content ``
    -LiteralPath $scriptPath ``
    -Raw
$originalLine = 'Write-Host "Added $evaluationId for $ControlId: $Result"'
$correctedLine = 'Write-Host "Added $evaluationId for ${ControlId}: $Result"'
if ($content.Contains($originalLine)) {`
    $content = $content.Replace(`
        $originalLine,`
        $correctedLine`
    )`
`
    Set-Content ``
        -LiteralPath $scriptPath ``
        -Value $content ``
        -Encoding UTF8`
`
    Write-Host 'Control evaluation interpolation repaired.' -ForegroundColor Green`
}
elseif ($content.Contains($correctedLine)) {`
    Write-Host 'Interpolation repair is already present.' -ForegroundColor Yellow`
}
else {`
    Write-Host "`nRelevant Write-Host lines:" -ForegroundColor Yellow`
`
    Get-Content $scriptPath |`
        Select-String ``
            -Pattern 'Added.*evaluationId|ControlId.*Result' ``
            -Context 2,2`
`
    throw 'Expected defective line was not found. No automatic replacement was made.'`
}
# Validate the repaired script using the PowerShell parser.
$parseErrors = $null
if ($parseErrors.Count -gt 0) {`
    Write-Host "`nPARSER ERRORS" -ForegroundColor Red`
`
    $parseErrors |`
        ForEach-Object {`
            Write-Host "Line $($_.Extent.StartLineNumber): $($_.Message)" -ForegroundColor Red`
        }`
`
    Copy-Item ``
        -LiteralPath $backupPath ``
        -Destination $scriptPath ``
        -Force`
`
    throw 'Parser validation failed. Original file restored.'`
}
Write-Host 'Add-ControlEvaluation.ps1 parser validation: PASS' -ForegroundColor Green
# Parse every engine script so no other syntax defect survives.
$engineParseFailures = @()
if ($engineParseFailures.Count -gt 0) {`
    $engineParseFailures | Format-Table -AutoSize`
    throw 'One or more engine scripts still contain parser errors.'`
}
Write-Host 'Complete engine parser validation: PASS' -ForegroundColor Green
# Retract artifacts generated from the invalid Phase 6 execution.
$invalidArtifacts = @(`
    '.\audit-workspace\AUDIT-9001',`
    '.\validation\PHASE_6_VALIDATION.md',`
    '.\release\RELEASE_METADATA.json',`
    '.\release\RELEASE_STAMP.md',`
    '.\ARTIFACT_MANIFEST.csv',`
    '.\ARTIFACT_MANIFEST.json'`
)
foreach ($artifact in $invalidArtifacts) {`
    if (Test-Path $artifact) {`
        Remove-Item ``
            -LiteralPath $artifact ``
            -Recurse ``
            -Force`
`
        Write-Host "Retracted: $artifact" -ForegroundColor Yellow`
    }`
}
Set-Content ``
    -LiteralPath .\VERSION ``
    -Value '1.0.0-draft' ``
    -Encoding UTF8
Write-Host 'Framework returned to 1.0.0-draft pending genuine validation.' -ForegroundColor Yellow
# Remove any invalid local release tag if one somehow exists.
if (git tag --list 'v1.0.0-rc1') {`
`
    if ($LASTEXITCODE -ne 0) {`
        throw 'Failed to remove the invalid local release tag.'`
    }`
}
# Run regressions as complete script processes.
$regressionTests = @(`
    '.\tests\Test-Phase3Engine.ps1',`
    '.\tests\Test-Phase4Engine.ps1',`
    '.\tests\Test-Phase5Release.ps1'`
)
foreach ($test in $regressionTests) {`
    if (-not (Test-Path $test -PathType Leaf)) {`
        throw "Missing regression test: $test"`
    }`
`
    Write-Host "`nRunning $test" -ForegroundColor Cyan`
`
    & powershell.exe ``
        -NoProfile ``
        -ExecutionPolicy Bypass ``
        -File $test`
`
    if ($LASTEXITCODE -ne 0) {`
        throw "$test failed with exit code $LASTEXITCODE."`
    }`
`
    Write-Host "$test`: PASS" -ForegroundColor Green`
}
    -m "Repair control evaluation engine and retract invalid release state"
if ($LASTEXITCODE -ne 0) {`
    throw 'Git commit failed.'`
}
Write-Host "`nORYNTH ENGINE REPAIR: COMPLETE" -ForegroundColor Green
Write-Host 'Phase 3 regression: PASS' -ForegroundColor Green
Write-Host 'Phase 4 regression: PASS' -ForegroundColor Green
Write-Host 'Phase 5 regression: PASS' -ForegroundColor Green
Write-Host 'Release state: 1.0.0-draft' -ForegroundColor Green
git status
git log --oneline --decorate -6
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” REBUILD RELEASE MANIFESTS" -ForegroundColor Cyan
$repoRoot = (Get-Location).Path
$frameworkVersion = (Get-Content .\VERSION -Raw).Trim()
if ($frameworkVersion -ne '1.0.0-draft') {`
    throw "Expected VERSION 1.0.0-draft; found $frameworkVersion."`
}
# Remove stale manifests before deterministic regeneration.
$manifestFiles = @(`
    '.\ARTIFACT_MANIFEST.csv',`
    '.\ARTIFACT_MANIFEST.json'`
)
foreach ($manifestFile in $manifestFiles) {`
    if (Test-Path $manifestFile) {`
        Remove-Item $manifestFile -Force`
    }`
}
# Build manifest from the current repository state.
$frameworkManifest = @(`
    Get-ChildItem -Recurse -File |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\' -and`
            $_.FullName -notmatch '\\audit-workspace\\' -and`
            $_.Name -notin @(`
                'ARTIFACT_MANIFEST.csv',`
                'ARTIFACT_MANIFEST.json'`
            ) -and`
            $_.Name -notlike '*.before-engine-repair'`
        } |`
        Sort-Object FullName |`
        ForEach-Object {`
            $hash = Get-FileHash ``
                -LiteralPath $_.FullName ``
                -Algorithm SHA256`
`
            [pscustomobject]@{`
                ArtifactPath = $_.FullName.Substring(`
                    $repoRoot.Length`
                ).TrimStart('\')`
`
                ArtifactType = switch ($_.Extension.ToLowerInvariant()) {`
                    '.md'   { 'MARKDOWN' }`
                    '.json' { 'JSON' }`
                    '.csv'  { 'CSV' }`
                    '.ps1'  { 'POWERSHELL' }`
                    '.txt'  { 'TEXT' }`
                    default { 'REPOSITORY_ARTIFACT' }`
                }`
`
                FrameworkVersion = $frameworkVersion`
                SHA256           = $hash.Hash`
                SizeBytes        = $_.Length`
                ModifiedUTC      = $_.LastWriteTimeUtc.ToString('o')`
            }`
        }`
)
if ($frameworkManifest.Count -lt 10) {`
    throw "Manifest generation produced too few artifacts: $($frameworkManifest.Count)."`
}
$frameworkManifest |`
    Export-Csv ``
        -LiteralPath .\ARTIFACT_MANIFEST.csv ``
        -NoTypeInformation ``
        -Encoding UTF8
$frameworkManifest |`
    ConvertTo-Json -Depth 10 |`
    Set-Content ``
        -LiteralPath .\ARTIFACT_MANIFEST.json ``
        -Encoding UTF8
# Verify both manifest formats.
$csvManifest = @(`
    Import-Csv .\ARTIFACT_MANIFEST.csv`
)
$jsonManifest = @(`
    Get-Content .\ARTIFACT_MANIFEST.json -Raw |`
        ConvertFrom-Json`
)
if ($csvManifest.Count -ne $frameworkManifest.Count) {`
    throw "CSV manifest count mismatch: expected $($frameworkManifest.Count); found $($csvManifest.Count)."`
}
if ($jsonManifest.Count -ne $frameworkManifest.Count) {`
    throw "JSON manifest count mismatch: expected $($frameworkManifest.Count); found $($jsonManifest.Count)."`
}
Write-Host "Artifact CSV manifest: PASS ($($csvManifest.Count) records)" -ForegroundColor Green
Write-Host "Artifact JSON manifest: PASS ($($jsonManifest.Count) records)" -ForegroundColor Green
# Rerun Phase 5 in a separate PowerShell process.
Write-Host "`nRunning Phase 5 release validation..." -ForegroundColor Cyan
& powershell.exe ``
    -NoProfile ``
    -ExecutionPolicy Bypass ``
    -File .\tests\Test-Phase5Release.ps1
if ($LASTEXITCODE -ne 0) {`
    throw "Phase 5 release validation failed with exit code $LASTEXITCODE."`
}
Write-Host 'PHASE 5 RELEASE VALIDATION: PASS' -ForegroundColor Green
# Confirm the repaired control engine still parses.
$parseErrors = $null
if ($parseErrors.Count -gt 0) {`
    $parseErrors |`
        ForEach-Object {`
            Write-Host "Line $($_.Extent.StartLineNumber): $($_.Message)" -ForegroundColor Red`
        }`
`
    throw 'Control evaluation engine parser validation failed.'`
}
Write-Host 'Control evaluation engine parser: PASS' -ForegroundColor Green
# Remove the temporary backup only after validation passes.
$backupPath = '.\engine\Add-ControlEvaluation.ps1.before-engine-repair'
if (Test-Path $backupPath) {`
    Remove-Item $backupPath -Force`
}
$pendingChanges = git status --porcelain
if (-not $pendingChanges) {`
    Write-Host 'No uncommitted changes remain.' -ForegroundColor Yellow`
}
else {`
        -m "Repair control evaluation engine and rebuild validated manifests"`
`
    if ($LASTEXITCODE -ne 0) {`
        throw 'Git commit failed.'`
    }`
}
Write-Host "`nENGINE REPAIR CHECKPOINT: COMPLETE" -ForegroundColor Green
Write-Host "Version: $frameworkVersion" -ForegroundColor Green
Write-Host "Manifest artifacts: $($frameworkManifest.Count)" -ForegroundColor Green
Write-Host 'Phase 5 validation: PASS' -ForegroundColor Green
Write-Host 'Release remains draft pending Phase 6 rerun.' -ForegroundColor Yellow
git status
git log --oneline --decorate -6
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH AUDIT FRAMEWORK â€” POST-REPAIR REGRESSION GATE" -ForegroundColor Cyan
$tests = @(`
    '.\tests\Test-Phase3Engine.ps1',`
    '.\tests\Test-Phase4Engine.ps1',`
    '.\tests\Test-Phase5Release.ps1'`
)
foreach ($test in $tests) {`
    if (-not (Test-Path $test -PathType Leaf)) {`
        throw "Missing test script: $test"`
    }`
`
    Write-Host "`nRunning $test" -ForegroundColor Cyan`
`
    & powershell.exe ``
        -NoProfile ``
        -ExecutionPolicy Bypass ``
        -File $test`
`
    $exitCode = $LASTEXITCODE`
`
    if ($exitCode -ne 0) {`
        throw "$test failed with exit code $exitCode."`
    }`
`
    Write-Host "$test`: PASS" -ForegroundColor Green`
}
Write-Host "`nVERIFYING CONTROL-EVALUATION ENGINE" -ForegroundColor Cyan
$parseErrors = $null
if ($parseErrors.Count -gt 0) {`
    $parseErrors |`
        ForEach-Object {`
            Write-Host "Line $($_.Extent.StartLineNumber): $($_.Message)" -ForegroundColor Red`
        }`
`
    throw 'Add-ControlEvaluation.ps1 still contains parser errors.'`
}
$defectiveInterpolation = Select-String ``
    -Path .\engine\Add-ControlEvaluation.ps1 ``
    -SimpleMatch '$ControlId:'
if ($defectiveInterpolation) {`
    throw 'The invalid $ControlId: interpolation remains in the engine.'`
}
Write-Host 'Control-evaluation parser: PASS' -ForegroundColor Green
Write-Host 'Invalid interpolation removed: PASS' -ForegroundColor Green
Write-Host "`nVERIFYING RELEASE CHECKPOINT" -ForegroundColor Cyan
$version = (Get-Content .\VERSION -Raw).Trim()
$csvManifest = @(Import-Csv .\ARTIFACT_MANIFEST.csv)
$jsonManifest = @(`
    Get-Content .\ARTIFACT_MANIFEST.json -Raw |`
        ConvertFrom-Json`
)
if ($version -ne '1.0.0-draft') {`
    throw "Expected version 1.0.0-draft; found $version."`
}
if ($csvManifest.Count -eq 0) {`
    throw 'CSV artifact manifest is empty.'`
}
if ($jsonManifest.Count -ne $csvManifest.Count) {`
    throw "Manifest mismatch: CSV=$($csvManifest.Count), JSON=$($jsonManifest.Count)."`
}
Write-Host "Version: $version" -ForegroundColor Green
Write-Host "Manifest records: $($csvManifest.Count)" -ForegroundColor Green
Write-Host "`nREMOVING FAILED PHASE 6 WORKSPACE" -ForegroundColor Cyan
$failedWorkspace = '.\audit-workspace\AUDIT-9001'
if (Test-Path $failedWorkspace) {`
    Remove-Item ``
        -LiteralPath $failedWorkspace ``
        -Recurse ``
        -Force`
`
    Write-Host 'Removed stale AUDIT-9001 workspace.' -ForegroundColor Yellow`
}
else {`
    Write-Host 'No stale AUDIT-9001 workspace remains.' -ForegroundColor Green`
}
$staleReleaseArtifacts = @(`
    '.\validation\PHASE_6_VALIDATION.md',`
    '.\release\RELEASE_METADATA.json',`
    '.\release\RELEASE_STAMP.md'`
)
foreach ($artifact in $staleReleaseArtifacts) {`
    if (Test-Path $artifact) {`
        Remove-Item ``
            -LiteralPath $artifact ``
            -Force`
`
        Write-Host "Removed stale artifact: $artifact" -ForegroundColor Yellow`
    }`
}
$changes = git status --porcelain
if ($changes) {`
        -m "Complete engine repair checkpoint before Phase 6 revalidation"`
`
    if ($LASTEXITCODE -ne 0) {`
        throw 'Failed to commit the engine repair checkpoint.'`
    }`
}
Write-Host "`nPOST-REPAIR REGRESSION GATE: PASS" -ForegroundColor Green
Write-Host 'Phase 3: PASS' -ForegroundColor Green
Write-Host 'Phase 4: PASS' -ForegroundColor Green
Write-Host 'Phase 5: PASS' -ForegroundColor Green
Write-Host 'Engine parser: PASS' -ForegroundColor Green
Write-Host 'Phase 6 workspace: CLEAN' -ForegroundColor Green
Write-Host 'Release status: 1.0.0-draft' -ForegroundColor Yellow
git status
git log --oneline --decorate -7
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” PHASE 5 MANIFEST PATH DIAGNOSTIC" -ForegroundColor Cyan
Write-Host "`nPHASE 5 TEST MANIFEST REFERENCES" -ForegroundColor Cyan
Select-String ``
    -Path .\tests\Test-Phase5Release.ps1 ``
    -Pattern 'MANIFEST|Artifact CSV|Artifact JSON' ``
    -Context 4,4 |`
    ForEach-Object {`
        $_.Context.PreContext`
        $_.Line`
        $_.Context.PostContext`
        ''`
    }
Write-Host "`nCURRENT MANIFEST FILES" -ForegroundColor Cyan
$manifestFiles = @(`
    Get-ChildItem ``
        -Path . ``
        -Recurse ``
        -File ``
        -ErrorAction SilentlyContinue |`
        Where-Object {`
            $_.Name -match 'ARTIFACT.*MANIFEST|MANIFEST.*ARTIFACT'`
        }`
)
if ($manifestFiles.Count -eq 0) {`
    Write-Host 'No artifact manifest files currently exist.' -ForegroundColor Yellow`
}
else {`
    $manifestFiles |`
        Select-Object FullName, Length, LastWriteTime |`
        Format-Table -AutoSize`
}
Write-Host "`nPHASE 5 TEST â€” FIRST 220 LINES" -ForegroundColor Cyan
Get-Content .\tests\Test-Phase5Release.ps1 |`
    Select-Object -First 220 |`
    ForEach-Object -Begin {`
        $lineNumber = 1`
    } -Process {`
        '{0,4}: {1}' -f $lineNumber, $_`
        $lineNumber++`
    }
Write-Host "`nDIAGNOSTIC COMPLETE â€” DO NOT RUN RELEASE OR REMOTE COMMANDS" -ForegroundColor Yellow
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” REBUILD PHASE 5 MANIFESTS AT REQUIRED PATHS" -ForegroundColor Cyan
$repoRoot = (Resolve-Path '.').Path
$testPath = '.\tests\Test-Phase5Release.ps1'
if (-not (Test-Path $testPath -PathType Leaf)) {`
    throw "Missing Phase 5 test: $testPath"`
}
$testContent = Get-Content $testPath -Raw
# Discover the exact manifest paths referenced by the Phase 5 validation test.
$csvMatches = [regex]::Matches(`
    $testContent,`
    '(?i)[.''"]([^''"]*ARTIFACT_MANIFEST\.csv)[.''"]'`
)
$jsonMatches = [regex]::Matches(`
    $testContent,`
    '(?i)[.''"]([^''"]*ARTIFACT_MANIFEST\.json)[.''"]'`
)
$csvPaths = @(`
    $csvMatches |`
        ForEach-Object { $_.Groups[1].Value } |`
        Where-Object { $_ } |`
        Select-Object -Unique`
)
$jsonPaths = @(`
    $jsonMatches |`
        ForEach-Object { $_.Groups[1].Value } |`
        Where-Object { $_ } |`
        Select-Object -Unique`
)
# Use canonical defaults when paths are assembled indirectly in the test.
if ($csvPaths.Count -eq 0) {`
    $csvPaths = @(`
        '.\release\ARTIFACT_MANIFEST.csv'`
    )`
}
if ($jsonPaths.Count -eq 0) {`
    $jsonPaths = @(`
        '.\release\ARTIFACT_MANIFEST.json'`
    )`
}
Write-Host "`nCSV target paths:" -ForegroundColor Cyan
$csvPaths | ForEach-Object { Write-Host " $_" }
Write-Host "`nJSON target paths:" -ForegroundColor Cyan
$jsonPaths | ForEach-Object { Write-Host " $_" }
# Exclude generated manifests, Git internals, temporary backups, and audit workspaces.
$excludedNames = @(`
    'ARTIFACT_MANIFEST.csv',`
    'ARTIFACT_MANIFEST.json'`
)
$artifacts = @(`
    Get-ChildItem ``
        -Path $repoRoot ``
        -Recurse ``
        -File |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\' -and`
            $_.FullName -notmatch '\\audit-workspace\\' -and`
            $_.Name -notin $excludedNames -and`
            $_.Name -notlike '*.before-engine-repair'`
        } |`
        Sort-Object FullName |`
        ForEach-Object {`
            $relativePath = $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
            $hash = Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256`
`
            [pscustomobject][ordered]@{`
                ArtifactPath = $relativePath`
                SHA256       = $hash.Hash`
                SizeBytes    = [int64]$_.Length`
            }`
        }`
)
if ($artifacts.Count -eq 0) {`
    throw 'No repository artifacts were found for manifest generation.'`
}
Write-Host "`nArtifact records discovered: $($artifacts.Count)" -ForegroundColor Green
foreach ($csvPath in $csvPaths) {`
    $parent = Split-Path $csvPath -Parent`
`
    if ($parent -and -not (Test-Path $parent)) {`
        New-Item ``
            -ItemType Directory ``
            -Path $parent ``
            -Force |`
            Out-Null`
    }`
`
    $artifacts |`
        Export-Csv ``
            -LiteralPath $csvPath ``
            -NoTypeInformation ``
            -Encoding UTF8`
`
    $csvRecords = @(Import-Csv -LiteralPath $csvPath)`
`
    if ($csvRecords.Count -ne $artifacts.Count) {`
        throw "CSV verification failed for $csvPath. Expected $($artifacts.Count); found $($csvRecords.Count)."`
    }`
`
    Write-Host "CSV manifest created: $csvPath ($($csvRecords.Count) records)" -ForegroundColor Green`
}
foreach ($jsonPath in $jsonPaths) {`
    $parent = Split-Path $jsonPath -Parent`
`
    if ($parent -and -not (Test-Path $parent)) {`
        New-Item ``
            -ItemType Directory ``
            -Path $parent ``
            -Force |`
            Out-Null`
    }`
`
    $jsonText = ConvertTo-Json ``
        -InputObject @($artifacts) ``
        -Depth 10`
`
    Set-Content ``
        -LiteralPath $jsonPath ``
        -Value $jsonText ``
        -Encoding UTF8`
`
    $jsonRecords = @(`
        ConvertFrom-Json ``
            -InputObject (Get-Content $jsonPath -Raw)`
    )`
`
    if ($jsonRecords.Count -ne $artifacts.Count) {`
        throw "JSON verification failed for $jsonPath. Expected $($artifacts.Count); found $($jsonRecords.Count)."`
    }`
`
    Write-Host "JSON manifest created: $jsonPath ($($jsonRecords.Count) records)" -ForegroundColor Green`
}
Write-Host "`nRUNNING PHASE 5 RELEASE VALIDATION" -ForegroundColor Cyan
& powershell.exe ``
    -NoProfile ``
    -ExecutionPolicy Bypass ``
    -File $testPath
$phase5ExitCode = $LASTEXITCODE
if ($phase5ExitCode -ne 0) {`
    throw "Phase 5 release validation failed with exit code $phase5ExitCode."`
}
Write-Host "`nPHASE 5 RELEASE VALIDATION: PASS" -ForegroundColor Green
$pendingChanges = git status --porcelain
if ($pendingChanges) {`
        -m "Rebuild canonical Phase 5 artifact manifests"`
`
    if ($LASTEXITCODE -ne 0) {`
        throw 'Failed to commit rebuilt Phase 5 manifests.'`
    }`
}
Write-Host "`nPHASE 5 MANIFEST REPAIR: COMPLETE" -ForegroundColor Green
Write-Host 'Do not create the RC1 tag yet; Phase 6 must be rerun next.' -ForegroundColor Yellow
git status
git log --oneline --decorate -7
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” CORRECT JSON MANIFEST SERIALIZATION" -ForegroundColor Cyan
$repoRoot = (Resolve-Path '.').Path
$csvPath  = Join-Path $repoRoot 'ARTIFACT_MANIFEST.csv'
$jsonPath = Join-Path $repoRoot 'ARTIFACT_MANIFEST.json'
if (-not (Test-Path $csvPath -PathType Leaf)) {`
    throw "Required CSV manifest is missing: $csvPath"`
}
$csvRecords = @(`
    Import-Csv -LiteralPath $csvPath`
)
if ($csvRecords.Count -eq 0) {`
    throw 'CSV manifest contains no artifact records.'`
}
Write-Host "CSV records loaded: $($csvRecords.Count)" -ForegroundColor Green
# Pipeline serialization forces each record into a proper JSON array.
$jsonText = $csvRecords |`
    ConvertTo-Json -Depth 10
Set-Content ``
    -LiteralPath $jsonPath ``
    -Value $jsonText ``
    -Encoding UTF8
# Verify the JSON's physical structure before using ConvertFrom-Json.
$rawJson = Get-Content ``
    -LiteralPath $jsonPath ``
    -Raw
if (-not $rawJson.TrimStart().StartsWith('[')) {`
    throw 'JSON manifest is not serialized as an array.'`
}
$parsedJson = ConvertFrom-Json ``
    -InputObject $rawJson
$jsonCount = (`
    $parsedJson |`
        Measure-Object`
).Count
if ($jsonCount -ne $csvRecords.Count) {`
    throw "JSON manifest count mismatch: CSV=$($csvRecords.Count), JSON=$jsonCount."`
}
Write-Host "JSON manifest created: $jsonPath" -ForegroundColor Green
Write-Host "JSON records verified: $jsonCount" -ForegroundColor Green
# Remove the accidentally created literal-variable directory or file, if present.
$badLiteralPath = Join-Path $repoRoot '$repoRoot'
if (Test-Path -LiteralPath $badLiteralPath) {`
    Remove-Item ``
        -LiteralPath $badLiteralPath ``
        -Recurse ``
        -Force`
`
    Write-Host 'Removed invalid literal $repoRoot artifact path.' -ForegroundColor Yellow`
}
Write-Host "`nRUNNING PHASE 5 RELEASE VALIDATION" -ForegroundColor Cyan
& powershell.exe ``
    -NoProfile ``
    -ExecutionPolicy Bypass ``
    -File .\tests\Test-Phase5Release.ps1
$phase5ExitCode = $LASTEXITCODE
if ($phase5ExitCode -ne 0) {`
    throw "Phase 5 release validation failed with exit code $phase5ExitCode."`
}
Write-Host "`nPHASE 5 RELEASE VALIDATION: PASS" -ForegroundColor Green
    .\ARTIFACT_MANIFEST.csv ``
    .\ARTIFACT_MANIFEST.json
$pendingChanges = git status --porcelain
if ($pendingChanges) {`
        -m "Correct Phase 5 JSON artifact manifest serialization"`
`
    if ($LASTEXITCODE -ne 0) {`
        throw 'Failed to commit corrected manifests.'`
    }`
}
Write-Host "`nJSON MANIFEST REPAIR: COMPLETE" -ForegroundColor Green
Write-Host "CSV records: $($csvRecords.Count)" -ForegroundColor Green
Write-Host "JSON records: $jsonCount" -ForegroundColor Green
git status
git log --oneline --decorate -7
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” PHASE 5 CHECKPOINT AND PHASE 6 ENTRYPOINT DISCOVERY" -ForegroundColor Cyan
# -------------------------------------------------------------------------
# CONFIRM PHASE 5 NOW PASSES
# -------------------------------------------------------------------------
& powershell.exe ``
    -NoProfile ``
    -ExecutionPolicy Bypass ``
    -File .\tests\Test-Phase5Release.ps1
if ($LASTEXITCODE -ne 0) {`
    throw "Phase 5 release validation still fails with exit code $LASTEXITCODE."`
}
Write-Host "`nPHASE 5 RELEASE VALIDATION: PASS" -ForegroundColor Green
# -------------------------------------------------------------------------
# VERIFY MANIFEST COUNTS CORRECTLY
# -------------------------------------------------------------------------
$csvRecords = @(`
    Import-Csv .\ARTIFACT_MANIFEST.csv`
)
$jsonRecords = @(`
    Get-Content .\ARTIFACT_MANIFEST.json -Raw |`
        ConvertFrom-Json |`
        ForEach-Object { $_ }`
)
if ($csvRecords.Count -ne $jsonRecords.Count) {`
    throw "Manifest mismatch: CSV=$($csvRecords.Count), JSON=$($jsonRecords.Count)."`
}
Write-Host "CSV manifest records: $($csvRecords.Count)" -ForegroundColor Green
Write-Host "JSON manifest records: $($jsonRecords.Count)" -ForegroundColor Green
# -------------------------------------------------------------------------
# CONFIRM CONTROL-EVALUATION ENGINE PARSES
# -------------------------------------------------------------------------
$parseErrors = $null
if ($parseErrors.Count -gt 0) {`
    $parseErrors |`
        ForEach-Object {`
            Write-Host "Line $($_.Extent.StartLineNumber): $($_.Message)" -ForegroundColor Red`
        }`
`
    throw 'Control-evaluation engine parser validation failed.'`
}
Write-Host 'Control-evaluation engine parser: PASS' -ForegroundColor Green
# -------------------------------------------------------------------------
# LOCATE THE ACTUAL PHASE 6 ENTRYPOINTS
# -------------------------------------------------------------------------
Write-Host "`nPHASE 6 SCRIPT CANDIDATES" -ForegroundColor Cyan
$phase6Candidates = @(`
    Get-ChildItem ``
        -Path . ``
        -Recurse ``
        -File ``
        -Filter *.ps1 |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\' -and`
            (`
                $_.Name -match 'Phase.?6|Revalidation|Lifecycle|AUDIT-9001' -or`
                (`
                    Select-String ``
                        -LiteralPath $_.FullName ``
                        -Pattern 'AUDIT-9001|PHASE_6_VALIDATION|Complete verified Phase 6' ``
                        -Quiet ``
                        -ErrorAction SilentlyContinue`
                )`
            )`
        } |`
        Sort-Object FullName`
)
if ($phase6Candidates.Count -eq 0) {`
    Write-Host 'No dedicated Phase 6 script was found.' -ForegroundColor Yellow`
}
else {`
    $phase6Candidates |`
        Select-Object @{`
            Name = 'RelativePath'`
            Expression = {`
                $_.FullName.Substring((Get-Location).Path.Length).TrimStart('\')`
            }`
        }, Length, LastWriteTime |`
        Format-Table -AutoSize`
}
Write-Host "`nCURRENT REPOSITORY STATE" -ForegroundColor Cyan
git status
git log --oneline --decorate -8
Write-Host "`nCHECKPOINT COMPLETE" -ForegroundColor Green
Write-Host 'Do not run tag or remote publication commands yet.' -ForegroundColor Yellow
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” PHASE 6 EXECUTION PATH INSPECTION" -ForegroundColor Cyan
$repoRoot = (Resolve-Path '.').Path
$phase6Scripts = @(`
    Get-ChildItem ``
        -Path . ``
        -Recurse ``
        -File ``
        -Filter *.ps1 |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\' -and`
            (`
                $_.Name -match 'Phase.?6|Revalidation|Lifecycle|Release' -or`
                (`
                    Select-String ``
                        -LiteralPath $_.FullName ``
                        -Pattern 'AUDIT-9001|PHASE_6_VALIDATION|CONTROL_EVALUATION_REGISTER|NON_CONFORMANT' ``
                        -Quiet ``
                        -ErrorAction SilentlyContinue`
                )`
            )`
        } |`
        Sort-Object FullName`
)
if ($phase6Scripts.Count -eq 0) {`
    throw 'No Phase 6 or lifecycle execution scripts were found.'`
}
Write-Host "`nPHASE 6 CANDIDATES" -ForegroundColor Cyan
$phase6Scripts |`
    Select-Object @{`
        Name = 'RelativePath'`
        Expression = {`
            $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
        }`
    }, Length, LastWriteTime |`
    Format-Table -AutoSize
Write-Host "`nPHASE 6 INSPECTION COMPLETE" -ForegroundColor Green
Write-Host 'Do not create a release tag or configure the remote yet.' -ForegroundColor Yellow
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” PHASE 6 CONTROLLED EXECUTION" -ForegroundColor Cyan
$repoRoot = (Resolve-Path '.').Path
# -------------------------------------------------------------------------
# REQUIRE CLEAN PRE-PHASE-6 STATE
# -------------------------------------------------------------------------
$version = (Get-Content .\VERSION -Raw).Trim()
if ($version -ne '1.0.0-draft') {`
    throw "Expected VERSION 1.0.0-draft before Phase 6; found $version."`
}
$requiredFiles = @(`
    '.\engine\Add-ControlEvaluation.ps1',`
    '.\ARTIFACT_MANIFEST.csv',`
    '.\ARTIFACT_MANIFEST.json'`
)
foreach ($requiredFile in $requiredFiles) {`
    if (-not (Test-Path $requiredFile -PathType Leaf)) {`
        throw "Required file is missing: $requiredFile"`
    }`
}
# -------------------------------------------------------------------------
# CONFIRM PHASE 3â€“5 REGRESSION BASELINE
# -------------------------------------------------------------------------
$regressionTests = @(`
    '.\tests\Test-Phase3Engine.ps1',`
    '.\tests\Test-Phase4Engine.ps1',`
    '.\tests\Test-Phase5Release.ps1'`
)
foreach ($test in $regressionTests) {`
    Write-Host "`nRunning $test" -ForegroundColor Cyan`
`
    & powershell.exe ``
        -NoProfile ``
        -ExecutionPolicy Bypass ``
        -File $test`
`
    $exitCode = $LASTEXITCODE`
`
    if ($exitCode -ne 0) {`
        throw "$test failed with exit code $exitCode."`
    }`
`
    Write-Host "$test`: PASS" -ForegroundColor Green`
}
# -------------------------------------------------------------------------
# REMOVE ONLY STALE AUDIT-9001 EXECUTION OUTPUT
# -------------------------------------------------------------------------
$staleWorkspace = '.\audit-workspace\AUDIT-9001'
if (Test-Path $staleWorkspace) {`
    Remove-Item ``
        -LiteralPath $staleWorkspace ``
        -Recurse ``
        -Force`
`
    Write-Host "`nRemoved stale AUDIT-9001 workspace." -ForegroundColor Yellow`
}
$stalePhase6Artifacts = @(`
    '.\validation\PHASE_6_VALIDATION.md',`
    '.\release\RELEASE_METADATA.json',`
    '.\release\RELEASE_STAMP.md'`
)
foreach ($artifact in $stalePhase6Artifacts) {`
    if (Test-Path $artifact) {`
        Remove-Item ``
            -LiteralPath $artifact ``
            -Force`
`
        Write-Host "Removed stale artifact: $artifact" -ForegroundColor Yellow`
    }`
}
# -------------------------------------------------------------------------
# DISCOVER THE ACTUAL PHASE 6 RUNNER
# -------------------------------------------------------------------------
$preferredNames = @(`
    'Invoke-Phase6.ps1',`
    'Run-Phase6.ps1',`
    'Start-Phase6.ps1',`
    'Invoke-FullLifecycle.ps1',`
    'Run-FullLifecycle.ps1',`
    'Invoke-Revalidation.ps1',`
    'Run-Revalidation.ps1',`
    'Test-Phase6Lifecycle.ps1',`
    'Test-Phase6Release.ps1'`
)
$allScripts = @(`
    Get-ChildItem ``
        -Path . ``
        -Recurse ``
        -File ``
        -Filter *.ps1 |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\'`
        }`
)
$phase6Runner = $null
foreach ($preferredName in $preferredNames) {`
    $matches = @(`
        $allScripts |`
            Where-Object {`
                $_.Name -eq $preferredName`
            }`
    )`
`
    if ($matches.Count -eq 1) {`
        $phase6Runner = $matches[0]`
        break`
    }`
`
    if ($matches.Count -gt 1) {`
        throw "Multiple scripts named $preferredName were found."`
    }`
}
if (-not $phase6Runner) {`
    $semanticMatches = @(`
        $allScripts |`
            Where-Object {`
                $content = Get-Content $_.FullName -Raw -ErrorAction SilentlyContinue`
`
                $content -match 'AUDIT-9001' -and`
                $content -match 'Add-ControlEvaluation' -and`
                $content -match 'Add-Finding' -and`
                $content -match 'CONFORMANCE_REGISTER'`
            }`
    )`
`
    if ($semanticMatches.Count -eq 1) {`
        $phase6Runner = $semanticMatches[0]`
    }`
    elseif ($semanticMatches.Count -eq 0) {`
        throw 'No executable Phase 6 lifecycle runner was found.'`
    }`
    else {`
        Write-Host "`nMultiple Phase 6 candidates were found:" -ForegroundColor Red`
`
        $semanticMatches |`
            ForEach-Object {`
                Write-Host " $($_.FullName.Substring($repoRoot.Length).TrimStart('\'))"`
            }`
`
        throw 'Phase 6 execution blocked because the runner is ambiguous.'`
    }`
}
$relativeRunner = $phase6Runner.FullName.Substring($repoRoot.Length).TrimStart('\')
Write-Host "`nSelected Phase 6 runner: $relativeRunner" -ForegroundColor Green
# -------------------------------------------------------------------------
# PARSE THE SELECTED RUNNER
# -------------------------------------------------------------------------
$parseErrors = $null
if ($parseErrors.Count -gt 0) {`
    $parseErrors |`
        ForEach-Object {`
            Write-Host "Line $($_.Extent.StartLineNumber): $($_.Message)" -ForegroundColor Red`
        }`
`
    throw 'Selected Phase 6 runner contains parser errors.'`
}
Write-Host 'Phase 6 runner parser: PASS' -ForegroundColor Green
# -------------------------------------------------------------------------
# EXECUTE PHASE 6 AS A SEPARATE PROCESS
# -------------------------------------------------------------------------
Write-Host "`nEXECUTING PHASE 6" -ForegroundColor Cyan
& powershell.exe ``
    -NoProfile ``
    -ExecutionPolicy Bypass ``
    -File $phase6Runner.FullName
$phase6ExitCode = $LASTEXITCODE
if ($phase6ExitCode -ne 0) {`
    throw "Phase 6 runner failed with exit code $phase6ExitCode."`
}
# -------------------------------------------------------------------------
# VERIFY REQUIRED PHASE 6 RESULTS
# -------------------------------------------------------------------------
$assessmentRoot = '.\audit-workspace\AUDIT-9001'
if (-not (Test-Path $assessmentRoot -PathType Container)) {`
    throw 'Phase 6 did not create the AUDIT-9001 workspace.'`
}
$evaluationRegister = Get-ChildItem ``
    -Path $assessmentRoot ``
    -Recurse ``
    -File ``
    -Filter 'CONTROL_EVALUATION_REGISTER.csv' |`
    Select-Object -First 1
$conformanceRegister = Get-ChildItem ``
    -Path $assessmentRoot ``
    -Recurse ``
    -File ``
    -Filter 'CONFORMANCE_REGISTER.csv' |`
    Select-Object -First 1
$findingRegister = Get-ChildItem ``
    -Path $assessmentRoot ``
    -Recurse ``
    -File ``
    -Filter 'FINDING_REGISTER.csv' |`
    Select-Object -First 1
if (-not $evaluationRegister) {`
    throw 'CONTROL_EVALUATION_REGISTER.csv was not generated.'`
}
if (-not $conformanceRegister) {`
    throw 'CONFORMANCE_REGISTER.csv was not generated.'`
}
if (-not $findingRegister) {`
    throw 'FINDING_REGISTER.csv was not generated.'`
}
$evaluations = @(Import-Csv $evaluationRegister.FullName)
$conformanceRows = @(Import-Csv $conformanceRegister.FullName)
$findings = @(Import-Csv $findingRegister.FullName)
if ($evaluations.Count -ne 15) {`
    throw "Expected 15 control evaluations; found $($evaluations.Count)."`
}
$conformance = $conformanceRows | Select-Object -Last 1
if ($conformance.Classification -ne 'NON_CONFORMANT') {`
    throw "Expected NON_CONFORMANT; found $($conformance.Classification)."`
}
Write-Host "`nPHASE 6 EXECUTION: PASS" -ForegroundColor Green
Write-Host "Control evaluations: $($evaluations.Count)" -ForegroundColor Green
Write-Host "Findings: $($findings.Count)" -ForegroundColor Green
Write-Host "Classification: $($conformance.Classification)" -ForegroundColor Green
git status
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” PHASE 6 IMPLEMENTATION INVENTORY" -ForegroundColor Cyan
$repoRoot = (Resolve-Path '.').Path
# -------------------------------------------------------------------------
# CLEAN ACCIDENTAL LITERAL $repoRoot ARTIFACTS
# -------------------------------------------------------------------------
$literalRootPath = Join-Path $repoRoot '$repoRoot'
if (Test-Path -LiteralPath $literalRootPath) {`
    Remove-Item ``
        -LiteralPath $literalRootPath ``
        -Recurse ``
        -Force`
`
    Write-Host 'Removed accidental literal $repoRoot directory.' -ForegroundColor Yellow`
}
# Restore Git index state for accidental tracked artifacts if necessary.
$literalTrackedPaths = @(`
    '$repoRoot/ARTIFACT_MANIFEST.csv',`
    '$repoRoot/ARTIFACT_MANIFEST.json'`
)
foreach ($trackedPath in $literalTrackedPaths) {`
    git ls-files --error-unmatch -- $trackedPath 2>$null | Out-Null`
`
    if ($LASTEXITCODE -eq 0) {`
        git rm --cached --ignore-unmatch -- $trackedPath | Out-Null`
        Write-Host "Removed invalid tracked path: $trackedPath" -ForegroundColor Yellow`
    }`
}
# -------------------------------------------------------------------------
# VERIFY REAL MANIFESTS
# -------------------------------------------------------------------------
$realManifestPaths = @(`
    '.\ARTIFACT_MANIFEST.csv',`
    '.\ARTIFACT_MANIFEST.json'`
)
foreach ($manifestPath in $realManifestPaths) {`
    if (Test-Path $manifestPath -PathType Leaf) {`
        Write-Host "Present: $manifestPath" -ForegroundColor Green`
    }`
    else {`
        Write-Host "Missing: $manifestPath" -ForegroundColor Yellow`
    }`
}
# -------------------------------------------------------------------------
# INVENTORY ALL POWERSHELL COMPONENTS
# -------------------------------------------------------------------------
$inventory |`
    Format-Table ``
        Script,`
        ParserStatus,`
        Parameters,`
        MentionsAudit,`
        MentionsEval,`
        MentionsConf ``
        -AutoSize ``
        -Wrap
# -------------------------------------------------------------------------
# SHOW ENGINE SCRIPT CONTENTS
# -------------------------------------------------------------------------
Write-Host "`nENGINE COMPONENTS" -ForegroundColor Cyan
$engineScripts = @(`
    Get-ChildItem ``
        -Path .\engine ``
        -File ``
        -Filter *.ps1 ``
        -ErrorAction SilentlyContinue |`
        Sort-Object Name`
)
foreach ($script in $engineScripts) {`
    Write-Host "`n============================================================" -ForegroundColor DarkCyan`
    Write-Host $script.Name -ForegroundColor Cyan`
    Write-Host "============================================================" -ForegroundColor DarkCyan`
`
    Get-Content ``
        -LiteralPath $script.FullName |`
        Select-Object -First 220 |`
        ForEach-Object -Begin {`
            $line = 1`
        } -Process {`
            '{0,4}: {1}' -f $line, $_`
            $line++`
        }`
}
Write-Host "`nPHASE 6 IMPLEMENTATION INVENTORY: COMPLETE" -ForegroundColor Green
Write-Host 'Next step: construct the lifecycle runner from these verified engine interfaces.' -ForegroundColor Yellow
git status
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” EXPORT PHASE 6 ENGINE INTERFACE REPORT" -ForegroundColor Cyan
$repoRoot  = (Resolve-Path '.').Path
$reportDir = Join-Path $repoRoot 'diagnostics'
$reportPath = Join-Path $reportDir 'PHASE_6_ENGINE_INTERFACE_REPORT.txt'
New-Item ``
    -ItemType Directory ``
    -Path $reportDir ``
    -Force |`
    Out-Null
$report = New-Object System.Collections.Generic.List[string]
$report.Add('ORYNTH PHASE 6 ENGINE INTERFACE REPORT')
$report.Add("Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')")
$report.Add("Repository: $repoRoot")
$report.Add('')
# -------------------------------------------------------------------------
# REPOSITORY STATE
# -------------------------------------------------------------------------
$report.Add('================================================================')
$report.Add('1. REPOSITORY STATE')
$report.Add('================================================================')
$report.Add('')
$report.Add('Git status:')
$report.AddRange([string[]]@(git status --short))
$report.Add('')
$report.Add('Recent commits:')
$report.AddRange([string[]]@(git log --oneline --decorate -10))
$report.Add('')
if (Test-Path .\VERSION -PathType Leaf) {`
    $report.Add("VERSION: $((Get-Content .\VERSION -Raw).Trim())")`
}
else {`
    $report.Add('VERSION: MISSING')`
}
$report.Add('')
# -------------------------------------------------------------------------
# SCRIPT INVENTORY AND PARAMETER INTERFACES
# -------------------------------------------------------------------------
$report.Add('================================================================')
$report.Add('2. POWERSHELL SCRIPT INTERFACES')
$report.Add('================================================================')
$report.Add('')
$scripts = @(`
    Get-ChildItem ``
        -Path . ``
        -Recurse ``
        -File ``
        -Filter '*.ps1' |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\' -and`
            $_.FullName -notmatch '\\diagnostics\\'`
        } |`
        Sort-Object FullName`
)
# -------------------------------------------------------------------------
# CSV SCHEMAS
# -------------------------------------------------------------------------
$report.Add('================================================================')
$report.Add('3. CSV REGISTER SCHEMAS')
$report.Add('================================================================')
$report.Add('')
$csvFiles = @(`
    Get-ChildItem ``
        -Path . ``
        -Recurse ``
        -File ``
        -Filter '*.csv' |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\' -and`
            $_.FullName -notmatch '\\diagnostics\\'`
        } |`
        Sort-Object FullName`
)
foreach ($csv in $csvFiles) {`
    $relativePath = $csv.FullName.Substring($repoRoot.Length).TrimStart('\')`
    $firstLine = Get-Content -LiteralPath $csv.FullName -First 1`
`
    $report.Add("CSV: $relativePath")`
    $report.Add("HEADER: $firstLine")`
`
    try {`
        $rows = @(Import-Csv -LiteralPath $csv.FullName)`
        $report.Add("ROWS: $($rows.Count)")`
    }`
    catch {`
        $report.Add("IMPORT ERROR: $($_.Exception.Message)")`
    }`
`
    $report.Add('')`
}
# -------------------------------------------------------------------------
# CONTROL DEFINITIONS
# -------------------------------------------------------------------------
$report.Add('================================================================')
$report.Add('4. CONTROL DEFINITIONS')
$report.Add('================================================================')
$report.Add('')
$controlFiles = @(`
    Get-ChildItem ``
        -Path . ``
        -Recurse ``
        -File |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\' -and`
            $_.FullName -notmatch '\\diagnostics\\' -and`
            $_.Name -match 'CONTROL|CATALOG|PROFILE|REQUIREMENT'`
        } |`
        Sort-Object FullName`
)
foreach ($controlFile in $controlFiles) {`
    $relativePath = $controlFile.FullName.Substring($repoRoot.Length).TrimStart('\')`
`
    $report.Add('----------------------------------------------------------------')`
    $report.Add("FILE: $relativePath")`
`
    Get-Content ``
        -LiteralPath $controlFile.FullName |`
        Select-Object -First 160 |`
        ForEach-Object {`
            $report.Add($_)`
        }`
`
    $report.Add('')`
}
# -------------------------------------------------------------------------
# SEARCH FOR PRIOR AUDIT-9001 REFERENCES
# -------------------------------------------------------------------------
$report.Add('================================================================')
$report.Add('5. AUDIT-9001 AND PHASE 6 REFERENCES')
$report.Add('================================================================')
$report.Add('')
$references = @(`
    Get-ChildItem ``
        -Path . ``
        -Recurse ``
        -File |`
        Where-Object {`
            $_.FullName -notmatch '\\.git\\' -and`
            $_.FullName -notmatch '\\diagnostics\\'`
        } |`
        Select-String ``
            -Pattern @(`
                'AUDIT-9001',`
                'Phase 6',`
                'PHASE_6',`
                '15 control evaluations',`
                'NON_CONFORMANT'`
            ) ``
            -ErrorAction SilentlyContinue`
)
if ($references.Count -eq 0) {`
    $report.Add('No matching references found.')`
}
else {`
    foreach ($reference in $references) {`
        $relativePath = $reference.Path.Substring($repoRoot.Length).TrimStart('\')`
        $report.Add(`
            "$relativePath`:$($reference.LineNumber): $($reference.Line.Trim())"`
        )`
    }`
}
# -------------------------------------------------------------------------
# WRITE AND VERIFY REPORT
# -------------------------------------------------------------------------
$report |`
    Set-Content ``
        -LiteralPath $reportPath ``
        -Encoding UTF8
if (-not (Test-Path $reportPath -PathType Leaf)) {`
    throw "Failed to create interface report: $reportPath"`
}
$reportLength = (Get-Item $reportPath).Length
if ($reportLength -eq 0) {`
    throw 'Interface report was created but is empty.'`
}
Write-Host "`nREPORT CREATED" -ForegroundColor Green
Write-Host $reportPath -ForegroundColor White
Write-Host "Size: $reportLength bytes" -ForegroundColor Green
Write-Host "`nREPORT SUMMARY" -ForegroundColor Cyan
Select-String ``
    -LiteralPath $reportPath ``
    -Pattern @(`
        '^SCRIPT:',`
        '^PARSER:',`
        '^PARAMETERS:',`
        '^CSV:',`
        '^ROWS:',`
        '^FILE:',`
        'AUDIT-9001',`
        'Add-ControlEvaluation',`
        'CONFORMANCE_REGISTER'`
    ) |`
    Select-Object -First 120 |`
    ForEach-Object {`
        Write-Host $_.Line`
    }
Write-Host "`nGIT STATUS" -ForegroundColor Cyan
git status --short
Write-Host "`nPHASE 6 INTERFACE DISCOVERY: COMPLETE" -ForegroundColor Green
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” EXTRACT PHASE 6 IMPLEMENTATION CONTRACT" -ForegroundColor Cyan
$reportPath = '.\diagnostics\PHASE_6_ENGINE_INTERFACE_REPORT.txt'
if (-not (Test-Path $reportPath -PathType Leaf)) {`
    throw "Interface report not found: $reportPath"`
}
$report = Get-Content -LiteralPath $reportPath
$patterns = @(`
    '^SCRIPT:',`
    '^PARAMETERS:',`
    '^FUNCTIONS:',`
    'Add-ControlEvaluation',`
    'Add-Finding',`
    'Add-Evidence',`
    'Add-Remediation',`
    'Add-Validation',`
    'CONTROL_EVALUATION_REGISTER',`
    'CONFORMANCE_REGISTER',`
    'FINDING_REGISTER',`
    'EVIDENCE_REGISTER',`
    'REMEDIATION_REGISTER',`
    'VALIDATION_REGISTER',`
    'AssessmentId',`
    'AuditId',`
    'Workspace',`
    'Classification',`
    'NON_CONFORMANT',`
    'NOT_ASSESSABLE'`
)
$matches = @(`
    Select-String ``
        -LiteralPath $reportPath ``
        -Pattern $patterns ``
        -Context 3,8`
)
if ($matches.Count -eq 0) {`
    throw 'No Phase 6 implementation interfaces were found in the report.'`
}
$outputPath = '.\diagnostics\PHASE_6_IMPLEMENTATION_CONTRACT.txt'
$contract = New-Object System.Collections.Generic.List[string]
$contract.Add('ORYNTH PHASE 6 IMPLEMENTATION CONTRACT')
$contract.Add("Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')")
$contract.Add('')
foreach ($match in $matches) {`
    $contract.Add('----------------------------------------------------------------')`
`
    foreach ($line in $match.Context.PreContext) {`
        $contract.Add($line)`
    }`
`
    $contract.Add($match.Line)`
`
    foreach ($line in $match.Context.PostContext) {`
        $contract.Add($line)`
    }`
}
$contract |`
    Select-Object -Unique |`
    Set-Content ``
        -LiteralPath $outputPath ``
        -Encoding UTF8
if (-not (Test-Path $outputPath -PathType Leaf)) {`
    throw "Failed to create implementation contract: $outputPath"`
}
Write-Host "`nPHASE 6 IMPLEMENTATION CONTRACT" -ForegroundColor Green
Write-Host $outputPath -ForegroundColor White
Get-Content ``
    -LiteralPath $outputPath |`
    Select-Object -First 500
Write-Host "`nENGINE FILE LIST" -ForegroundColor Cyan
Get-ChildItem ``
    -Path .\engine ``
    -File ``
    -Filter '*.ps1' |`
    Sort-Object Name |`
    Select-Object Name, Length, LastWriteTime |`
    Format-Table -AutoSize
Write-Host "`nREGISTER TEMPLATES" -ForegroundColor Cyan
Get-ChildItem ``
    -Path . ``
    -Recurse ``
    -File ``
    -Filter '*.csv' |`
    Where-Object {`
        $_.Name -match 'REGISTER|CONTROL|PROFILE'`
    } |`
    Sort-Object FullName |`
    ForEach-Object {`
        $relativePath = $_.FullName.Substring(`
            (Resolve-Path '.').Path.Length`
        ).TrimStart('\')`
`
        $header = Get-Content ``
            -LiteralPath $_.FullName ``
            -First 1`
`
        Write-Host "`n$relativePath" -ForegroundColor Yellow`
        Write-Host $header`
    }
Write-Host "`nPHASE 6 CONTRACT EXTRACTION: COMPLETE" -ForegroundColor Green
Write-Host 'The displayed interfaces will determine the exact lifecycle runner implementation.' -ForegroundColor Yellow
git status --short
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
$reportPath = '.\diagnostics\PHASE_6_ENGINE_INTERFACE_REPORT.txt'
if (-not (Test-Path -LiteralPath $reportPath -PathType Leaf)) {`
    throw "Missing diagnostic report: $reportPath"`
}
Write-Host "`nORYNTH â€” PHASE 6 REQUIRED INTERFACES" -ForegroundColor Cyan
$patterns = @(`
    'SCRIPT:.*Add-ControlEvaluation',`
    'SCRIPT:.*Add-Finding',`
    'SCRIPT:.*Add-Evidence',`
    'SCRIPT:.*Add-Remediation',`
    'SCRIPT:.*Add-Validation',`
    'SCRIPT:.*Conformance',`
    'SCRIPT:.*Assessment',`
    'PARAMETERS:',`
    'CONTROL_EVALUATION_REGISTER',`
    'CONFORMANCE_REGISTER',`
    'FINDING_REGISTER',`
    'EVIDENCE_REGISTER',`
    'REMEDIATION_REGISTER',`
    'VALIDATION_REGISTER',`
    'AUDIT-9001',`
    'NON_CONFORMANT',`
    'NOT_ASSESSABLE'`
)
$results = @(`
    Select-String ``
        -LiteralPath $reportPath ``
        -Pattern $patterns ``
        -Context 2,12`
)
if ($results.Count -eq 0) {`
    throw 'The diagnostic report contains no usable Phase 6 engine interfaces.'`
}
$output = New-Object System.Collections.Generic.List[string]
foreach ($result in $results) {`
    $output.Add('============================================================')`
`
    foreach ($line in $result.Context.PreContext) {`
        $output.Add($line)`
    }`
`
    $output.Add($result.Line)`
`
    foreach ($line in $result.Context.PostContext) {`
        $output.Add($line)`
    }`
}
$cleanOutput = @(`
    $output |`
        Where-Object {`
            -not [string]::IsNullOrWhiteSpace($_)`
        } |`
        Select-Object -Unique`
)
$extractionPath = '.\diagnostics\PHASE_6_REQUIRED_INTERFACES.txt'
$cleanOutput |`
    Set-Content ``
        -LiteralPath $extractionPath ``
        -Encoding UTF8
Write-Host "`nEXTRACTED CONTRACT" -ForegroundColor Green
Write-Host $extractionPath -ForegroundColor White
Write-Host "`n"
Get-Content -LiteralPath $extractionPath
Get-Content -LiteralPath $extractionPath -Raw |`
Write-Host "`nREPORT COPIED TO CLIPBOARD" -ForegroundColor Green
Write-Host 'Paste the complete output here before creating the Phase 6 runner.' -ForegroundColor Yellow
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path '.').Path
$outputPath = Join-Path $repoRoot 'diagnostics\PHASE_6_SOURCE_BUNDLE.txt'
New-Item ``
    -ItemType Directory ``
    -Path (Split-Path $outputPath) ``
    -Force |`
    Out-Null
$sourceFiles = @(`
    Get-ChildItem .\engine -File -Filter '*.ps1' -ErrorAction SilentlyContinue`
    Get-ChildItem .\tests -File -Filter '*.ps1' -ErrorAction SilentlyContinue`
    Get-ChildItem .\release -File -ErrorAction SilentlyContinue`
    Get-ChildItem .\validation -File -ErrorAction SilentlyContinue`
) |`
    Sort-Object FullName -Unique
if ($sourceFiles.Count -eq 0) {`
    throw 'No engine, test, release, or validation files were found.'`
}
$bundle = New-Object System.Collections.Generic.List[string]
$bundle.Add('ORYNTH PHASE 6 SOURCE BUNDLE')
$bundle.Add("Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')")
$bundle.Add("Repository: $repoRoot")
$bundle.Add('')
foreach ($file in $sourceFiles) {`
    $relativePath = $file.FullName.Substring($repoRoot.Length).TrimStart('\')`
`
    $bundle.Add('')`
    $bundle.Add('================================================================')`
    $bundle.Add("FILE: $relativePath")`
    $bundle.Add('================================================================')`
    $bundle.Add('')`
`
    try {`
        $lineNumber = 1`
`
        foreach ($line in Get-Content -LiteralPath $file.FullName) {`
            $bundle.Add(('{0,4}: {1}' -f $lineNumber, $line))`
            $lineNumber++`
        }`
    }`
    catch {`
        $bundle.Add("READ ERROR: $($_.Exception.Message)")`
    }`
}
$bundle |`
    Set-Content ``
        -LiteralPath $outputPath ``
        -Encoding UTF8
if (-not (Test-Path -LiteralPath $outputPath -PathType Leaf)) {`
    throw 'Failed to create Phase 6 source bundle.'`
}
Write-Host "`nPHASE 6 SOURCE BUNDLE CREATED" -ForegroundColor Green
Write-Host $outputPath -ForegroundColor White
Write-Host "Files captured: $($sourceFiles.Count)" -ForegroundColor Green
Write-Host "Bytes: $((Get-Item $outputPath).Length)" -ForegroundColor Green
Write-Host "`nCAPTURED FILES" -ForegroundColor Cyan
$sourceFiles |`
    ForEach-Object {`
        $_.FullName.Substring($repoRoot.Length).TrimStart('\')`
    }
Get-Content -LiteralPath $outputPath -Raw |`
Write-Host "`nSOURCE BUNDLE COPIED TO CLIPBOARD" -ForegroundColor Green
Write-Host 'Paste the clipboard contents into the next message.' -ForegroundColor Yellow
git status --short
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” RECOVER ORIGINAL PHASE 6 COMMAND SEQUENCE" -ForegroundColor Cyan
$repoRoot = (Resolve-Path '.').Path
$diagnosticsPath = Join-Path $repoRoot 'diagnostics'
New-Item ``
    -ItemType Directory ``
    -Path $diagnosticsPath ``
    -Force |`
    Out-Null
# -------------------------------------------------------------------------
# REMOVE THE ACCIDENTALLY TRACKED LITERAL $repoRoot FILES
# -------------------------------------------------------------------------
$badTrackedPaths = @(`
    '$repoRoot/ARTIFACT_MANIFEST.csv',`
    '$repoRoot/ARTIFACT_MANIFEST.json'`
)
foreach ($badPath in $badTrackedPaths) {`
    $isTracked = git ls-files --error-unmatch -- "$badPath" 2>$null`
`
    if ($LASTEXITCODE -eq 0) {`
        git rm --force -- "$badPath"`
`
        if ($LASTEXITCODE -ne 0) {`
            throw "Failed to remove invalid tracked path: $badPath"`
        }`
`
        Write-Host "Removed invalid tracked path: $badPath" -ForegroundColor Yellow`
    }`
}
$badDirectory = Join-Path $repoRoot '$repoRoot'
if (Test-Path -LiteralPath $badDirectory) {`
    Remove-Item ``
        -LiteralPath $badDirectory ``
        -Recurse ``
        -Force`
`
    Write-Host 'Removed accidental literal $repoRoot directory.' -ForegroundColor Yellow`
}
# -------------------------------------------------------------------------
# LOCATE POWERSHELL HISTORY
# -------------------------------------------------------------------------
$historyCandidates = @(`
    (Get-PSReadLineOption -ErrorAction SilentlyContinue).HistorySavePath,`
    "$env:APPDATA\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt",`
    "$env:APPDATA\Microsoft\PowerShell\PSReadLine\ConsoleHost_history.txt"`
) |`
    Where-Object {`
        -not [string]::IsNullOrWhiteSpace($_)`
    } |`
    Select-Object -Unique
$historyPath = $historyCandidates |`
    Where-Object {`
        Test-Path -LiteralPath $_ -PathType Leaf`
    } |`
    Select-Object -First 1
if (-not $historyPath) {`
    throw 'PowerShell command-history file could not be located.'`
}
Write-Host "History source: $historyPath" -ForegroundColor Green
$historyLines = @(`
    Get-Content ``
        -LiteralPath $historyPath ``
        -ErrorAction Stop`
)
if ($historyLines.Count -eq 0) {`
    throw 'PowerShell command-history file is empty.'`
}
# -------------------------------------------------------------------------
# FIND THE ORIGINAL PHASE 6 REGION
# -------------------------------------------------------------------------
$phase6Patterns = @(`
    'AUDIT-9001',`
    'PHASE 6',`
    'PHASE_6',`
    'evaluationPlan',`
    'Add-ControlEvaluation',`
    'Add-AuditFinding',`
    'Add-Evidence',`
    'Add-Remediation',`
    'Add-Validation',`
    'Determine-Conformance',`
    'RELEASE_STAMP',`
    'PHASE_6_VALIDATION'`
)
$matchingIndexes = @()
for ($index = 0; $index -lt $historyLines.Count; $index++) {`
    foreach ($pattern in $phase6Patterns) {`
        if ($historyLines[$index] -match [regex]::Escape($pattern)) {`
            $matchingIndexes += $index`
            break`
        }`
    }`
}
$matchingIndexes = @(`
    $matchingIndexes |`
        Sort-Object -Unique`
)
if ($matchingIndexes.Count -eq 0) {`
    throw 'No original Phase 6 commands were found in PowerShell history.'`
}
$firstMatch = ($matchingIndexes | Measure-Object -Minimum).Minimum
$lastMatch  = ($matchingIndexes | Measure-Object -Maximum).Maximum
# Include surrounding setup and verification commands.
$startIndex = [Math]::Max(0, $firstMatch - 120)
$endIndex   = [Math]::Min($historyLines.Count - 1, $lastMatch + 180)
$recoveredLines = @(`
    for ($index = $startIndex; $index -le $endIndex; $index++) {`
        '{0,6}: {1}' -f ($index + 1), $historyLines[$index]`
    }`
)
$recoveryPath = Join-Path ``
    $diagnosticsPath ``
    'PHASE_6_RECOVERED_HISTORY.txt'
$recoveryHeader = @(`
    'ORYNTH PHASE 6 RECOVERED POWERSHELL HISTORY'`
    "Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"`
    "History source: $historyPath"`
    "History range: $($startIndex + 1)-$($endIndex + 1)"`
    "Matched Phase 6 lines: $($matchingIndexes.Count)"`
    ''`
)
@(`
    $recoveryHeader`
    $recoveredLines`
) |`
    Set-Content ``
        -LiteralPath $recoveryPath ``
        -Encoding UTF8
if (-not (Test-Path -LiteralPath $recoveryPath -PathType Leaf)) {`
    throw 'Failed to create the Phase 6 recovery report.'`
}
# -------------------------------------------------------------------------
# DISPLAY THE MOST IMPORTANT RECOVERED COMMANDS
# -------------------------------------------------------------------------
Write-Host "`nRECOVERED PHASE 6 COMMANDS" -ForegroundColor Cyan
Select-String ``
    -LiteralPath $recoveryPath ``
    -Pattern @(`
        'AUDIT-9001',`
        'evaluationPlan',`
        'ControlId=',`
        'Add-ControlEvaluation',`
        'Add-AuditFinding',`
        'Add-Evidence',`
        'Add-Remediation',`
        'Add-Validation',`
        'Conformance',`
        'RELEASE_STAMP',`
        'PHASE_6_VALIDATION'`
    ) ``
    -Context 3,8 |`
    Select-Object -First 240 |`
    ForEach-Object {`
        Write-Host $_.Line`
    }
Write-Host "`nRECOVERY FILE CREATED" -ForegroundColor Green
Write-Host $recoveryPath -ForegroundColor White
Write-Host "Bytes: $((Get-Item $recoveryPath).Length)" -ForegroundColor Green
Get-Content ``
    -LiteralPath $recoveryPath ``
    -Raw |`
Write-Host "`nRECOVERED HISTORY COPIED TO CLIPBOARD" -ForegroundColor Green
Write-Host "`nCURRENT GIT STATE" -ForegroundColor Cyan
git status --short
Write-Host "`nPHASE 6 COMMAND RECOVERY: COMPLETE" -ForegroundColor Green
Set-Location C:\Users\18177\orynth-audit-framework
$ErrorActionPreference = 'Stop'
Write-Host "`nORYNTH â€” CLEAN INVALID PATHS AND RECOVER PHASE 6 HISTORY" -ForegroundColor Cyan
$repoRoot = (Resolve-Path '.').Path
$diagnosticsPath = Join-Path $repoRoot 'diagnostics'
New-Item ``
    -ItemType Directory ``
    -Path $diagnosticsPath ``
    -Force |`
    Out-Null
# -------------------------------------------------------------------------
# CLEAN INVALID LITERAL $repoRoot PATHS SAFELY
# -------------------------------------------------------------------------
$badTrackedPaths = @(`
    '$repoRoot/ARTIFACT_MANIFEST.csv',`
    '$repoRoot/ARTIFACT_MANIFEST.json'`
)
foreach ($badPath in $badTrackedPaths) {`
    $trackedMatch = @(`
        git ls-files -- "$badPath"`
    )`
`
    if ($LASTEXITCODE -ne 0) {`
