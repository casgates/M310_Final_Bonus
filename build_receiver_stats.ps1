$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$playersPath = Join-Path $root 'players.csv'
$playsPath = Join-Path $root 'player_play.csv'
$gamesPath = Join-Path $root 'games.csv'
$awardsPath = Join-Path $root 'player_career_successes.csv'
$outputPath = Join-Path $root 'player_stats_receivers_2023-25.csv'

function New-ReceiverStats {
    param([string]$NflId, [string]$DisplayName, [string]$Position, [string]$DraftYear)

    [ordered]@{
        nfl_id = $NflId
        display_name = $DisplayName
        nfl_position = $Position
        draft_year = if ([string]::IsNullOrWhiteSpace($DraftYear)) { 'Free Agent' } else { $DraftYear }
        games_played = 0
        total_receptions_2023 = 0
        total_reception_yards_2023 = 0
        total_touchdowns_2023 = 0
        total_receptions_2024 = 0
        total_reception_yards_2024 = 0
        total_touchdowns_2024 = 0
        total_receptions_2025 = 0
        total_reception_yards_2025 = 0
        total_touchdowns_2025 = 0
        total_awards = 0
    }
}

function Try-Number {
    param([string]$Value, [ref]$Number)
    $Number.Value = 0.0
    if ([string]::IsNullOrWhiteSpace($Value) -or $Value -eq 'NA') { return $false }
    return [double]::TryParse($Value, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, $Number)
}

$receiverById = @{}
$gamesById = @{}
foreach ($player in (Import-Csv -LiteralPath $playersPath)) {
    if ($player.nfl_position -in @('WR','TE')) {
        $id = [string]$player.nfl_id
        $receiverById[$id] = New-ReceiverStats $player.nfl_id $player.display_name $player.nfl_position $player.draft_year
        $gamesById[$id] = [System.Collections.Generic.HashSet[string]]::new()
    }
}

$validGameIds = [System.Collections.Generic.HashSet[string]]::new()
foreach ($game in (Import-Csv -LiteralPath $gamesPath)) {
    if ([string]$game.season_type -match '(?i)^(REG|POST)$') {
        [void]$validGameIds.Add([string]$game.game_id)
    }
}

$awardById = @{}
foreach ($award in (Import-Csv -LiteralPath $awardsPath)) {
    $awardTotal = 0
    foreach ($field in @('ap_all_pro_1st_team','ap_all_pro_2nd_team','pro_bowl_original_ballot')) {
        $value = 0.0
        if (Try-Number $award.$field ([ref]$value)) { $awardTotal += [int]$value }
    }
    $awardById[[string]$award.nfl_id] = $awardTotal
}

$playRows = 0
$matchedRows = 0
foreach ($play in (Import-Csv -LiteralPath $playsPath)) {
    $playRows++
    $id = [string]$play.nfl_id
    if (-not $receiverById.ContainsKey($id)) { continue }
    if (-not $validGameIds.Contains([string]$play.game_id)) { continue }

    $prefix = 0
    if (-not [int]::TryParse(([string]$play.game_id).Substring(0, 6), [ref]$prefix)) { continue }
    $season = if ($prefix -ge 202307 -and $prefix -le 202402) { 2023 }
        elseif ($prefix -ge 202407 -and $prefix -le 202502) { 2024 }
        elseif ($prefix -ge 202507 -and $prefix -le 202602) { 2025 }
        else { $null }
    if ($null -eq $season) { continue }

    $matchedRows++
    $stats = $receiverById[$id]
    [void]$gamesById[$id].Add([string]$play.game_id)
    $recYards = 0.0
    $hasRec = Try-Number $play.rec_yards ([ref]$recYards)
    $suffix = [string]$season

    if ($hasRec) {
        $stats["total_receptions_$suffix"]++
        $stats["total_reception_yards_$suffix"] += $recYards
    }
    if ($play.play_description -match '(?i)touchdown' -and
        $play.play_description -notmatch '(?i)nullified|no play' -and $hasRec) {
        $stats["total_touchdowns_$suffix"]++
    }
}

foreach ($stats in $receiverById.Values) {
    $id = [string]$stats.nfl_id
    $stats.games_played = $gamesById[$id].Count
    $stats.total_awards = if ($awardById.ContainsKey($id)) { $awardById[$id] } else { 0 }
    foreach ($field in @(
        'total_reception_yards_2023','total_reception_yards_2024','total_reception_yards_2025')) {
        $stats[$field] = [int]$stats[$field]
    }
}

$columns = @(
    'nfl_id','display_name','nfl_position','draft_year','games_played',
    'total_receptions_2023','total_reception_yards_2023','total_touchdowns_2023',
    'total_receptions_2024','total_reception_yards_2024','total_touchdowns_2024',
    'total_receptions_2025','total_reception_yards_2025','total_touchdowns_2025',
    'total_awards'
)
$outputRows = foreach ($stats in $receiverById.Values) {
    [pscustomobject]$stats | Select-Object $columns
}
$outputRows | Export-Csv -LiteralPath $outputPath -NoTypeInformation

Write-Output "Receiver players (WR/TE): $($receiverById.Count)"
Write-Output "player_play rows scanned: $playRows"
Write-Output "matched receiver season rows: $matchedRows"
Write-Output "Output: $outputPath"
