"""Build M310_LabFinal.xlsx from the project CSV files.

The original one-off workbook builder was not retained. This reproducible
builder recreates the current LabFinal workbook structure and documented
analysis views from the selected source files. It intentionally does not read
player_play.csv or any game_tracking_2023/2024/2025.csv file.

Run from the M310_Final folder:

    python build_workbook.py
"""

import csv
from pathlib import Path

from openpyxl import Workbook
from openpyxl.cell import WriteOnlyCell
from openpyxl.styles import Alignment, Font, PatternFill


ROOT = Path(__file__).resolve().parent
OUTPUT = ROOT / "M310_LabFinal.xlsx"

SOURCE_FILES = {
    "Players": "players.csv",
    "Games": "games.csv",
    "Combine Results": "combine_results.csv",
    "Career Success": "player_career_successes.csv",
    "Combine Tracking": "combine_tracking.csv",
    "Player Games Started": "player_games_started.csv",
}

HEADER_FILL = PatternFill("solid", fgColor="173F35")
HEADER_FONT = Font(name="Arial", size=10, bold=True, color="FFFFFF")
TITLE_FONT = Font(name="Arial", size=16, bold=True, color="173F35")
BODY_FONT = Font(name="Arial", size=10, color="1F2933")


def read_rows(filename):
    with (ROOT / filename).open(encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def csv_count(filename):
    with (ROOT / filename).open(encoding="utf-8-sig", newline="") as handle:
        return sum(1 for _ in csv.DictReader(handle))


def clean_value(value):
    value = "" if value is None else str(value).strip()
    if value == "" or value.upper() in {"NA", "N/A", "NULL"}:
        return None
    return value


def convert_value(sheet_name, column, value):
    value = clean_value(value)
    if value is None:
        return None

    bool_columns = {
        "Career Success": {"success_factor", "2023_Success", "2024_Success", "2025_Success"},
    }
    if column in bool_columns.get(sheet_name, set()):
        return value.upper() == "TRUE"

    integer_columns = {
        "Players": {"nfl_id", "draft_year", "draft_round", "draft_pick_within_round", "draft_overall_pick"},
        "Games": {"game_id", "game_key", "season", "week"},
        "Combine Results": {"draft_year", "nfl_id"},
        "Career Success": {
            "nfl_id", "career_offensive_snaps", "career_defensive_snaps",
            "career_special_teams_snaps", "career_games_active", "career_games_started",
            "ap_all_pro_1st_team", "ap_all_pro_2nd_team", "pro_bowl_original_ballot",
        },
        "Player Games Started": {"nfl_id", "games_started_2023", "games_started_2024", "games_started_2025", "team_games_total"},
    }
    if column in integer_columns.get(sheet_name, set()):
        try:
            return int(float(value))
        except ValueError:
            return value

    numeric_columns = {
        "Combine Results": {
            "combine_height", "combine_weight", "hand_size", "arm_length", "wing_span",
            "ten_yd_split", "forty", "vertical", "broad_jump", "three_cone", "short_shuttle",
            "bench_reps", "ngs_athleticism_score", "ngs_college_production_score", "ngs_final_score",
        },
        "Combine Tracking": {"event_id", "time", "attempt", "x", "y", "s", "a", "dis", "dir"},
    }
    if column in numeric_columns.get(sheet_name, set()):
        try:
            return float(value)
        except ValueError:
            return value
    return value


def append_styled_row(ws, values, header=False):
    cells = []
    for value in values:
        cell = WriteOnlyCell(ws, value=value)
        cell.font = HEADER_FONT if header else BODY_FONT
        if header:
            cell.fill = HEADER_FILL
            cell.alignment = Alignment(horizontal="center", wrap_text=True)
        cells.append(cell)
    ws.append(cells)


def write_csv_sheet(wb, title, filename):
    ws = wb.create_sheet(title)
    with (ROOT / filename).open(encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        headers = reader.fieldnames or []
        append_styled_row(ws, headers, header=True)
        for source_row in reader:
            append_styled_row(ws, [convert_value(title, column, source_row.get(column)) for column in headers])
    return ws


# These are the documented project decisions and verification notes currently
# stored in the workbook's Decision_Log sheet.
DECISION_LOG = [
    ("Team selection assumption", "For each player, use the most frequent team in player_play.csv. team_games_total is the number of that team's 2023, 2024, and 2025 regular-season games in games.csv. This may create data inconsistencies for players who changed teams, but it is the best method selected for determining the player's team total games."),
    ("success_factor", "TRUE if any All-Pro or Pro Bowl field equals 1, career_games_started is strictly greater than 60% of team_games_total, or at least two of 2023_Success, 2024_Success, and 2025_Success are TRUE. Otherwise it is FALSE."),
    ("team_games_total update", "All values were updated to 51 because the previous calculation produced some lower team totals and was incorrect. 51 is the standard number of regular-season games per team across the last three years."),
    ("Season games started", "A player is counted as starting a game when player_play.csv contains at least one record for that player and game_id with quarter = 1. The first six digits of game_id assign seasons using 2023: 202307-202402, 2024: 202407-202502, and 2025: 202507-202602."),
    ("Regular-season and playoff games", "Each NFL team has 17 regular-season games, so 51 is used as the total number of regular-season team games across three seasons. Percentage calculations are based on regular-season games. player_play.csv also includes playoff games. A player who starts a playoff game receives a bonus point toward the games_started factor because playoff games are high-impact and crucial games."),
    ("Yearly success factors", "Yearly success uses each player's draft_round from players.csv and the Games_Started year columns. For 2023, draft rounds 1, 2, 3, and 4-7 require at least 50%, 35%, 25%, and 10% of 17 games started. For 2024, the thresholds are 65%, 50%, 40%, and 20%. For 2025, the thresholds are 75%, 60%, 50%, and 30%. Undrafted players are treated as draft rounds 4-7 for these yearly success calculations."),
    ("Verification check", "Player 57152 (Ricky Pearsall) started 11 of 17 games in 2024, or 64.7%. As a draft-round 1 player, the 2024 threshold is 65%, requiring 12 starts. The calculated 2024_Success = FALSE was verified as correct."),
    ("Verification check 3", "Player 55877 (Lukas Van Ness) started 12 of 17 games in 2025, or 70.6%. As a draft-round 1 player, the 2025 threshold is 75%, requiring 13 starts. The calculated 2025_Success = FALSE was verified as correct."),
    ("Verification check 4", "Player 56117 (Alex Austin) started 6 of 17 games in 2025, or 35.3%. As a draft-round 7 player, the 2025 threshold is 30%, requiring 6 starts. The calculated 2025_Success = TRUE was verified as correct."),
    ("Dataset separation", "Created player_games_started.csv with nfl_id, games_started_2023, games_started_2024, games_started_2025, and team_games_total. Removed the four game-start columns from player_career_successes.csv to avoid adding non-related columns. Kept nfl_id in both datasets as the join key."),
    ("success_factor revision", "Added a third success criterion: success_factor is TRUE when at least two of 2023_Success, 2024_Success, and 2025_Success are TRUE. The career starts criterion uses a strict greater-than 60% comparison."),
    ("Initial data profiles", "Captured initial profiles for players.csv, combine_results.csv, combine_tracking.csv, player_career_successes.csv, and player_play.csv in GATES_PROPOSAL.md. The player_play.csv profile omits unique-value and missing-value summaries because the file is approximately 140.1 MB and contains 339,841 records. Source CSV files remain unchanged."),
    ("All-metrics heat-map priorities", "Using all numeric combine_results metrics and point-biserial correlations with success_factor for WR, TE, OLB, CB, and DT, the largest absolute associations were identified as follows: WR = NGS College Production Score (+0.26), with vertical jump as the strongest traditional physical metric (+0.22); TE = Short Shuttle (-0.34, n=19), with NGS Final Score (+0.29, n=41) noted as a more stable alternative; OLB = 40-Yard Dash (-0.72); CB = 10-Yard Split (-0.23); DT = 40-Yard Dash (-0.40), with Broad Jump (+0.37) as a close secondary metric. These are associations, not causal predictions, and small complete-case samples require caution."),
    ("success_factor tenure-aware revision", "Updated team_games_total by NFL exposure: drafted 2023 = 51, drafted 2024 = 34, drafted 2025 = 17 regular-season team games. Undrafted players use the first season found in player_play.csv using game_id ranges 2023: 202307-202402, 2024: 202407-202502, and 2025: 202507-202602, then count 17 games for that season and each following season. Pre-entry yearly success flags are blank/not applicable. Yearly success now requires 2 of 3 flags for three eligible seasons, 1 of 2 for two eligible seasons, or 1 of 1 for one eligible season. All-Pro/Pro Bowl criterion remains unchanged, and the career-starts criterion remains strictly greater than 60% of the dynamic team_games_total. Known limitations: team totals are scheduled regular-season opportunities, not actual team games played, and source career_games_started can differ from the sum of the yearly start columns (for example, NFL ID 58244 has 5 career starts versus 18 starts in 2025), so that source field is retained as provided for criterion 2."),
    ("Rerun metrics and charts after tenure-aware success revision", "Recalculated the 5-metric and all-combine-metric point-biserial heat maps and the five position scatter plots after updating success_factor. New strongest all-metric associations are WR = NGS Final Score (+0.41, n=106), TE = NGS Final Score (+0.43, n=41), OLB = Broad Jump (+0.61, n=23), CB = NGS Final Score (+0.24, n=60), and DT = NGS Final Score (+0.54, n=47). These are associations rather than causal findings, and the complete-case samples—especially OLB—should be interpreted cautiously."),
    ("Verification check: NFL ID 58338", "NFL ID 58338 (Jalen Royals) was verified as success_factor = FALSE. He was drafted in 2025, Round 4, and started 5 of 17 games (29.4%). The Round 4–7 2025 threshold is 30%, requiring at least 6 starts, so 2025_Success = FALSE. He has no All-Pro or Pro Bowl selections, and his career starts are 2 of 17 (11.8%), below the strict greater-than-60% criterion. His NGS Final Score of 84 is a Combine metric used for association analysis, not a direct success-factor condition."),
]


def write_overview(wb, counts):
    ws = wb.create_sheet("Overview")
    rows = [
        ("M310 Lab Final", None),
        (None, None),
        ("Dataset", "Records"),
        ("Player profiles", counts["players.csv"]),
        ("Games", counts["games.csv"]),
        ("Combine results", counts["combine_results.csv"]),
        ("Career success", counts["player_career_successes.csv"]),
        ("Combine tracking", counts["combine_tracking.csv"]),
        (None, None),
        (None, None),
        ("Excluded from this workbook", "Reason"),
        ("game_tracking_2023.csv", "Excluded per project instruction"),
        ("game_tracking_2024.csv", "Excluded per project instruction"),
        ("game_tracking_2025.csv", "Excluded per project instruction"),
        (None, None),
        (None, None),
        ("Source files used", "The workbook includes the five selected CSV files listed above. The three game_tracking files and player_play.csv were not read."),
    ]
    for index, row in enumerate(rows):
        append_styled_row(ws, row, header=index in {2, 10})
    return ws


def write_decision_log(wb):
    ws = wb.create_sheet("Decision_Log")
    append_styled_row(ws, ("Decision", "Details"), header=True)
    for decision, details in DECISION_LOG:
        append_styled_row(ws, (decision, details))
    return ws


def write_success_view(wb, players_rows, career_rows, started_rows):
    ws = wb.create_sheet("Player_Success_Factors")
    headers = [
        "nfl_id", "display_name", "nfl_position", "draft_round", "team_games_total",
        "career_games_active", "career_games_started", "ap_all_pro_1st_team",
        "ap_all_pro_2nd_team", "pro_bowl_original_ballot", "success_factor",
        "pct_games_started", "pct_games_active",
    ]
    append_styled_row(ws, headers, header=True)
    players = {row["nfl_id"]: row for row in players_rows}
    career = {row["nfl_id"]: row for row in career_rows}
    started = {row["nfl_id"]: row for row in started_rows}
    for player in players_rows:
        nfl_id = player["nfl_id"]
        c = career[nfl_id]
        s = started[nfl_id]
        total = int(s["team_games_total"] or 0)
        started_pct = int(c["career_games_started"] or 0) / total if total else None
        active_pct = int(c["career_games_active"] or 0) / total if total else None
        append_styled_row(ws, [
            int(nfl_id),
            player.get("display_name"),
            player.get("nfl_position"),
            None if player.get("draft_round") in {"", "NA"} else int(player["draft_round"]),
            total,
            int(c["career_games_active"] or 0),
            int(c["career_games_started"] or 0),
            int(c["ap_all_pro_1st_team"] or 0),
            int(c["ap_all_pro_2nd_team"] or 0),
            int(c["pro_bowl_original_ballot"] or 0),
            c["success_factor"].strip().upper() == "TRUE",
            started_pct,
            active_pct,
        ])
    return ws


def main():
    counts = {filename: csv_count(filename) for filename in SOURCE_FILES.values()}
    players_rows = read_rows("players.csv")
    career_rows = read_rows("player_career_successes.csv")
    started_rows = read_rows("player_games_started.csv")

    wb = Workbook(write_only=True)
    write_overview(wb, counts)
    write_csv_sheet(wb, "Players", "players.csv")
    write_csv_sheet(wb, "Games", "games.csv")
    write_csv_sheet(wb, "Combine Results", "combine_results.csv")
    write_csv_sheet(wb, "Career Success", "player_career_successes.csv")
    write_csv_sheet(wb, "Combine Tracking", "combine_tracking.csv")
    write_decision_log(wb)
    write_success_view(wb, players_rows, career_rows, started_rows)
    write_csv_sheet(wb, "Player_Games_Started", "player_games_started.csv")
    checks = wb.create_sheet("Checks Sheet")
    append_styled_row(checks, ("Correlation Test",))

    wb.properties.title = "M310 Lab Final"
    wb.properties.subject = "NFL Combine versus NFL Season analysis"
    wb.save(OUTPUT)
    print(f"Created {OUTPUT}")


if __name__ == "__main__":
    main()
