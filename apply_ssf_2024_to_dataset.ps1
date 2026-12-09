$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$sourcePath = Join-Path $root 'Player_Stats_Success_Defense_2023-25.csv'
$previewPath = Join-Path $root 'Player_Stats_Success_Defense_2024_SSF_preview.csv'
$backupPath = Join-Path $root 'Player_Stats_Success_Defense_2023-25_preSSF2024_backup.csv'
$tempPath = Join-Path $root 'Player_Stats_Success_Defense_2023-25.tmp.csv'

$source = @(Import-Csv -LiteralPath $sourcePath)
$preview = @(Import-Csv -LiteralPath $previewPath)
$previewById = @{}
foreach ($p in $preview) { $previewById[[string]$p.nfl_id] = $p }

if ($source.Count -ne $preview.Count) { throw "Source/preview row count mismatch: source=$($source.Count), preview=$($preview.Count)" }
foreach ($row in $source) {
    if (-not $previewById.ContainsKey([string]$row.nfl_id)) { throw "Missing preview row for nfl_id=$($row.nfl_id)" }
}

if (-not (Test-Path -LiteralPath $backupPath)) { Copy-Item -LiteralPath $sourcePath -Destination $backupPath }

$updated = [System.Collections.Generic.List[object]]::new()
foreach ($row in $source) {
    $p = $previewById[[string]$row.nfl_id]
    $out = [ordered]@{}
    foreach ($property in $row.PSObject.Properties) {
        if ($property.Name -eq '2024_success') {
            $out[$property.Name] = if ([string]::IsNullOrWhiteSpace([string]$p.SSF_2024_Success)) { '' } else { $p.SSF_2024_Success }
        } else {
            $out[$property.Name] = $property.Value
        }
    }
    $out['SSF_INT_Score_2024'] = $p.SSF_2024_Contribution_Int
    $out['SSF_FR_Score_2024'] = $p.SSF_2024_Contribution_FR
    $out['SSF_Tackles_Score_2024'] = $p.SSF_2024_Contribution_Tackles
    $out['SSF_Sacks_Score_2024'] = $p.SSF_2024_Contribution_Sacks
    $out['SSF_Overall_Score_2024'] = $p.SSF_2024_SuccessScore
    $updated.Add([pscustomobject]$out)
}

$updated | Export-Csv -LiteralPath $tempPath -NoTypeInformation
Move-Item -LiteralPath $tempPath -Destination $sourcePath -Force
Write-Output "Updated: $sourcePath"
Write-Output "Backup: $backupPath"
Write-Output "Rows: $($updated.Count)"
