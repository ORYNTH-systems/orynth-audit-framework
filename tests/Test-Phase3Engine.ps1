$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$failures = [System.Collections.Generic.List[string]]::new()

$requiredEngineFiles = @(
    'engine\New-OrynthAssessment.ps1',
    'engine\Add-ControlEvaluation.ps1',
    'engine\Get-ConformanceDetermination.ps1',
    'engine\New-ReproducibilityPackage.ps1',
    'catalog\CONTROL_CATALOG.json',
    'catalog\CONTROL_CATALOG.csv',
    'schemas\ASSESSMENT_CONFIGURATION_SCHEMA.json'
)

foreach ($file in $requiredEngineFiles) {
    if (-not (Test-Path "$repoRoot\$file")) {
        $failures.Add("Missing Phase 3 artifact: $file")
    }
}

try {
    $catalog = Get-Content "$repoRoot\catalog\CONTROL_CATALOG.json" -Raw | ConvertFrom-Json
}
catch {
    $failures.Add('Machine-readable control catalog is invalid JSON.')
}

if ($catalog.control_count -ne 15) {
    $failures.Add("Expected 15 controls but found $($catalog.control_count).")
}

$duplicateControls = $catalog.controls | Group-Object control_id | Where-Object Count -gt 1

foreach ($duplicate in $duplicateControls) {
    $failures.Add("Duplicate control ID: $($duplicate.Name)")
}

foreach ($control in $catalog.controls) {
    if (-not $control.requirement) {
        $failures.Add("Control lacks requirement: $($control.control_id)")
    }

    if (-not $control.failure_condition) {
        $failures.Add("Control lacks failure condition: $($control.control_id)")
    }

    if (-not $control.not_assessable_condition) {
        $failures.Add("Control lacks not-assessable condition: $($control.control_id)")
    }

    if ($control.required_evidence.Count -lt 1) {
        $failures.Add("Control lacks required evidence: $($control.control_id)")
    }
}

foreach ($script in Get-ChildItem "$repoRoot\engine" -Filter *.ps1 -File) {
    $tokens = $null
    $errors = $null
    [System.Management.Automation.Language.Parser]::ParseFile(
        $script.FullName,
        [ref]$tokens,
        [ref]$errors
    ) | Out-Null

    foreach ($error in $errors) {
        $failures.Add("PowerShell parse failure in $($script.Name): $($error.Message)")
    }
}

if ($failures.Count -gt 0) {
    Write-Host "`nPHASE 3 ENGINE VALIDATION: FAIL" -ForegroundColor Red
    $failures | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
    exit 1
}

Write-Host "`nPHASE 3 ENGINE VALIDATION: PASS" -ForegroundColor Green
Write-Host "Controls: $($catalog.control_count)" -ForegroundColor Green
Write-Host "Engine scripts: $((Get-ChildItem "$repoRoot\engine" -Filter *.ps1 -File).Count)" -ForegroundColor Green
