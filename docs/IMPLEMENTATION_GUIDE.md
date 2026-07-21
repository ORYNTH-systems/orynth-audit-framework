# ORYNTH Audit Framework Implementation Guide

## 1. Initialize an Assessment

```powershell
.\engine\New-OrynthAssessment.ps1 `
    -AssessmentId AUDIT-1001 `
    -Organization "Example Organization" `
    -System "Example Execution Platform" `
    -SystemVersion "1.0.0" `
    -Scope "Production execution path" `
    -LeadAssessor "Lead Assessor" `
    -AuditAuthority "Authorized Audit Function"
```

## 2. Register Evidence

```powershell
.\engine\Add-EvidenceRecord.ps1 `
    -AssessmentId AUDIT-1001 `
    -EvidenceClass "EXECUTION_TRACE" `
    -Title "Execution trace sample" `
    -SourceSystem "Example Execution Platform" `
    -SourceArtifact "execution-trace.json" `
    -Custodian "Evidence Custodian" `
    -AdmissibilityStatus ADMISSIBLE `
    -VerificationStatus VERIFIED `
    -ControlIds EA-01,EA-02,EA-03
```

## 3. Evaluate a Control

```powershell
.\engine\Add-ControlEvaluation.ps1 `
    -AssessmentId AUDIT-1001 `
    -ControlId EA-02 `
    -Applicability APPLICABLE `
    -Result SATISFIED `
    -Evaluator "Lead Assessor" `
    -Reasoning "Execution-time reconciliation was evidenced." `
    -EvidenceIds EVID-0001
```

## 4. Create a Finding

```powershell
.\engine\Add-AuditFinding.ps1 `
    -AssessmentId AUDIT-1001 `
    -ControlId EA-02 `
    -Category "ARCHITECTURAL_BOUNDARY_FAILURE" `
    -Title "Execution-time reconciliation absent" `
    -Description "The sampled execution did not reconcile current state." `
    -Severity CRITICAL `
    -BlockingStatus BLOCKING `
    -RequiredCorrection "Implement execution-time reconciliation."
```

## 5. Create Remediation

```powershell
.\engine\Add-RemediationRecord.ps1 `
    -AssessmentId AUDIT-1001 `
    -FindingId FIND-0001 `
    -PlannedAction "Implement mandatory current-state reconciliation." `
    -ImplementationOwner "Platform Engineering" `
    -ApprovalAuthority "Architecture Authority" `
    -TargetDate "2026-09-01"
```

## 6. Record Validation

```powershell
.\engine\Add-ValidationRecord.ps1 `
    -AssessmentId AUDIT-1001 `
    -FindingId FIND-0001 `
    -Validator "Independent Validator" `
    -Method "Reperform control evaluation and failure-path test." `
    -Result VALIDATED `
    -ClosureRecommendation CLOSE
```

## 7. Determine Conformance

```powershell
.\engine\Get-ConformanceDetermination.ps1 `
    -AssessmentId AUDIT-1001 `
    -Approver "Conformance Authority"
```

## 8. Generate Report

```powershell
.\engine\New-AuditReport.ps1 -AssessmentId AUDIT-1001
```

## 9. Freeze Reproducibility Package

```powershell
.\engine\New-ReproducibilityPackage.ps1 -AssessmentId AUDIT-1001
```
