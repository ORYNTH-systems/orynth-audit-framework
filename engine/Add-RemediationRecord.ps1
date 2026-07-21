param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId,

    [Parameter(Mandatory=$true)]
    [ValidatePattern('^FIND-[0-9]{4,}$')]
    [string]$FindingId,

    [Parameter(Mandatory=$true)]
    [string]$PlannedAction,

    [Parameter(Mandatory=$true)]
    [string]$ImplementationOwner,

    [Parameter(Mandatory=$true)]
    [string]$ApprovalAuthority,

    [Parameter(Mandatory=$true)]
    [datetime]$TargetDate,

    [string]$ValidationRequirement = 'Reperform the associated control evaluation.',
    [string]$ResidualRisk = ''
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"
$findingPath = "$workspaceRoot\findings\FINDING_REGISTER.csv"
$remediationPath = "$workspaceRoot\remediation\REMEDIATION_REGISTER.csv"
$worklistPath = "$workspaceRoot\remediation\WORKLIST.csv"

if (-not (Test-Path $workspaceRoot)) {
    throw "Assessment does not exist: $AssessmentId"
}

$findings = @(Import-Csv $findingPath)
$finding = $findings | Where-Object FindingID -eq $FindingId | Select-Object -First 1

if (-not $finding) {
    throw "Finding does not exist: $FindingId"
}

$remediations = @(Import-Csv $remediationPath)
$workItems = @(Import-Csv $worklistPath)
$remediationId = "REM-{0:D4}" -f ($remediations.Count + 1)
$workItemId = "WORK-{0:D4}" -f ($workItems.Count + 1)

$remediation = [pscustomobject]@{
    RemediationID = $remediationId
    AssessmentID = $AssessmentId
    FindingID = $FindingId
    ControlID = $finding.ControlID
    CorrectionClass = $finding.CorrectionClass
    RequiredCorrection = $finding.RequiredCorrection
    PlannedAction = $PlannedAction
    ImplementationOwner = $ImplementationOwner
    ApprovalAuthority = $ApprovalAuthority
    TargetDate = $TargetDate.ToString('yyyy-MM-dd')
    ImplementationDate = ''
    EvidenceIDs = ''
    ResidualRisk = $ResidualRisk
    ValidationRequirement = $ValidationRequirement
    ValidationStatus = 'PLANNED'
    ClosureStatus = 'OPEN'
}

$workItem = [pscustomobject]@{
    WorkItemID = $workItemId
    AssessmentID = $AssessmentId
    GapID = $finding.GapID
    FindingID = $FindingId
    ControlID = $finding.ControlID
    CorrectionPriority = switch ($finding.Severity) {
        'CRITICAL' { 1 }
        'HIGH' { 2 }
        'MODERATE' { 3 }
        'LOW' { 4 }
        default { 5 }
    }
    RequiredCorrection = $finding.RequiredCorrection
    CorrectionMethod = $finding.CorrectionMethod
    CorrectionAuthority = $finding.CorrectionAuthority
    CorrectionStatus = 'NOT_STARTED'
    VerificationStatus = 'OPEN'
    EvidenceProduced = ''
}

$remediation | Export-Csv $remediationPath -Append -NoTypeInformation -Encoding UTF8
$workItem | Export-Csv $worklistPath -Append -NoTypeInformation -Encoding UTF8

Write-Host "`nREMEDIATION CREATED" -ForegroundColor Green
Write-Host "Remediation ID: $remediationId" -ForegroundColor Green
Write-Host "Work Item ID: $workItemId" -ForegroundColor Green
