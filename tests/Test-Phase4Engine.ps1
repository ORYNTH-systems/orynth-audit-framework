$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$failures = [System.Collections.Generic.List[string]]::new()

$requiredScripts = @(
    'Add-EvidenceRecord.ps1',
    'Add-AuditFinding.ps1',
    'Add-RemediationRecord.ps1',
    'Add-ValidationRecord.ps1',
    'New-AuditReport.ps1'
)

foreach ($scriptName in $requiredScripts) {
    $path = "$repoRoot\engine\$scriptName"

    if (-not (Test-Path $path)) {
        $failures.Add("Missing engine script: $scriptName")
        continue
    }

    $tokens = $null
    $errors = $null

    [System.Management.Automation.Language.Parser]::ParseFile(
        $path,
        [ref]$tokens,
        [ref]$errors
    ) | Out-Null

    foreach ($error in $errors) {
        $failures.Add("$scriptName parse failure: $($error.Message)")
    }
}

$requiredRegisters = @(
    'EVIDENCE_REGISTER.csv',
    'CONTROL_EVALUATION_REGISTER.csv',
    'FINDING_REGISTER.csv',
    'GAP_REGISTER.csv',
    'WORKLIST.csv',
    'REMEDIATION_REGISTER.csv',
    'VALIDATION_REGISTER.csv',
    'CONFORMANCE_REGISTER.csv'
)

foreach ($registerName in $requiredRegisters) {
    $path = "$repoRoot\registers\$registerName"

    if (-not (Test-Path $path)) {
        $failures.Add("Missing register: $registerName")
    }
    elseif ((Get-Item $path).Length -eq 0) {
        $failures.Add("Empty register: $registerName")
    }
}

if ($failures.Count -gt 0) {
    Write-Host "`nPHASE 4 ENGINE VALIDATION: FAIL" -ForegroundColor Red
    $failures | ForEach-Object {
        Write-Host " - $_" -ForegroundColor Red
    }
    exit 1
}

Write-Host "`nPHASE 4 ENGINE VALIDATION: PASS" -ForegroundColor Green
Write-Host "Operational scripts: $($requiredScripts.Count)" -ForegroundColor Green
Write-Host "Operational registers: $($requiredRegisters.Count)" -ForegroundColor Green
