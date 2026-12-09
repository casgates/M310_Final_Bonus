$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$sourcePath = Join-Path $root 'Player_Stats_Success_Receiving_2023-25.csv'
$previewPath = Join-Path $root 'Player_Stats_Success_Receiving_2023_SSF_preview.csv'
$backupPath = Join-Path $root 'Player_Stats_Success_Receiving_2023-25_preSSF2023_backup.csv'
$tempPath = Join-Path $root 'Player_Stats_Success_Receiving_2023-25.ssf.tmp.csv'

$source = @(Import-Csv -LiteralPath $sourcePath)
$preview = @(Import-Csv -LiteralPath $previewPath)
$previewById = @{}
foreach ($row in $preview) { $previewById[[string]$row.nfl_id] = $row }
if ($source.Count -ne $preview.Count) { throw "Source/preview row count mismatch: source=$($source.Count), preview=$($preview.Count)" }
foreach ($row in $source) {
    if (-not $previewById.ContainsKey([string]$row.nfl_id)) { throw "Missing preview row for nfl_id=$($row.nfl_id)" }
}
if (-not (Test-Path -LiteralPath $backupPath)) { Copy-Item -LiteralPath $sourcePath -Destination $backupPath }

$updated = [System.Collections.Generic.List[object]]::new()
foreach ($row in $source) {
    $audit = $previewById[[string]$row.nfl_id]
    $out = [ordered]@{}
    foreach ($property in $row.PSObject.Properties) {
        switch ($property.Name) {
            '2023_success' { $out[$property.Name] = if ([string]::IsNullOrWhiteSpace([string]$audit.SSF_2023_Success)) { '' } else { $audit.SSF_2023_Success }; continue }
            'SSF_Overall_Score_2023' { $out[$property.Name] = $audit.SSF_Overall_Score_2023; continue }
            'SSF_Receptions_Score_2023' { $out[$property.Name] = $audit.SSF_Receptions_Score_2023; continue }
            'SSF_RecYards_Score_2023' { $out[$property.Name] = $audit.SSF_RecYards_Score_2023; continue }
            'SSF_TD_Score_2023' { $out[$property.Name] = $audit.SSF_TD_Score_2023; continue }
            default { $out[$property.Name] = $property.Value }
        }
    }
    $updated.Add([pscustomobject]$out)
}

$updated | Export-Csv -LiteralPath $tempPath -NoTypeInformation
Move-Item -LiteralPath $tempPath -Destination $sourcePath -Force
Write-Output "Updated: $sourcePath"
Write-Output "Backup: $backupPath"
Write-Output "Rows: $($updated.Count)"
