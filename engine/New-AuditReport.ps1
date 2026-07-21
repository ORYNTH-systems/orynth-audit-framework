param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"

if (-not (Test-Path $workspaceRoot)) {
    throw "Assessment does not exist: $AssessmentId"
}

$configuration = Get-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Raw | ConvertFrom-Json
$evaluations = @(Import-Csv "$workspaceRoot\evaluations\CONTROL_EVALUATION_REGISTER.csv")
$findings = @(Import-Csv "$workspaceRoot\findings\FINDING_REGISTER.csv")
$evidence = @(Import-Csv "$workspaceRoot\evidence\EVIDENCE_REGISTER.csv")
$remediations = @(Import-Csv "$workspaceRoot\remediation\REMEDIATION_REGISTER.csv")
$validations = @(Import-Csv "$workspaceRoot\validation\VALIDATION_REGISTER.csv")
$conformance = @(Import-Csv "$workspaceRoot\reports\CONFORMANCE_REGISTER.csv" | Select-Object -Last 1)

$classification = if ($conformance) {
    $conformance.Classification
}
else {
    'NOT_DETERMINED'
}

$lines = [System.Collections.Generic.List[string]]::new()

$lines.Add('# ORYNTH Audit Report')
$lines.Add('')
$lines.Add('## Assessment Identity')
$lines.Add('')
$lines.Add('```text')
$lines.Add("Assessment ID: $AssessmentId")
$lines.Add("Organization: $($configuration.organization)")
$lines.Add("System: $($configuration.system)")
$lines.Add("System Version: $($configuration.system_version)")
$lines.Add("Framework Version: $($configuration.framework_version)")
$lines.Add("Control Catalog Version: $($configuration.control_catalog_version)")
$lines.Add("Classification: $classification")
$lines.Add("Report Generated UTC: $((Get-Date).ToUniversalTime().ToString('o'))")
$lines.Add('```')
$lines.Add('')
$lines.Add('## Scope')
$lines.Add('')
$lines.Add($configuration.scope)
$lines.Add('')
$lines.Add('## Assessment Totals')
$lines.Add('')
$lines.Add('| Record Type | Count |')
$lines.Add('|---|---:|')
$lines.Add("| Evidence | $($evidence.Count) |")
$lines.Add("| Control Evaluations | $($evaluations.Count) |")
$lines.Add("| Findings | $($findings.Count) |")
$lines.Add("| Remediations | $($remediations.Count) |")
$lines.Add("| Validations | $($validations.Count) |")
$lines.Add('')
$lines.Add('## Control Evaluation Summary')
$lines.Add('')
$lines.Add('| Control | Result | Evaluator | Date |')
$lines.Add('|---|---|---|---|')

foreach ($evaluation in $evaluations) {
    $lines.Add("| $($evaluation.ControlID) | $($evaluation.EvaluationResult) | $($evaluation.Evaluator) | $($evaluation.EvaluationDate) |")
}

$lines.Add('')
$lines.Add('## Findings')
$lines.Add('')
$lines.Add('| Finding | Control | Severity | Blocking | Status | Disposition |')
$lines.Add('|---|---|---|---|---|---|')

foreach ($finding in $findings) {
    $lines.Add("| $($finding.FindingID) | $($finding.ControlID) | $($finding.Severity) | $($finding.BlockingStatus) | $($finding.VerificationStatus) | $($finding.Disposition) |")
}

$lines.Add('')
$lines.Add('## Conformance Determination')
$lines.Add('')

if ($conformance) {
    $lines.Add("**Classification:** $($conformance.Classification)")
    $lines.Add('')
    $lines.Add($conformance.Rationale)
}
else {
    $lines.Add('Conformance has not yet been determined.')
}

$lines.Add('')
$lines.Add('## Classification Boundary')
$lines.Add('')
$lines.Add('This report applies only to the declared system version, audit scope, control catalog version, assessment period, and preserved evidence set.')

$reportPath = "$workspaceRoot\reports\AUDIT_REPORT.md"
$lines | Set-Content $reportPath -Encoding UTF8

Write-Host "`nAUDIT REPORT GENERATED" -ForegroundColor Green
Write-Host "Report: $reportPath" -ForegroundColor Green
Write-Host "Classification: $classification" -ForegroundColor Green
