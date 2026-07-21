param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^AUDIT-[0-9]{4,}$')]
    [string]$AssessmentId
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$workspaceRoot = Join-Path $repoRoot "audit-workspace\$AssessmentId"
$packageRoot = "$workspaceRoot\reproducibility"

if (-not (Test-Path $workspaceRoot)) {
    throw "Assessment does not exist: $AssessmentId"
}

$files = Get-ChildItem $workspaceRoot -Recurse -File |
    Where-Object {
        $_.FullName -notlike "$packageRoot\*" -and
        $_.Name -notin @('ASSESSMENT_MANIFEST.csv','ASSESSMENT_MANIFEST.json')
    } |
    Sort-Object FullName

$manifest = foreach ($file in $files) {
    $hash = Get-FileHash $file.FullName -Algorithm SHA256

    [pscustomobject]@{
        AssessmentID = $AssessmentId
        ArtifactPath = $file.FullName.Substring($workspaceRoot.Length).TrimStart('\')
        SHA256 = $hash.Hash
        SizeBytes = $file.Length
        ModifiedUTC = $file.LastWriteTimeUtc.ToString('o')
    }
}

$manifest | Export-Csv "$packageRoot\ASSESSMENT_MANIFEST.csv" -NoTypeInformation -Encoding UTF8
$manifest | ConvertTo-Json -Depth 10 | Set-Content "$packageRoot\ASSESSMENT_MANIFEST.json" -Encoding UTF8

$summary = @(
    '# ORYNTH Assessment Reproducibility Package',
    '',
    '```text',
    "Assessment ID: $AssessmentId",
    "Generated UTC: $((Get-Date).ToUniversalTime().ToString('o'))",
    "Artifact Count: $($manifest.Count)",
    'Hash Algorithm: SHA256',
    'Package Status: FROZEN',
    '```'
)

$summary | Set-Content "$packageRoot\REPRODUCIBILITY_PACKAGE.md" -Encoding UTF8

Write-Host "`nREPRODUCIBILITY PACKAGE GENERATED" -ForegroundColor Green
Write-Host "Artifacts: $($manifest.Count)" -ForegroundColor Green
