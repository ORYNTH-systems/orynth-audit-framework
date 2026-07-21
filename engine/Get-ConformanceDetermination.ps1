param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId,

    [Parameter(Mandatory=$true)]
    [string]$Approver
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"

if (-not (Test-Path $workspaceRoot)) {
    throw "Assessment does not exist: $AssessmentId"
}

$configurationPath = "$workspaceRoot\ASSESSMENT_CONFIGURATION.json"
$evaluationPath = "$workspaceRoot\evaluations\CONTROL_EVALUATION_REGISTER.csv"
$findingPath = "$workspaceRoot\findings\FINDING_REGISTER.csv"
$conformancePath = "$workspaceRoot\reports\CONFORMANCE_REGISTER.csv"

$configuration = Get-Content $configurationPath -Raw | ConvertFrom-Json
$controls = Import-Csv "$workspaceRoot\CONTROL_REGISTER.csv"
$evaluations = Import-Csv $evaluationPath
$findings = Import-Csv $findingPath

$latestEvaluations = $evaluations |
    Group-Object ControlID |
    ForEach-Object { $_.Group | Select-Object -Last 1 }

$evaluatedControlIds = @($latestEvaluations.ControlID)
$mandatoryControlIds = @($controls | Where-Object Mandatory -eq 'TRUE' | Select-Object -ExpandProperty ControlID)
$missingMandatory = @($mandatoryControlIds | Where-Object { $evaluatedControlIds -notcontains $_ })

$satisfied = @($latestEvaluations | Where-Object EvaluationResult -eq 'SATISFIED' | Select-Object -ExpandProperty ControlID)
$partial = @($latestEvaluations | Where-Object EvaluationResult -eq 'PARTIALLY_SATISFIED' | Select-Object -ExpandProperty ControlID)
$failed = @($latestEvaluations | Where-Object EvaluationResult -eq 'NOT_SATISFIED' | Select-Object -ExpandProperty ControlID)
$notAssessable = @($latestEvaluations | Where-Object EvaluationResult -eq 'NOT_ASSESSABLE' | Select-Object -ExpandProperty ControlID)

$criticalControls = @('EA-01','EA-02','EA-03','AU-01','PO-01','DE-01','TE-01','EN-01','UN-01','HJ-01')
$criticalControlFailures = @($failed | Where-Object { $criticalControls -contains $_ })

$criticalFindings = @($findings | Where-Object Severity -eq 'CRITICAL')
$highFindings = @($findings | Where-Object Severity -eq 'HIGH')
$blockingFindings = @($findings | Where-Object {
    $_.BlockingStatus -eq 'BLOCKING' -and
    $_.VerificationStatus -notin @('VERIFIED','CLOSED')
})

if ($missingMandatory.Count -gt 0 -or $notAssessable.Count -gt 0) {
    $classification = 'NOT_ASSESSABLE'
    $rationale = 'One or more mandatory controls are missing or not assessable.'
}
elseif ($criticalControlFailures.Count -gt 0 -or $criticalFindings.Count -gt 0 -or $blockingFindings.Count -gt 0) {
    $classification = 'NON_CONFORMANT'
    $rationale = 'A critical control failure, critical finding, or unresolved blocking finding prevents conformance.'
}
elseif ($failed.Count -gt 0) {
    $classification = 'NON_CONFORMANT'
    $rationale = 'One or more mandatory controls are not satisfied.'
}
elseif ($partial.Count -gt 0) {
    $classification = 'PARTIALLY_CONFORMANT'
    $rationale = 'The core execution assurance boundary exists, but one or more controls are only partially satisfied.'
}
else {
    $classification = 'CONFORMANT'
    $rationale = 'All mandatory controls are satisfied and no unresolved blocking condition remains.'
}

$existingConformance = Import-Csv $conformancePath
$classificationId = "CONF-{0:D4}" -f ($existingConformance.Count + 1)

$record = [pscustomobject]@{
    ClassificationID = $classificationId
    AssessmentID = $AssessmentId
    System = $configuration.system
    SystemVersion = $configuration.system_version
    Scope = $configuration.scope
    ControlCatalogVersion = $configuration.control_catalog_version
    SatisfiedControls = $satisfied -join ' | '
    PartiallySatisfiedControls = $partial -join ' | '
    NotSatisfiedControls = $failed -join ' | '
    NotAssessableControls = (($notAssessable + $missingMandatory) | Select-Object -Unique) -join ' | '
    CriticalFindings = $criticalFindings.Count
    HighFindings = $highFindings.Count
    BlockingFindings = $blockingFindings.Count
    ScopeLimitations = ''
    Classification = $classification
    Rationale = $rationale
    Approver = $Approver
    Date = (Get-Date).ToString('yyyy-MM-dd')
}

$record | Export-Csv $conformancePath -Append -NoTypeInformation -Encoding UTF8

$reportLines = @(
    '# ORYNTH Conformance Determination',
    '',
    '```text',
    "Classification ID: $classificationId",
    "Assessment ID: $AssessmentId",
    "System: $($configuration.system)",
    "System Version: $($configuration.system_version)",
    "Classification: $classification",
    "Date: $((Get-Date).ToString('yyyy-MM-dd'))",
    '```',
    '',
    '## Rationale',
    '',
    $rationale,
    '',
    '## Control Results',
    '',
    "| Satisfied | $($satisfied.Count) |",
    "| Partially Satisfied | $($partial.Count) |",
    "| Not Satisfied | $($failed.Count) |",
    "| Not Assessable or Missing | $((($notAssessable + $missingMandatory) | Select-Object -Unique).Count) |",
    '',
    '## Finding Results',
    '',
    "| Critical | $($criticalFindings.Count) |",
    "| High | $($highFindings.Count) |",
    "| Blocking Open | $($blockingFindings.Count) |",
    '',
    'This classification applies only to the declared system version, scope, evidence set, assessment period, and control catalog version.'
)

$reportLines | Set-Content "$workspaceRoot\reports\CONFORMANCE_DETERMINATION.md" -Encoding UTF8

Write-Host "`nCONFORMANCE DETERMINED" -ForegroundColor Green
Write-Host "Classification: $classification" -ForegroundColor Green
Write-Host "Record: $classificationId" -ForegroundColor Green
