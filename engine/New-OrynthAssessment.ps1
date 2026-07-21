param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId,

    [Parameter(Mandatory=$true)]
    [string]$Organization,

    [Parameter(Mandatory=$true)]
    [string]$System,

    [Parameter(Mandatory=$true)]
    [string]$SystemVersion,

    [Parameter(Mandatory=$true)]
    [string]$Scope,

    [Parameter(Mandatory=$true)]
    [string]$LeadAssessor,

    [Parameter(Mandatory=$true)]
    [string]$AuditAuthority
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"

if (Test-Path $workspaceRoot) {
    throw "Assessment already exists: $AssessmentId"
}

@(
    $workspaceRoot,
    "$workspaceRoot\scope",
    "$workspaceRoot\evidence",
    "$workspaceRoot\evaluations",
    "$workspaceRoot\findings",
    "$workspaceRoot\remediation",
    "$workspaceRoot\validation",
    "$workspaceRoot\reports",
    "$workspaceRoot\reproducibility"
) | ForEach-Object {
    New-Item -ItemType Directory -Path $_ -Force | Out-Null
}

$configuration = [ordered]@{
    assessment_id = $AssessmentId
    organization = $Organization
    system = $System
    system_version = $SystemVersion
    framework_version = (Get-Content "$repoRoot\VERSION" -Raw).Trim()
    control_catalog_version = '1.0.0'
    scope = $Scope
    lead_assessor = $LeadAssessor
    audit_authority = $AuditAuthority
    assessment_status = 'AUTHORIZED'
    created_utc = (Get-Date).ToUniversalTime().ToString('o')
}

$configuration |
    ConvertTo-Json -Depth 10 |
    Set-Content "$workspaceRoot\ASSESSMENT_CONFIGURATION.json" -Encoding UTF8

Copy-Item "$repoRoot\registers\CONTROL_REGISTER.csv" "$workspaceRoot\CONTROL_REGISTER.csv"
Copy-Item "$repoRoot\templates\AUDIT_SCOPE_TEMPLATE.md" "$workspaceRoot\scope\AUDIT_SCOPE.md"

$registerMap = @{
    "$repoRoot\registers\EVIDENCE_REGISTER.csv" = "$workspaceRoot\evidence\EVIDENCE_REGISTER.csv"
    "$repoRoot\registers\CONTROL_EVALUATION_REGISTER.csv" = "$workspaceRoot\evaluations\CONTROL_EVALUATION_REGISTER.csv"
    "$repoRoot\registers\FINDING_REGISTER.csv" = "$workspaceRoot\findings\FINDING_REGISTER.csv"
    "$repoRoot\registers\GAP_REGISTER.csv" = "$workspaceRoot\findings\GAP_REGISTER.csv"
    "$repoRoot\registers\WORKLIST.csv" = "$workspaceRoot\remediation\WORKLIST.csv"
    "$repoRoot\registers\REMEDIATION_REGISTER.csv" = "$workspaceRoot\remediation\REMEDIATION_REGISTER.csv"
    "$repoRoot\registers\VALIDATION_REGISTER.csv" = "$workspaceRoot\validation\VALIDATION_REGISTER.csv"
    "$repoRoot\registers\CONFORMANCE_REGISTER.csv" = "$workspaceRoot\reports\CONFORMANCE_REGISTER.csv"
}

foreach ($entry in $registerMap.GetEnumerator()) {
    Copy-Item $entry.Key $entry.Value
}

Write-Host "`nASSESSMENT INITIALIZED" -ForegroundColor Green
Write-Host "Assessment ID: $AssessmentId" -ForegroundColor Green
Write-Host "Workspace: $workspaceRoot" -ForegroundColor Green
