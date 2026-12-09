$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$playersPath = Join-Path $root 'players.csv'
$playsPath = Join-Path $root 'player_play.csv'
$gamesPath = Join-Path $root 'games.csv'
$awardsPath = Join-Path $root 'player_career_successes.csv'
$outputPath = Join-Path $root 'player_stats_defense_2023-25.csv'
$wantedPositions = @('OLB','CB','SS','FS','DT','NT','MLB','ILB','DB')

function New-DefensiveStats {
    param([string]$NflId, [string]$DisplayName, [string]$Position, [string]$DraftYear)

    [ordered]@{
        nfl_id = $NflId
        display_name = $DisplayName
        nfl_position = $Position
        draft_year = if ([string]::IsNullOrWhiteSpace($DraftYear)) { 'Free Agent' } else { $DraftYear }
        post_season_award = 0
        games_played = 0
        total_games_played_2023 = 0
        total_games_played_2024 = 0
        total_games_played_2025 = 0
        total_sacks_2023 = 0
        total_tackles_2023 = 0
        total_assists_2023 = 0
        total_caused_forced_fumbles_2023 = 0
        total_recovered_fumbles_2023 = 0
        total_pass_result_in_2023 = 0
        total_sacks_2024 = 0
        total_tackles_2024 = 0
        total_assists_2024 = 0
        total_caused_forced_fumbles_2024 = 0
        total_recovered_fumbles_2024 = 0
        total_pass_result_in_2024 = 0
        total_sacks_2025 = 0
        total_tackles_2025 = 0
        total_assists_2025 = 0
        total_caused_forced_fumbles_2025 = 0
        total_recovered_fumbles_2025 = 0
        total_pass_result_in_2025 = 0
    }
}

function Try-Number {
    param([string]$Value, [ref]$Number)
    $Number.Value = 0.0
    if ([string]::IsNullOrWhiteSpace($Value) -or $Value -eq 'NA') { return $false }
    return [double]::TryParse($Value, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, $Number)
}

function Flag-Value {
    param([string]$Value)
    if ($Value -eq 'TRUE' -or $Value -eq '1') { return 1 }
    return 0
}

function Normalize-Name {
    param([string]$Value)
    return ([regex]::Replace($Value, '[^A-Za-z]', '')).ToLowerInvariant()
}

$defenseById = @{}
$gamesById = @{}
$identityById = @{}
foreach ($player in (Import-Csv -LiteralPath $playersPath)) {
    if ($wantedPositions -contains $player.nfl_position) {
        $id = [string]$player.nfl_id
        $defenseById[$id] = New-DefensiveStats $player.nfl_id $player.display_name $player.nfl_position $player.draft_year
        $gamesById[$id] = [System.Collections.Generic.HashSet[string]]::new()
        $nameParts = @([string]$player.display_name -split '\s+' | Where-Object { $_ -ne '' })
        $firstName = if ($nameParts.Count -gt 0) { $nameParts[0] } else { '' }
        $lastName = if ($nameParts.Count -gt 0) { $nameParts[$nameParts.Count - 1] } else { '' }
        if ($lastName -match '^(?i:jr|sr|ii|iii|iv|v)$' -and $nameParts.Count -gt 1) { $lastName = $nameParts[$nameParts.Count - 2] }
        $identityById[$id] = [pscustomobject]@{
            first_initial = (Normalize-Name $firstName).Substring(0,1)
            last_name = Normalize-Name $lastName
        }
    }
}

$validGameIds = [System.Collections.Generic.HashSet[string]]::new()
$seasonByGameId = @{}
foreach ($game in (Import-Csv -LiteralPath $gamesPath)) {
    if ([string]$game.season_type -match '(?i)^(REG|POST)$') {
        [void]$validGameIds.Add([string]$game.game_id)
        $seasonByGameId[[string]$game.game_id] = [int]$game.season
    }
}

$gamesBySeasonById = @{}
foreach ($id in $defenseById.Keys) {
    $gamesBySeasonById[$id] = @{
        2023 = [System.Collections.Generic.HashSet[string]]::new()
        2024 = [System.Collections.Generic.HashSet[string]]::new()
        2025 = [System.Collections.Generic.HashSet[string]]::new()
    }
}

$postSeasonAwardById = @{}
foreach ($award in (Import-Csv -LiteralPath $awardsPath)) {
    $hasAward = 0
    foreach ($field in @('ap_all_pro_1st_team','ap_all_pro_2nd_team','pro_bowl_original_ballot')) {
        if ([string]$award.$field -eq '1') { $hasAward = 1 }
    }
    $postSeasonAwardById[[string]$award.nfl_id] = $hasAward
}

