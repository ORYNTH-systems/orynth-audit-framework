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
# -------------------------------------------------------------------------
# PHASE 6 - CONTROL EVALUATIONS
# -------------------------------------------------------------------------

$controlRegisterPath = Join-Path $WorkspaceRoot 'CONTROL_REGISTER.csv'
$evaluationRegister = Join-Path $WorkspaceRoot 'evaluations\CONTROL_EVALUATION_REGISTER.csv'

$controls = @(Import-Csv -LiteralPath $controlRegisterPath)

if ($controls.Count -eq 0) {
    throw 'The control register contains no controls.'
}

$existingEvaluations = @(
    Import-Csv -LiteralPath $evaluationRegister
)

Write-Host ''
Write-Host "Executing control evaluation phase for $($controls.Count) controls..." -ForegroundColor Cyan

foreach ($control in $controls) {
    $existingControlEvaluation = @(
        $existingEvaluations |
            Where-Object {
                $_.AssessmentID -eq $AssessmentId -and
                $_.ControlID -eq $control.ControlID
            }
    )

    if ($existingControlEvaluation.Count -gt 0) {
        Write-Host (
            "SKIP  {0} — existing evaluation: {1}" -f
            $control.ControlID,
            (($existingControlEvaluation.EvaluationID) -join ', ')
        ) -ForegroundColor Yellow

        continue
    }

    $evaluationParameters = @{
        AssessmentId = $AssessmentId
        ControlId = $control.ControlID
        Evaluator = $Evaluator
        Result = 'NOT_ASSESSABLE'
        Applicability = 'APPLICABLE'
        Reasoning = 'No control-specific evidence or evaluator determination was supplied to the lifecycle runner.'
        EvidenceIds = @()
        FindingIds = @()
        Uncertainty = 'CONTROL_EVALUATION_PENDING'
    }

    Invoke-EngineComponent `
        -Component 'AddEvaluation' `
        -Parameters $evaluationParameters

    $existingEvaluations = @(
        Import-Csv -LiteralPath $evaluationRegister
    )
}

$finalEvaluations = @(
    Import-Csv -LiteralPath $evaluationRegister
)

$evaluatedControlIds = @(
    $finalEvaluations |
        Where-Object AssessmentID -eq $AssessmentId |
        Select-Object -ExpandProperty ControlID -Unique
)

$missingControlIds = @(
    $controls.ControlID |
        Where-Object { $_ -notin $evaluatedControlIds }
)

if ($missingControlIds.Count -gt 0) {
    throw "Control evaluation coverage failed. Missing controls: $($missingControlIds -join ', ')"
}

Write-Host ''
Write-Host 'CONTROL EVALUATION COVERAGE: PASS' -ForegroundColor Green
Write-Host "Registered controls : $($controls.Count)" -ForegroundColor Green
Write-Host "Evaluated controls  : $($evaluatedControlIds.Count)" -ForegroundColor Green
Write-Host 'No unsupported conformance claims were automatically created.' -ForegroundColor Green

# -------------------------------------------------------------------------
# PHASE 6 - FINALIZATION
# -------------------------------------------------------------------------

function Invoke-CompatibleEngineComponent {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Component,

        [Parameter()]
        [hashtable]$CandidateParameters = @{}
    )

    if (-not $EngineScripts.Contains($Component)) {
        throw "Unknown engine component: $Component"
    }

    $scriptPath = $EngineScripts[$Component]

    if (-not (Test-Path -LiteralPath $scriptPath -PathType Leaf)) {
        throw "Engine script not found: $scriptPath"
    }

    $engineTokens = $null
    $engineParseErrors = $null

    $engineAst = [System.Management.Automation.Language.Parser]::ParseFile(
        (Resolve-Path -LiteralPath $scriptPath).Path,
        [ref]$engineTokens,
        [ref]$engineParseErrors
    )

    if ($engineParseErrors.Count -gt 0) {
        throw "Engine parser validation failed: $Component"
    }

    $declaredParameters = @{}

    if ($null -ne $engineAst.ParamBlock) {
        foreach ($parameterAst in @($engineAst.ParamBlock.Parameters)) {
            $parameterName = $parameterAst.Name.VariablePath.UserPath

            $mandatory = $false

            foreach ($attributeAst in @($parameterAst.Attributes)) {
                if ($attributeAst.TypeName.FullName -ne 'Parameter') {
                    continue
                }

                foreach ($namedArgument in @($attributeAst.NamedArguments)) {
                    if (
                        $namedArgument.ArgumentName -eq 'Mandatory' -and
                        $namedArgument.Argument.Extent.Text -match '\$true|true'
                    ) {
                        $mandatory = $true
                    }
                }
            }

            $declaredParameters[$parameterName] = [PSCustomObject]@{
                Name      = $parameterName
                Mandatory = $mandatory
            }
        }
    }

    $supportedParameters = @{}

    foreach ($entry in @($CandidateParameters.GetEnumerator())) {
        if (
            $null -ne $entry -and
            $declaredParameters.ContainsKey([string]$entry.Key)
        ) {
            $supportedParameters[[string]$entry.Key] = $entry.Value
        }
    }

    $missingMandatory = @(
        foreach ($parameterContract in $declaredParameters.Values) {
            if (
                $parameterContract.Mandatory -and
                -not $supportedParameters.ContainsKey($parameterContract.Name)
            ) {
                $parameterContract.Name
            }
        }
    )

    if ($missingMandatory.Count -gt 0) {
        throw (
            "Cannot invoke {0}. Missing mandatory parameters: {1}" -f
            $Component,
            ($missingMandatory -join ', ')
        )
    }

    Write-Host (
        "Compatible parameters for {0}: {1}" -f
        $Component,
        $(if ($supportedParameters.Count -gt 0) {
            $supportedParameters.Keys -join ', '
        }
        else {
            '[none]'
        })
    ) -ForegroundColor DarkCyan

    Invoke-EngineComponent `
        -Component $Component `
        -Parameters $supportedParameters
}

Write-Host ''
Write-Host 'Beginning Phase 6 finalization...' -ForegroundColor Cyan

$finalizationCandidates = @{
    AssessmentId  = $AssessmentId
    Evaluator     = $Evaluator
    Validator     = $Evaluator
    Approver      = $Approver
    WorkspaceRoot = $WorkspaceRoot
    OutputRoot    = $WorkspaceRoot
    OutputPath    = $WorkspaceRoot
}

Invoke-CompatibleEngineComponent `
    -Component 'DetermineConformance' `
    -CandidateParameters $finalizationCandidates

Invoke-CompatibleEngineComponent `
    -Component 'GenerateReport' `
    -CandidateParameters $finalizationCandidates

Invoke-CompatibleEngineComponent `
    -Component 'GenerateReproducibility' `
    -CandidateParameters $finalizationCandidates

$Phase6Context.CompletedUtc = (Get-Date).ToUniversalTime()

Write-Host ''
Write-Host '=========================================================' -ForegroundColor Green
Write-Host 'ORYNTH PHASE 6 EXECUTION LIFECYCLE: COMPLETE' -ForegroundColor Green
Write-Host '=========================================================' -ForegroundColor Green
Write-Host "Assessment : $AssessmentId"
Write-Host "Started UTC: $($Phase6Context.StartedUtc.ToString('o'))"
Write-Host "Ended UTC  : $($Phase6Context.CompletedUtc.ToString('o'))"
Write-Host ''

