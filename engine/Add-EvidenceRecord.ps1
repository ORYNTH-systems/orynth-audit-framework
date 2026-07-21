param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId,

    [Parameter(Mandatory=$true)]
    [string]$EvidenceClass,

    [Parameter(Mandatory=$true)]
    [string]$Title,

    [Parameter(Mandatory=$true)]
    [string]$SourceSystem,

    [Parameter(Mandatory=$true)]
    [string]$SourceArtifact,

    [Parameter(Mandatory=$true)]
    [string]$Custodian,

    [Parameter(Mandatory=$true)]
    [ValidateSet('ADMISSIBLE','ADMISSIBLE_WITH_LIMITATIONS','INADMISSIBLE','NOT_VERIFIED','MISSING','CONFLICTING','STALE','INDETERMINATE')]
    [string]$AdmissibilityStatus,

    [Parameter(Mandatory=$true)]
    [ValidateSet('OPEN','VERIFIED','FAILED_VERIFICATION','NOT_VERIFIABLE','PENDING')]
    [string]$VerificationStatus,

    [string[]]$ControlIds = @(),
    [string[]]$FindingIds = @(),
    [string]$Description = '',
    [string]$IntegrityMethod = 'SHA256',
    [string]$ArtifactPath = '',
    [string]$Notes = ''
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"
$registerPath = "$workspaceRoot\evidence\EVIDENCE_REGISTER.csv"

if (-not (Test-Path $workspaceRoot)) {
    throw "Assessment does not exist: $AssessmentId"
}

$controlRegister = Import-Csv "$workspaceRoot\CONTROL_REGISTER.csv"

foreach ($controlId in $ControlIds) {
    if ($controlRegister.ControlID -notcontains $controlId) {
        throw "Unknown control ID: $controlId"
    }
}

$existing = @(Import-Csv $registerPath)
$evidenceId = "EVID-{0:D4}" -f ($existing.Count + 1)
$configuration = Get-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Raw | ConvertFrom-Json
$createdTimestamp = (Get-Date).ToUniversalTime().ToString('o')
$sha256 = ''
$storedArtifact = $SourceArtifact

if ($ArtifactPath) {
    if (-not (Test-Path $ArtifactPath -PathType Leaf)) {
        throw "Evidence artifact not found: $ArtifactPath"
    }

    $evidenceStore = "$workspaceRoot\evidence\artifacts"
    New-Item -ItemType Directory -Path $evidenceStore -Force | Out-Null

    $destination = Join-Path $evidenceStore (Split-Path $ArtifactPath -Leaf)
    Copy-Item $ArtifactPath $destination -Force
    $sha256 = (Get-FileHash $destination -Algorithm SHA256).Hash
    $storedArtifact = $destination.Substring($workspaceRoot.Length).TrimStart('\')
}

$record = [pscustomobject]@{
    EvidenceID = $evidenceId
    AssessmentID = $AssessmentId
    EvidenceClass = $EvidenceClass
    Title = $Title
    Description = $Description
    SourceSystem = $SourceSystem
    SourceArtifact = $storedArtifact
    SystemVersion = $configuration.system_version
    PolicyVersion = ''
    ControlVersion = $configuration.control_catalog_version
    CreatedTimestamp = $createdTimestamp
    CollectedTimestamp = $createdTimestamp
    RelevantTimeWindow = ''
    Custodian = $Custodian
    IntegrityMethod = $IntegrityMethod
    SHA256 = $sha256
    AccessLocation = $storedArtifact
    RetentionRule = 'Assessment lifecycle plus governed retention period'
    AssociatedControlIDs = $ControlIds -join ' | '
    AssociatedFindingIDs = $FindingIds -join ' | '
    AdmissibilityStatus = $AdmissibilityStatus
    VerificationStatus = $VerificationStatus
    Notes = $Notes
}

$record | Export-Csv $registerPath -Append -NoTypeInformation -Encoding UTF8

Write-Host "`nEVIDENCE RECORDED" -ForegroundColor Green
Write-Host "Evidence ID: $evidenceId" -ForegroundColor Green
Write-Host "Status: $AdmissibilityStatus / $VerificationStatus" -ForegroundColor Green