$playRows = 0
$matchedRows = 0
foreach ($play in (Import-Csv -LiteralPath $playsPath)) {
    $playRows++
    $id = [string]$play.nfl_id
    if (-not $defenseById.ContainsKey($id)) { continue }
    if (-not $validGameIds.Contains([string]$play.game_id)) { continue }

    if (-not $seasonByGameId.ContainsKey([string]$play.game_id)) { continue }
    $season = $seasonByGameId[[string]$play.game_id]
    if ($season -notin @(2023, 2024, 2025)) { continue }

    $matchedRows++
    $stats = $defenseById[$id]
    [void]$gamesById[$id].Add([string]$play.game_id)
    [void]$gamesBySeasonById[$id][$season].Add([string]$play.game_id)
    $suffix = [string]$season

    $sack = 0.0
    if (Try-Number $play.sack ([ref]$sack)) { $stats["total_sacks_$suffix"] += $sack }
    $tackle = 0.0
    if (Try-Number $play.tackle ([ref]$tackle)) { $stats["total_tackles_$suffix"] += $tackle }
    $assist = 0.0
    if (Try-Number $play.assist ([ref]$assist)) { $stats["total_assists_$suffix"] += $assist }
    $forced = 0.0
    if (Try-Number $play.caused_forced_fumble ([ref]$forced)) { $stats["total_caused_forced_fumbles_$suffix"] += $forced }
    $stats["total_recovered_fumbles_$suffix"] += Flag-Value $play.recovered_fumble
    if ([string]$play.pass_result -eq 'IN' -and
        [string]$play.play_nullified_by_penalty -eq 'N') {
        $interceptionMatch = [regex]::Match(
            [string]$play.play_description,
            "(?i)INTERCEPTED\s+by\s+([A-Za-z])\.([A-Za-z][A-Za-z'-]*)"
        )
        if ($interceptionMatch.Success) {
            $creditedInitial = $interceptionMatch.Groups[1].Value.Substring(0,1).ToLowerInvariant()
            $creditedLast = Normalize-Name $interceptionMatch.Groups[2].Value
            $identity = $identityById[$id]
            if ($null -ne $identity -and
                $creditedInitial -eq $identity.first_initial -and
                $creditedLast -eq $identity.last_name) {
                $stats["total_pass_result_in_$suffix"]++
            }
        }
    }
}

foreach ($stats in $defenseById.Values) {
    $id = [string]$stats.nfl_id
    if ($postSeasonAwardById.ContainsKey($id)) { $stats.post_season_award = $postSeasonAwardById[$id] }
    $stats.games_played = $gamesById[$id].Count
    $stats.total_games_played_2023 = $gamesBySeasonById[$id][2023].Count
    $stats.total_games_played_2024 = $gamesBySeasonById[$id][2024].Count
    $stats.total_games_played_2025 = $gamesBySeasonById[$id][2025].Count
    foreach ($field in @(
        'total_sacks_2023','total_tackles_2023','total_assists_2023','total_caused_forced_fumbles_2023',
        'total_sacks_2024','total_tackles_2024','total_assists_2024','total_caused_forced_fumbles_2024',
        'total_sacks_2025','total_tackles_2025','total_assists_2025','total_caused_forced_fumbles_2025')) {
        $stats[$field] = [double]$stats[$field]
    }
}

$columns = @(
    'nfl_id','display_name','nfl_position','draft_year','post_season_award','games_played','total_games_played_2023','total_games_played_2024','total_games_played_2025',
    'total_sacks_2023','total_tackles_2023','total_assists_2023','total_caused_forced_fumbles_2023','total_recovered_fumbles_2023','total_pass_result_in_2023',
    'total_sacks_2024','total_tackles_2024','total_assists_2024','total_caused_forced_fumbles_2024','total_recovered_fumbles_2024','total_pass_result_in_2024',
    'total_sacks_2025','total_tackles_2025','total_assists_2025','total_caused_forced_fumbles_2025','total_recovered_fumbles_2025','total_pass_result_in_2025'
)
$outputRows = foreach ($stats in $defenseById.Values) {
    [pscustomobject]$stats | Select-Object $columns
}
$outputRows | Export-Csv -LiteralPath $outputPath -NoTypeInformation

Write-Output "Defensive players: $($defenseById.Count)"
Write-Output "player_play rows scanned: $playRows"
Write-Output "matched defensive season rows: $matchedRows"
Write-Output "Output: $outputPath"
