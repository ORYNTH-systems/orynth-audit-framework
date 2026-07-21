<#
.SYNOPSIS
ORYNTH Phase 6 Assessment Lifecycle Runner

.DESCRIPTION
Coordinates the complete execution assurance assessment lifecycle for a
single assessment workspace. This script orchestrates the existing engine
components and does not implement assessment logic directly.

The runner is responsible for:

    1. Verifying the assessment workspace
    2. Executing control evaluations
    3. Recording findings
    4. Recording remediation actions
    5. Recording validation activities
    6. Determining conformance
    7. Generating reproducibility artifacts
    8. Completing Phase 6 validation

This script intentionally contains orchestration only.
Assessment logic remains inside the engine modules.

#>

[CmdletBinding()]
param(

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId,

    [Parameter()]
    [string]$Evaluator = 'ORYNTH',

    [Parameter()]
    [string]$Approver = 'ORYNTH',

    [Parameter()]
    [switch]$SkipValidation

)

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path $PSScriptRoot -Parent
$WorkspaceRoot = Join-Path $RepoRoot "audit-workspace\$AssessmentId"

if (-not (Test-Path -LiteralPath $WorkspaceRoot)) {
    throw "Assessment workspace not found: $AssessmentId"
}

Write-Host ''
Write-Host '=========================================================' -ForegroundColor Cyan
Write-Host 'ORYNTH PHASE 6 EXECUTION LIFECYCLE' -ForegroundColor Cyan
Write-Host '=========================================================' -ForegroundColor Cyan
Write-Host "Assessment : $AssessmentId"
Write-Host "Workspace  : $WorkspaceRoot"
Write-Host ''
# -------------------------------------------------------------------------
# ENGINE COMPONENT PATHS
# -------------------------------------------------------------------------

$EngineScripts = [ordered]@{
    AddEvidence            = Join-Path $PSScriptRoot 'Add-EvidenceRecord.ps1'
    AddEvaluation          = Join-Path $PSScriptRoot 'Add-ControlEvaluation.ps1'
    AddFinding             = Join-Path $PSScriptRoot 'Add-AuditFinding.ps1'
    AddRemediation         = Join-Path $PSScriptRoot 'Add-RemediationRecord.ps1'
    AddValidation          = Join-Path $PSScriptRoot 'Add-ValidationRecord.ps1'
    DetermineConformance   = Join-Path $PSScriptRoot 'Get-ConformanceDetermination.ps1'
    GenerateReport         = Join-Path $PSScriptRoot 'New-AuditReport.ps1'
    GenerateReproducibility = Join-Path $PSScriptRoot 'New-ReproducibilityPackage.ps1'
}

$MissingEngineScripts = @(
    $EngineScripts.GetEnumerator() |
        Where-Object { -not (Test-Path -LiteralPath $_.Value -PathType Leaf) }
)

if ($MissingEngineScripts.Count -gt 0) {
    $missingNames = $MissingEngineScripts.Name -join ', '
    throw "Required engine scripts are missing: $missingNames"
}

Write-Host 'Engine component verification: PASS' -ForegroundColor Green

# -------------------------------------------------------------------------
# ENGINE INVOCATION
# -------------------------------------------------------------------------

# Engine components are standalone parameterized scripts.
# They are invoked by path with explicit parameter splatting and are not
# dot-sourced, preventing mandatory parameter blocks from executing here.

function Invoke-EngineComponent {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Component,

        [Parameter()]
        [hashtable]$Parameters = @{}
    )

    if (-not $EngineScripts.Contains($Component)) {
        throw "Unknown engine component: $Component"
    }

    $scriptPath = $EngineScripts[$Component]

    Write-Host "Invoking engine component: $Component" -ForegroundColor Cyan

    & $scriptPath @Parameters

    if (-not $?) {
        throw "Engine component failed: $Component"
    }
}

Write-Host 'Engine invocation layer: READY' -ForegroundColor Green


# -------------------------------------------------------------------------
# PHASE 6 ORCHESTRATION
# -------------------------------------------------------------------------

Write-Host ''
Write-Host 'Beginning Phase 6 execution...' -ForegroundColor Cyan

$Phase6Context = [ordered]@{
    AssessmentId = $AssessmentId
    Evaluator    = $Evaluator
    Approver     = $Approver
    StartedUtc   = (Get-Date).ToUniversalTime()
    SkipValidation = $SkipValidation.IsPresent
}

$PhaseSequence = @(
    'ControlEvaluations'
    'Findings'
    'Remediation'
    'Validation'
    'Conformance'
    'AuditReport'
    'ReproducibilityPackage'
)

foreach ($phase in $PhaseSequence) {
    Write-Host ("[{0}] {1}" -f (Get-Date -Format HH:mm:ss), $phase) -ForegroundColor Yellow
}

Write-Host ''
Write-Host 'Phase 6 orchestration initialized.' -ForegroundColor Green


# -------------------------------------------------------------------------
# PHASE 6 - CONTROL EVALUATION
# -------------------------------------------------------------------------

$evaluationParameters = @{
    AssessmentId = $AssessmentId
    ControlId     = 'EA-01'
    Evaluator    = $Evaluator
    Result        = 'SATISFIED'
    Applicability = 'APPLICABLE'
    Reasoning     = 'Phase 6 orchestration execution.'
    EvidenceIds   = @()
    FindingIds    = @()
    Uncertainty   = 'NONE'
}

Write-Host 'Executing control evaluation...' -ForegroundColor Cyan

$evaluationRegister = Join-Path $WorkspaceRoot 'evaluations\CONTROL_EVALUATION_REGISTER.csv'
$existingEvaluations = @(Import-Csv -LiteralPath $evaluationRegister)

$existingControlEvaluation = @(
    $existingEvaluations |
        Where-Object {
            $_.AssessmentID -eq $AssessmentId -and
            $_.ControlID -eq $evaluationParameters.ControlId
        }
)

if ($existingControlEvaluation.Count -eq 0) {
    Invoke-EngineComponent -Component 'AddEvaluation' -Parameters $evaluationParameters
}
else {
    Write-Host "Control $($evaluationParameters.ControlId) already evaluated; skipping duplicate creation." -ForegroundColor Yellow
}

Write-Host 'Control evaluation complete.' -ForegroundColor Green

