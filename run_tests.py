"""Regression checks for the M310 NFL Combine vs NFL Season project.

This script is read-only. It validates the current CSV calculations, the
documented spot checks, and the generated workbook files.
"""

import csv
import math
import zipfile
from collections import defaultdict
from pathlib import Path


ROOT = Path(__file__).resolve().parent
SEASONS = (2023, 2024, 2025)
SEASON_RANGES = ((2023, 202307, 202402), (2024, 202407, 202502), (2025, 202507, 202602))
THRESHOLDS = {
    2023: {1: 0.50, 2: 0.35, 3: 0.25, 4: 0.10},
    2024: {1: 0.65, 2: 0.50, 3: 0.40, 4: 0.20},
    2025: {1: 0.75, 2: 0.60, 3: 0.50, 4: 0.30},
}


def read_csv(name):
    with (ROOT / name).open(encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def as_int(value, default=0):
    try:
        return int(float(str(value).strip()))
    except (TypeError, ValueError):
        return default


def season_for_game_id(game_id):
    try:
        prefix = int(str(game_id).strip()[:6])
    except (TypeError, ValueError):
        return None
    for season, start, end in SEASON_RANGES:
        if start <= prefix <= end:
            return season
    return None


def is_undrafted(player):
    return str(player.get("draft_round", "")).strip().upper() in {
        "", "NA", "N/A", "UDFA", "UNDRAFTED"
    }


def draft_round_group(player):
    try:
        draft_round = int(str(player.get("draft_round", "")).strip())
    except ValueError:
        draft_round = 4
    return draft_round if draft_round in (1, 2, 3) else 4


def check(label, condition, detail=""):
    if condition:
        print(f"[PASS] {label}")
        return True
    print(f"[FAIL] {label}{': ' + detail if detail else ''}")
    return False


def main():
    failures = 0
    warnings = 0

    players_rows = read_csv("players.csv")
    combine_rows = read_csv("combine_results.csv")
    career_rows = read_csv("player_career_successes.csv")
    started_rows = read_csv("player_games_started.csv")
    players = {row["nfl_id"]: row for row in players_rows}
    combine = {row["nfl_id"]: row for row in combine_rows}
    career = {row["nfl_id"]: row for row in career_rows}
    started = {row["nfl_id"]: row for row in started_rows}

    failures += not check("players.csv has 510 records", len(players_rows) == 510, str(len(players_rows)))
    failures += not check("players.csv nfl_id values are unique", len(players) == len(players_rows))
    failures += not check("combine_results.csv has 510 records", len(combine_rows) == 510, str(len(combine_rows)))
    failures += not check("player_career_successes.csv has 510 records", len(career_rows) == 510, str(len(career_rows)))
    failures += not check("player_games_started.csv has 510 records", len(started_rows) == 510, str(len(started_rows)))
    failures += not check("All player IDs join to Combine results", set(players) <= set(combine))
    failures += not check("All player IDs join to career successes", set(players) <= set(career))
    failures += not check("All player IDs join to games started", set(players) <= set(started))

    # Recreate the quarter-1 start rule and season ranges from player_play.csv.
    starts = defaultdict(set)
    first_play_season = {}
    play_records = 0
    with (ROOT / "player_play.csv").open(encoding="utf-8-sig", newline="") as handle:
        for row in csv.DictReader(handle):
            play_records += 1
            nfl_id = (row.get("nfl_id") or "").strip()
            if nfl_id not in players:
                continue
            season = season_for_game_id(row.get("game_id"))
            if season is None:
                continue
            first_play_season[nfl_id] = min(season, first_play_season.get(nfl_id, 9999))
            if (row.get("quarter") or "").strip() == "1":
                starts[(nfl_id, season)].add((row.get("game_id") or "").strip())
    failures += not check("player_play.csv has 314,197 records", play_records == 314197, str(play_records))

    calculated = {}
    start_mismatches = []
    total_mismatches = []
    yearly_mismatches = []
    success_mismatches = []
    for nfl_id, player in players.items():
        if is_undrafted(player):
            entry_season = first_play_season.get(nfl_id)
        else:
            entry_season = as_int(player.get("draft_year"), None)
            if entry_season not in SEASONS:
                entry_season = None
        eligible = [season for season in SEASONS if entry_season is not None and season >= entry_season]
        expected_total = 17 * len(eligible)
        expected_starts = {
            season: len(starts[(nfl_id, season)]) if season in eligible else 0
            for season in SEASONS
        }
        actual_started = started[nfl_id]
        for season in SEASONS:
            if as_int(actual_started.get(f"games_started_{season}")) != expected_starts[season]:
                start_mismatches.append(nfl_id)
        if as_int(actual_started.get("team_games_total")) != expected_total:
            total_mismatches.append(nfl_id)

        expected_yearly = {}
        round_group = draft_round_group(player)
        for season in SEASONS:
            if season not in eligible:
                expected_yearly[season] = ""
            else:
                expected_yearly[season] = (
                    "TRUE"
                    if expected_starts[season] / 17 >= THRESHOLDS[season][round_group]
                    else "FALSE"
                )
            if career[nfl_id].get(f"{season}_Success", "").strip().upper() != expected_yearly[season]:
                yearly_mismatches.append(nfl_id)

        applicable = [value for value in expected_yearly.values() if value]
        required = {3: 2, 2: 1, 1: 1}.get(len(applicable))
        yearly_criterion = required is not None and sum(value == "TRUE" for value in applicable) >= required
        award_criterion = any(
            as_int(career[nfl_id].get(field)) == 1
            for field in ("ap_all_pro_1st_team", "ap_all_pro_2nd_team", "pro_bowl_original_ballot")
        )
        career_criterion = (
            expected_total > 0
            and as_int(career[nfl_id].get("career_games_started")) > 0.60 * expected_total
        )
        expected_success = award_criterion or career_criterion or yearly_criterion
        actual_success = career[nfl_id].get("success_factor", "").strip().upper() == "TRUE"
        if actual_success != expected_success:
            success_mismatches.append(nfl_id)
        calculated[nfl_id] = {
            "entry_season": entry_season,
            "total": expected_total,
            "starts": expected_starts,
            "yearly": expected_yearly,
            "success": expected_success,
        }

    failures += not check("games_started columns match quarter-1 player_play rule", not start_mismatches, f"{len(start_mismatches)} mismatches")
    failures += not check("team_games_total matches exposure-adjusted seasons", not total_mismatches, f"{len(total_mismatches)} mismatches")
    failures += not check("Yearly success flags match draft-round thresholds", not yearly_mismatches, f"{len(yearly_mismatches)} mismatches")
    failures += not check("success_factor matches all three criteria", not success_mismatches, f"{len(success_mismatches)} mismatches")

    # Explicit spot checks recorded in the Decision_Log.
    spot_checks = {
        "57152": {"games_started_2024": "11", "2024_Success": "FALSE"},
        "55877": {"games_started_2025": "12", "2025_Success": "FALSE"},
        "56117": {"games_started_2025": "6", "2025_Success": "TRUE"},
        "56220": {"games_started_2023": "10", "2023_Success": "TRUE", "success_factor": "TRUE"},
        "58244": {"team_games_total": "17", "2023_Success": "", "2024_Success": "", "2025_Success": "TRUE", "success_factor": "TRUE"},
        "58338": {"games_started_2025": "5", "team_games_total": "17", "2025_Success": "FALSE", "success_factor": "FALSE"},
    }
    for nfl_id, expected in spot_checks.items():
        source = dict(started.get(nfl_id, {}))
        source.update(career.get(nfl_id, {}))
        results = {key: source.get(key, "") for key in expected}
        failures += not check(f"Spot check NFL ID {nfl_id}", results == expected, f"expected {expected}, got {results}")
    failures += not check(
        "NFL ID 58338 NGS Final Score is 84",
        combine.get("58338", {}).get("ngs_final_score") == "84",
    )

    # Generated workbook integrity and expected chart sheets.
    for name in (
        "M310_LabFinal.xlsx",
        "M310_Success_Heatmap.xlsx",
        "M310_All_Combine_Metrics_Heatmap.xlsx",
        "M310_Position_Scatterplots.xlsx",
    ):
        path = ROOT / name
        try:
            valid_zip = path.exists() and zipfile.ZipFile(path).testzip() is None
            failures += not check(f"{name} is a valid workbook", valid_zip)
        except PermissionError:
            warnings += 1
            print(f"[WARN] {name} is locked or inaccessible; close it and rerun for the workbook check.")

    try:
        from openpyxl import load_workbook

        scatter = load_workbook(ROOT / "M310_Position_Scatterplots.xlsx", read_only=False, data_only=False)
        expected_sheets = {"Scatter Summary", "WR", "TE", "OLB", "CB", "DT"}
        failures += not check("Scatter workbook has all position sheets", expected_sheets <= set(scatter.sheetnames))
        failures += not check(
            "Scatter workbook has one chart per position",
            all(len(scatter[position]._charts) == 1 for position in ("WR", "TE", "OLB", "CB", "DT")),
        )
        lab = load_workbook(ROOT / "M310_LabFinal.xlsx", read_only=True, data_only=True)
        log_values = [lab["Decision_Log"].cell(row, 1).value for row in range(1, lab["Decision_Log"].max_row + 1)]
        failures += not check("Decision_Log contains NFL ID 58338 verification", "Verification check: NFL ID 58338" in log_values)
    except PermissionError:
        warnings += 1
        print("[WARN] Workbook inspection was skipped because M310_LabFinal.xlsx is locked or inaccessible.")
    except Exception as exc:  # pragma: no cover - reports environment-specific workbook issues
        failures += not check("Workbook inspection completed", False, repr(exc))

    print()
    if failures:
        print(f"FAILED: {failures} test(s) failed.")
        return 1
    if warnings:
        print(f"PASSED with {warnings} warning(s): all available tests passed; rerun after closing locked workbooks for full validation.")
    else:
        print("PASSED: all tests passed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
