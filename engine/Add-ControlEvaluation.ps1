param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId,

    [Parameter(Mandatory=$true)]
    [ValidatePattern('^[A-Z]{2}-[0-9]{2}$')]
    [string]$ControlId,

    [Parameter(Mandatory=$true)]
    [ValidateSet('APPLICABLE','NOT_APPLICABLE','APPLICABILITY_UNCERTAIN')]
    [string]$Applicability,

    [Parameter(Mandatory=$true)]
    [ValidateSet('SATISFIED','PARTIALLY_SATISFIED','NOT_SATISFIED','NOT_ASSESSABLE')]
    [string]$Result,

    [Parameter(Mandatory=$true)]
    [string]$Evaluator,

    [Parameter(Mandatory=$true)]
    [string]$Reasoning,

    [string[]]$EvidenceIds = @(),
    [string[]]$FindingIds = @(),
    [string]$Uncertainty = ''
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"
$registerPath = "$workspaceRoot\evaluations\CONTROL_EVALUATION_REGISTER.csv"

if (-not (Test-Path $workspaceRoot)) {
    throw "Assessment does not exist: $AssessmentId"
}

$controlRegister = Import-Csv "$workspaceRoot\CONTROL_REGISTER.csv"

if ($controlRegister.ControlID -notcontains $ControlId) {
    throw "Unknown control ID: $ControlId"
}

$existing = @(Import-Csv -LiteralPath $registerPath)

$existingNumbers = @(
    $existing |
        ForEach-Object {
            if ($_.EvaluationID -match '^EVAL-(\d+)$') {
                [int]$Matches[1]
            }
        }
)

$nextNumber = if ($existingNumbers.Count -gt 0) {
    [int](($existingNumbers | Measure-Object -Maximum).Maximum) + 1
}
else {
    1
}

$evaluationId = 'EVAL-{0:D4}' -f $nextNumber
$configuration = Get-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Raw | ConvertFrom-Json

$record = [pscustomobject]@{
    EvaluationID = $evaluationId
    AssessmentID = $AssessmentId
    ControlID = $ControlId
    Applicability = $Applicability
    EvaluationResult = $Result
    EvidenceIDs = $EvidenceIds -join ' | '
    FindingIDs = $FindingIds -join ' | '
    Evaluator = $Evaluator
    EvaluationDate = (Get-Date).ToString('yyyy-MM-dd')
    SystemVersion = $configuration.system_version
    ControlCatalogVersion = $configuration.control_catalog_version
    Uncertainty = $Uncertainty
    Reasoning = $Reasoning
}

$record | Export-Csv $registerPath -Append -NoTypeInformation -Encoding UTF8

Write-Host "Added $evaluationId for ${ControlId}: $Result" -ForegroundColor Green


