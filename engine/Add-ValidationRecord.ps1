param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId,

    [Parameter(Mandatory=$true)]
    [ValidatePattern('^FIND-[0-9]{4,}$')]
    [string]$FindingId,

    [Parameter(Mandatory=$true)]
    [string]$Validator,

    [Parameter(Mandatory=$true)]
    [string]$Method,

    [Parameter(Mandatory=$true)]
    [ValidateSet('VALIDATED','PARTIALLY_VALIDATED','FAILED_VALIDATION','NOT_VALIDATABLE')]
    [string]$Result,

    [Parameter(Mandatory=$true)]
    [ValidateSet('CLOSE','REOPEN','KEEP_OPEN','REMEDIATE_FURTHER','NOT_ASSESSABLE')]
    [string]$ClosureRecommendation,

    [string[]]$EvidenceIds = @(),
    [string[]]$TestCases = @(),
    [string]$ResidualRisk = '',
    [string]$RequiredFollowUp = ''
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"
$findingPath = "$workspaceRoot\findings\FINDING_REGISTER.csv"
$validationPath = "$workspaceRoot\validation\VALIDATION_REGISTER.csv"
$remediationPath = "$workspaceRoot\remediation\REMEDIATION_REGISTER.csv"

if (-not (Test-Path $workspaceRoot)) {
    throw "Assessment does not exist: $AssessmentId"
}

$findings = @(Import-Csv $findingPath)
$finding = $findings | Where-Object FindingID -eq $FindingId | Select-Object -First 1

if (-not $finding) {
    throw "Finding does not exist: $FindingId"
}

$configuration = Get-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Raw | ConvertFrom-Json
$validations = @(Import-Csv $validationPath)
$validationId = "VAL-{0:D4}" -f ($validations.Count + 1)

$validation = [pscustomobject]@{
    ValidationID = $validationId
    AssessmentID = $AssessmentId
    FindingID = $FindingId
    ControlID = $finding.ControlID
    Validator = $Validator
    ValidationDate = (Get-Date).ToString('yyyy-MM-dd')
    SystemVersion = $configuration.system_version
    EvidenceReviewed = $EvidenceIds -join ' | '
    Method = $Method
    TestCases = $TestCases -join ' | '
    Result = $Result
    ResidualRisk = $ResidualRisk
    RequiredFollowUp = $RequiredFollowUp
    ClosureRecommendation = $ClosureRecommendation
}

$validation | Export-Csv $validationPath -Append -NoTypeInformation -Encoding UTF8

if ($Result -eq 'VALIDATED' -and $ClosureRecommendation -eq 'CLOSE') {
    foreach ($row in $findings) {
        if ($row.FindingID -eq $FindingId) {
            $row.VerificationStatus = 'CLOSED'
            $row.Disposition = 'CLOSED_VERIFIED'
            $row.ClosedDate = (Get-Date).ToString('yyyy-MM-dd')
        }
    }

    $findings | Export-Csv $findingPath -NoTypeInformation -Encoding UTF8

    $remediations = @(Import-Csv $remediationPath)

    foreach ($row in $remediations) {
        if ($row.FindingID -eq $FindingId) {
            $row.ValidationStatus = 'VALIDATED'
            $row.ClosureStatus = 'CLOSED'
        }
    }

    $remediations | Export-Csv $remediationPath -NoTypeInformation -Encoding UTF8
}

Write-Host "`nVALIDATION RECORDED" -ForegroundColor Green
Write-Host "Validation ID: $validationId" -ForegroundColor Green
Write-Host "Result: $Result" -ForegroundColor Green
Write-Host "Closure recommendation: $ClosureRecommendation" -ForegroundColor Green
