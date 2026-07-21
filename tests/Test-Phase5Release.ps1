$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$failures = [System.Collections.Generic.List[string]]::new()

$requiredFiles = @(
    'README.md',
    'VERSION',
    'CHANGELOG.md',
    'catalog\CONTROL_CATALOG.json',
    'catalog\CONTROL_CATALOG.csv',
    'profiles\ORYNTH_CORE_PROFILE.json',
    'profiles\ORYNTH_CORE_PROFILE.md',
    'governance\CONTROL_CHANGE_GOVERNANCE.md',
    'governance\VERSIONING_POLICY.md',
    'governance\INDEPENDENCE_REQUIREMENTS.md',
    'governance\CONTROL_DEPRECATION_POLICY.md',
    'docs\IMPLEMENTATION_GUIDE.md',
    'docs\ARCHITECTURE.md',
    'release\RELEASE_CHECKLIST.md',
    'release\PUBLICATION_READINESS.md',
    'release\RELEASE_NOTES_v1.0.0-rc1.md',
    'reference-assessment\reports\AUDIT_REPORT.md',
    'reference-assessment\reproducibility\ASSESSMENT_MANIFEST.json'
)

foreach ($relativePath in $requiredFiles) {
    $path = Join-Path $repoRoot $relativePath

    if (-not (Test-Path $path -PathType Leaf)) {
        $failures.Add("Missing required release artifact: $relativePath")
    }
    elseif ((Get-Item $path).Length -eq 0) {
        $failures.Add("Empty release artifact: $relativePath")
    }
}

$catalog = $null
$profile = $null

try {
    $catalog = Get-Content "$repoRoot\catalog\CONTROL_CATALOG.json" -Raw | ConvertFrom-Json
}
catch {
    $failures.Add('Control catalog is invalid JSON.')
}

try {
    $profile = Get-Content "$repoRoot\profiles\ORYNTH_CORE_PROFILE.json" -Raw | ConvertFrom-Json
}
catch {
    $failures.Add('Core profile is invalid JSON.')
}

if ($catalog -and $catalog.control_count -ne 15) {
    $failures.Add("Expected 15 catalog controls; found $($catalog.control_count).")
}

if ($catalog -and $profile) {
    $catalogIds = @($catalog.controls.control_id)
    $profileIds = @($profile.mandatory_controls)

    foreach ($controlId in $profileIds) {
        if ($catalogIds -notcontains $controlId) {
            $failures.Add("Profile references unknown control: $controlId")
        }
    }

    foreach ($controlId in $catalogIds) {
        if ($profileIds -notcontains $controlId) {
            $failures.Add("Catalog control missing from core profile: $controlId")
        }
    }
}

$traceability = Import-Csv "$repoRoot\registers\TRACEABILITY_REGISTER.csv"

if ($catalog) {
    foreach ($control in $catalog.controls) {
        if ($traceability.ControlID -notcontains $control.control_id) {
            $failures.Add("Missing traceability record: $($control.control_id)")
        }
    }
}

Get-ChildItem $repoRoot -Recurse -Filter *.json -File |
    Where-Object { $_.FullName -notmatch '\\.git\\' } |
    ForEach-Object {
        try {
            Get-Content $_.FullName -Raw | ConvertFrom-Json | Out-Null
        }
        catch {
            $failures.Add("Invalid JSON: $($_.FullName)")
        }
    }

Get-ChildItem "$repoRoot\engine","$repoRoot\tests" -Recurse -Filter *.ps1 -File |
    ForEach-Object {
        $tokens = $null
        $errors = $null

        [System.Management.Automation.Language.Parser]::ParseFile(
            $_.FullName,
            [ref]$tokens,
            [ref]$errors
        ) | Out-Null

        foreach ($error in $errors) {
            $failures.Add("PowerShell parse failure in $($_.Name): $($error.Message)")
        }
    }

$manifestCsv = "$repoRoot\ARTIFACT_MANIFEST.csv"
$manifestJson = "$repoRoot\ARTIFACT_MANIFEST.json"

if (-not (Test-Path $manifestCsv)) {
    $failures.Add('Artifact CSV manifest is missing.')
}

if (-not (Test-Path $manifestJson)) {
    $failures.Add('Artifact JSON manifest is missing.')
}

if ($failures.Count -gt 0) {
    Write-Host "`nPHASE 5 RELEASE VALIDATION: FAIL" -ForegroundColor Red

    $failures | ForEach-Object {
        Write-Host " - $_" -ForegroundColor Red
    }

    exit 1
}

Write-Host "`nPHASE 5 RELEASE VALIDATION: PASS" -ForegroundColor Green
Write-Host "Canonical controls: $($catalog.control_count)" -ForegroundColor Green
Write-Host "Profile controls: $($profile.mandatory_controls.Count)" -ForegroundColor Green
Write-Host "Required release artifacts: $($requiredFiles.Count)" -ForegroundColor Green
