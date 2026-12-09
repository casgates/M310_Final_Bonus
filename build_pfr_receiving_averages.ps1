$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$outputPath = Join-Path $root 'PFR_NFL_Average_Receiving_Stats.csv'

function Read-PfrReceivingRows {
    param([string]$Path)
    # PFR exports include a grouped title row above the actual CSV header.
    return @((Get-Content -LiteralPath $Path | Select-Object -Skip 1) | ConvertFrom-Csv | Where-Object { $_.Pos -in @('WR','TE') })
}

function Get-Number {
    param($Value)
    if ($null -eq $Value -or [string]::IsNullOrWhiteSpace([string]$Value) -or [string]$Value -eq 'NA') { return 0.0 }
    return [double]::Parse([string]$Value, [Globalization.CultureInfo]::InvariantCulture)
}

function Select-UniquePlayers {
    param([object[]]$Rows)
    $selected = [System.Collections.Generic.List[object]]::new()
    foreach ($group in ($Rows | Group-Object '-9999')) {
        $aggregate = @($group.Group | Where-Object { $_.Team -in @('2TM','3TM') } | Sort-Object @{ Expression = { if ($_.Team -eq '2TM') { 0 } else { 1 } } })
        if ($aggregate.Count -gt 0) { $selected.Add($aggregate[0]) }
        else { $selected.Add(@($group.Group)[0]) }
    }
    return @($selected)
}

$yearData = @{}
foreach ($year in 2023, 2024, 2025) {
    $path = Join-Path $root "PFR_NFL_ReceivingStats_${year}.csv"
    $rows = Read-PfrReceivingRows -Path $path
    $selected = Select-UniquePlayers -Rows $rows
    $yearData[$year] = $selected
}

$result = [ordered]@{
    'Receiving Category' = 'Receivers'
    'Receiving Position' = 'WR, TE'
}
foreach ($year in 2023, 2024, 2025) {
    $rows = @($yearData[$year])
    $result["Avg_Receptions_$year"] = [math]::Round((($rows | ForEach-Object { Get-Number $_.Rec } | Measure-Object -Sum).Sum / $rows.Count), 6)
    $result["Avg_Receiving_Yards_$year"] = [math]::Round((($rows | ForEach-Object { Get-Number $_.Yds } | Measure-Object -Sum).Sum / $rows.Count), 6)
    $result["Avg_Touchdowns_$year"] = [math]::Round((($rows | ForEach-Object { Get-Number $_.TD } | Measure-Object -Sum).Sum / $rows.Count), 6)
}
foreach ($year in 2023, 2024, 2025) {
    $rows = @($yearData[$year])
    $result["Avg_GamesPlayed_$year"] = [math]::Round((($rows | ForEach-Object { Get-Number $_.G } | Measure-Object -Sum).Sum / $rows.Count), 6)
}

[pscustomobject]$result | Export-Csv -LiteralPath $outputPath -NoTypeInformation
Write-Output "Output: $outputPath"
foreach ($year in 2023, 2024, 2025) { Write-Output "$year unique WR/TE players: $(@($yearData[$year]).Count)" }
