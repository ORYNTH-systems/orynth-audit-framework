param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId,

    [Parameter(Mandatory=$true)]
    [ValidatePattern('^[A-Z]{2}-[0-9]{2}$')]
    [string]$ControlId,

    [Parameter(Mandatory=$true)]
    [string]$Category,

    [Parameter(Mandatory=$true)]
    [string]$Title,

    [Parameter(Mandatory=$true)]
    [string]$Description,

    [Parameter(Mandatory=$true)]
    [ValidateSet('CRITICAL','HIGH','MODERATE','LOW','OBSERVATION')]
    [string]$Severity,

    [Parameter(Mandatory=$true)]
    [ValidateSet('BLOCKING','NON_BLOCKING','NON_BLOCKING_PENDING_REVIEW','INFORMATIONAL')]
    [string]$BlockingStatus,

    [Parameter(Mandatory=$true)]
    [string]$RequiredCorrection,

    [string]$AffectedArtifact = '',
    [string]$AffectedComponent = '',
    [string]$AffectedExecutionStage = 'CROSS_STAGE',
    [string]$CorrectionClass = 'GOVERNED_CORRECTION',
    [string]$CorrectionMethod = '',
    [string]$CorrectionAuthority = 'Audit Authority',
    [string[]]$EvidenceIds = @()
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"
$findingPath = "$workspaceRoot\findings\FINDING_REGISTER.csv"
$gapPath = "$workspaceRoot\findings\GAP_REGISTER.csv"

if (-not (Test-Path $workspaceRoot)) {
    throw "Assessment does not exist: $AssessmentId"
}

$controlRegister = Import-Csv "$workspaceRoot\CONTROL_REGISTER.csv"

if ($controlRegister.ControlID -notcontains $ControlId) {
    throw "Unknown control ID: $ControlId"
}

$findings = @(Import-Csv $findingPath)
$gaps = @(Import-Csv $gapPath)
$findingId = "FIND-{0:D4}" -f ($findings.Count + 1)
$gapId = "GAP-{0:D4}" -f ($gaps.Count + 1)
$createdDate = (Get-Date).ToString('yyyy-MM-dd')

$finding = [pscustomobject]@{
    FindingID = $findingId
    AssessmentID = $AssessmentId
    ControlID = $ControlId
    GapID = $gapId
    Category = $Category
    Title = $Title
    Description = $Description
    AffectedArtifact = $AffectedArtifact
    AffectedComponent = $AffectedComponent
    AffectedExecutionStage = $AffectedExecutionStage
    Severity = $Severity
    BlockingStatus = $BlockingStatus
    CorrectionClass = $CorrectionClass
    RequiredCorrection = $RequiredCorrection
    CorrectionMethod = $CorrectionMethod
    CorrectionAuthority = $CorrectionAuthority
    EvidenceIDs = $EvidenceIds -join ' | '
    VerificationStatus = 'OPEN'
    Disposition = 'REQUIRES_CORRECTION'
    CreatedDate = $createdDate
    ClosedDate = ''
}

$gap = [pscustomobject]@{
    GapID = $gapId
    AssessmentID = $AssessmentId
    FindingID = $findingId
    ControlID = $ControlId
    GapCategory = $Category
    GapDescription = $Description
    AffectedArtifact = $AffectedArtifact
    Severity = $Severity
    BlockingStatus = $BlockingStatus
    CorrectionRequired = $RequiredCorrection
    Status = 'OPEN'
}

$finding | Export-Csv $findingPath -Append -NoTypeInformation -Encoding UTF8
$gap | Export-Csv $gapPath -Append -NoTypeInformation -Encoding UTF8

Write-Host "`nFINDING CREATED" -ForegroundColor Green
Write-Host "Finding ID: $findingId" -ForegroundColor Green
Write-Host "Gap ID: $gapId" -ForegroundColor Green
Write-Host "Severity: $Severity" -ForegroundColor Green
