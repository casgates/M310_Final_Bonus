# Final Project Report: GATES

## Session record

- Model: GPT-5
- Started: 2026-12-08 12:17:25 PM ET
- Ended: 2026-12-08 1:05:59 PM ET
- Time source: AI clock
- Main questions asked: 5
- File delivery: downloadable file

## The question and its shape

The question was which NFL Combine metrics scouts should prioritize for specific positions. The stakeholder was an NFL team, and the decision was which metrics to consider when evaluating draft prospects. It was an association question because the project examined whether Combine events correlated with on-field production.

## The data

The files used were `players.csv`, `combine_results.csv`, `player_career_successes.csv`, `games.csv`, `combine_tracking.csv`, and `player_play.csv`, plus Pro-Football-Reference. The Data sheet kept draft year, draft round, position, and display name for WR, TE, DL, LB, and CB players. QB and RB were excluded because their samples were too small, leaving the offensive positions as a whole unrepresented.

## Checking

Rows for Riley Moss, Terrion Arnold, and Jordan Phillips were looked up. The agent and student both reported 82%, 74%, and 100%, respectively. For the WR/Vertical correlation, both reported 0.38. A separate player-level metric recomputation was not provided. The agent initially labeled some one-year players unsuccessful; this was caught and the rule changed so 2025 players had to start 60% of the following season’s games.

## Directing the agent

The `AGENTS.md` rule that changed the work treated undrafted players as rounds 4–7 and used `player_play.csv` to determine their first-appearance season. Specific skill names were not provided. The student instructed the agent to preserve source-data sheets, create a `Decision_Log`, compute correlations, and create an HTML page, while keeping the position-subset decision and editing the page. The agent proposed all positions; the student reversed that proposal because some samples were too small.

## The page and other AI use

The student removed raw game-tracking tables because they had no effect on the project and made the file too large. They rewrote the heatmap description from “all Combine results” to the results considered most important. They kept the limitation that correlations covered selected events, not all events. Beyond the coding agent, they used regular ChatGPT to create the HTML page design.

## AGENTS.md

```
# Project

Research Question: Which NFL Combine performance metrics should scouts prioritize when evaluating prospects for the specific positions they are looking to draft? The stakeholder is NFL scouts. The answer would advise scouts on which NFL Combine statistics are most relevant to the positions they are evaluating by analyzing historical Combine results of successful NFL players and identifying which performance metrics have been the strongest indicators of success at each position.

Problem Shape: Association.

Statistical Test: Correlation test.

Reason: The project examines whether NFL Combine statistics (relevant to the positions) correlate to successful NFL players. 

The full plan is in GATES_PROPOSAL.md.

Examine the association between NFL combine stats and successful NFL players based on position, across the 3 year dataset. The intended audience are NFL scouts, who may use the results as one input when deciding on whether a player is considered as a draft selection.

## Data

- Treat original CSV files as read-only unless the user explicitly requests a change.
- Do not use `game_tracking_2023.csv`, `game_tracking_2024.csv`, or `game_tracking_2025.csv`.
- Preserve original source files and filenames.
- The position scope is WR, TE, OLB, CB, and DT. 
- Document any computed columns added to working analysis data.

## Join keys

- Use `nfl_id` as the common player join key across player, Combine, tracking, and career-success datasets.
- Use `game_id` to link play records to games.
- Use `play_id` to identify a play within a game.

## Rules for the agent

- Document all success-factor rules and assumptions.
- Set `success_factor = TRUE` if any All-Pro or Pro Bowl field equals 1, `career_games_started` is strictly greater than 60% of the player's exposure-adjusted `team_games_total`, or the tenure-aware yearly criterion is met. The yearly criterion requires 2 of 3 yearly flags for three eligible seasons, 1 of 2 for two eligible seasons, or 1 of 1 for one eligible season. Otherwise set it to FALSE.
- Treat undrafted players as draft rounds 4–7 for yearly thresholds, but determine their entry season from the first matching `player_play.csv` game. Pre-entry yearly success flags are not applicable and should be stored as blank/null rather than FALSE.
- Set `team_games_total` to 51 for a 2023 entrant, 34 for a 2024 entrant, and 17 for a 2025 entrant (17 regular-season games per eligible season). For undrafted players, count 17 games for their first player-play season and each following season in scope.
- Use `game_id` six-digit ranges 202307–202402, 202407–202502, and 202507–202602 to assign the 2023, 2024, and 2025 seasons.
- Preserve `career_games_started` as provided by the source when applying criterion 2; it may differ from the sum of the yearly start columns and this limitation must be documented.
- Filter `combine_tracking.csv` to `entity_type = PLAYER` for player-level analysis.

### Overall success calculation

- For `Player_Stats_Success_Defense_2023-25.csv`, set `overall_success` to `Yes` when at least one of the following criteria is true; otherwise set it to `No`:
  1. `post_season_award` is greater than or equal to 1.
  2. The player's `career_games_started` is strictly greater than 60% of exposure-adjusted `team_games_total`.
  3. The player meets the tenure-aware yearly success rule: at least 2 of 3 eligible yearly flags are `Yes` for three eligible seasons, at least 1 of 2 is `Yes` for two eligible seasons, or at least 1 of 1 is `Yes` for one eligible season.
- Use `career_games_started` from `player_career_successes.csv` and preserve that source value; it may differ from the sum of yearly start columns.
- For drafted players, set exposure-adjusted `team_games_total` to 51 for a 2023 entrant, 34 for a 2024 entrant, and 17 for a 2025 entrant.
- Identify undrafted players from a missing/`NA` `draft_round` in `players.csv`. For an undrafted player, determine the entry season from the first matching `player_play.csv` game using the documented game-ID season ranges. Count 17 team games for the entry season and each following in-scope season; pre-entry yearly flags are not eligible.
- If an undrafted player has no matching in-scope player-play season, the career-start and yearly criteria cannot be met; an award can still qualify the player.
- Preserve the existing `2023_success`, `2024_success`, and `2025_success` values when calculating `overall_success`; yearly flags are inputs to the overall rule, not overwritten by it.
- Add `overall_success_reason` immediately after `overall_success`. For successful players, record every qualifying factor using these exact labels: `Post Season Award`, `Career Games Started %`, and `Season Success Factor`, joined with `; ` when multiple factors apply. Set the reason to `None` when `overall_success = No`.

### Defensive Season Success Factor (SSF)

- Use the Season Success Factor to evaluate each defensive player's 2023, 2024, and 2025 regular season independently against the applicable NFL positional benchmark. The four statistical categories are interceptions (INT), fumbles recovered (FR), total tackles (TKL), and sacks (SACK). Position groups are Defensive Line (DL), Linebackers (LB), and Defensive Backs (DB).
- A player must appear in at least 5 regular-season games, equal to 25% of the 17-game schedule, to receive a season success designation. Fewer than 5 games is `No` with an insufficient-participation status. A season before the player's draft year is `Not Applicable`, not `No`.
- Normalize benchmarks on a compatible per-game basis. For each position and season, calculate `B = NFL average season statistic / NFL average games played` using the same benchmark population. Do not divide NFL averages by 17 unless the benchmark population average games played is 17.
- Apply games-adjusted shrinkage with stabilization constants `K`: TKL=3 games, SACK=5, INT=8, and FR=10. For TKL and SACK, use `PI = (X + K*B) / ((G + K)*B)` when `B > 0`, where `X` is the player season total and `G` is games played. For INT and FR, use `PI = 1 + ((X - G*B) / max((G + K)*B, 1.0))`.
- Convert each performance index to category points: below 0.50 = 0; 0.50–0.79 = 1; 0.80–1.19 = 2; 1.20–1.49 = 3; and 1.50 or higher = 4. Cap INT and FR at 2 points when the player records zero events. Category scores are bounded at 4 points.
- Use position-specific weights: DL INT 5%, FR 5%, TKL 40%, SACK 50%; LB INT 15%, FR 5%, TKL 55%, SACK 25%; DB INT 40%, FR 5%, TKL 50%, SACK 5%.
- Calculate `SSF = sum(category_points * position_weight) / 4`, producing a 0–100 Season Success Score. Classify 0–24.99 as Significantly Below Benchmark (`No`), 25–49.99 as Below Benchmark (`No`), 50–59.99 as Meets Benchmark (`Yes`), 60–74.99 as Above Benchmark (`Yes`), 75–89.99 as Excellent (`Yes`), and 90–100 as Exceptional (`Yes`). A player must satisfy both `games_played >= 5` and `SSF >= 50` to be a successful defensive season.
- Treat the SSF as a comparative statistical-production measure, not a complete evaluation of defensive ability. The project lacks defensive snap counts, and the weights, stabilization constants, and threshold are project-defined assumptions that should be checked through sensitivity analysis. Percentile and Z-score methods are not used because the required benchmark distributions and variances are unavailable.
- This SSF specification is based on `DefineSuccess_SeasonSuccessFactors.txt` and the composite-indicator methodology cited there (OECD/European Union/EC-JRC, 2008).

### Receiver Season Success Factor (SSF-REC-v1.0)

- Evaluate WR and TE seasons independently for 2023, 2024, and 2025 using regular-season data only. Required annual inputs are `nfl_id`, `nfl_position`, `draft_year`, games played, receptions (REC), receiving yards (YDS), and receiving touchdowns (TD). TD means receiving touchdowns, not all-purpose touchdowns. Preserve original values and use unique player-season records; consolidate multi-team seasons with `2TM`/`3TM` aggregate rows when available.
- Validate receiver inputs before scoring: REC and TD must be nonnegative integers; receiving yards may be negative; TD cannot exceed REC; zero REC with nonzero YDS is inconsistent; games must be nonnegative integers. Flag games over 17 for review, allowing verified 18-game multi-team seasons. Missing values are not zero.
- Eligibility uses `ScheduledGames=17` and `MinimumGames=CEILING(17*0.25)=5`. A pre-draft season is `Not Applicable` with null score and success. Missing draft year or games is `Insufficient Data`. Known zero games is `Did Not Participate` with success `No`; 1–4 games is `Insufficient Participation` with success `No`; 5 or more games is eligible if the data and benchmark are complete. Eligibility is evaluated before benchmark requirements.
- Use the same season and position basis for each benchmark. If benchmark rates are available, use them directly. If season means and matching average games are available, calculate `B = benchmark average season statistic / benchmark average games played` using the same population; do not divide by 17 by default. The current pooled WR/TE benchmark must not be silently treated as separate WR and TE benchmarks; flag unsupported position-specific comparisons.
- Primary configuration is project-defined: WR weights REC/YDS/TD = 35/45/20; TE weights = 40/40/20; stabilization constants `K` in games are REC=3, YDS=3, TD=8; rare-event denominator floor is 1 receiving event; success threshold is 50; version is `SSF-REC-v1.0`. Validate weights are nonnegative and sum to 100.
- For games-adjusted scoring, let `X` be the player season total, `G` games played, `B` the matching NFL per-game benchmark, and `K` the category stabilization constant. Use `PI = (X + K*B) / ((G + K)*B)` for REC and YDS when `B > 0`. For TD use `PI = 1 + ((X - G*B) / max((G + K)*B, 1))`. Use unrounded PI values for classification.
- For zero TD benchmarks, use the TD formula, flag `Zero Benchmark`, and verify the benchmark was not rounded to zero. A verified genuine zero REC/YDS benchmark receives neutral 2 points and a `Non-discriminating Benchmark` flag; otherwise require benchmark review. Negative REC/TD benchmarks are invalid, nonpositive YDS benchmarks require review, and negative actual YDS with a positive benchmark is valid.
- If compatible per-game benchmarks cannot be established, use the documented `Season Production` fallback without games-based shrinkage: REC/YDS `PI=X/A` when the matching season mean `A>0`; TD `PI=1+((X-A)/max(A,1))`. Label the method `Season Production`, do not mix methods within a position-year summary, and retain at least the 5-game minimum.
- Convert PI to category points: `<0.50` = 0; `0.50–<0.80` = 1; `0.80–<1.20` = 2; `1.20–<1.50` = 3; `>=1.50` = 4. Cap zero-TD players at 2 TD points. Category contributions are `Points * Weight / 4`, and no category can exceed its assigned weight.
- Calculate `SSF = sum(category contributions)` on a 0–100 scale. Classify `[0,25)` as Significantly Below, `[25,50)` as Below, `[50,60)` as Meets, `[60,75)` as Above, `[75,90)` as Excellent, and `[90,100]` as Exceptional. A successful receiver season requires both `games_played >= 5` and an unrounded valid SSF score of at least 50; known participation failures are `No` and unknown/not-applicable outcomes remain null where the output supports nulls.
- Receiver SSF outputs should retain annual `Success`, `SuccessScore`, `EvaluationStatus`, and `EvaluationMethodology` fields, plus an audit row per player-season containing raw stats, benchmark means/units, average benchmark games, B, K, raw and adjusted rates, PI, points, weights, contributions, SSF, status, method, source, flags, and version. Report applicable, eligible, scored, successful, below-benchmark, participation-failure, insufficient-data/benchmark, and Not Applicable counts by year, position, and methodology.
- Overall receiver summaries should report applicable seasons, eligible seasons, evaluated seasons, successful seasons, mean compatible valid scores, overall success rate, and eligible-season success rate. Exclude Not Applicable and Insufficient Data from rate denominators and return null for zero denominators. Use the existing project overall-success framework when combining receiver yearly success with post-season awards and career-start percentage.
- Required validation and sensitivity checks include 0/4/5/17 games, verified 18-game multi-team seasons, missing inputs, negative yards, zero TD, rounded/zero benchmarks, duplicates, pooled versus distinct WR/TE benchmarks, exact PI boundaries, thresholds 45/50/55/60/65, K at 50/100/150%, TD floors 0.5/1/2, alternative weights, and correlation between REC and YDS. Do not claim empirical percentile calibration without individual NFL benchmark records.
- Receiver SSF is a comparative production measure, not a complete evaluation of receiver ability. Targets, routes, snaps, catch rate, blocking, quarterback/offensive scheme, and injuries are not controlled. Weights, constants, bands, and thresholds are project-defined and not NFL standards. This specification is based on the attached receiver SSF specification and its cited OECD/European Union/EC-JRC (2008), Brown (2008), and Pro Football Focus (2019) references.

## Workbooks and outputs

- Preserve existing workbooks unless an edit is requested.
- Create test or query outputs as new `.xlsx` files.
- Keep source data separate from calculated analysis views.

## Documentation

- Record initial data profiles in `GATES_PROPOSAL.md`.
- Record project decisions and verification checks in the workbook’s `Decision_Log` sheet.
- For large datasets, profiling may omit unique-value and missing-value summaries, but the profile should still report the record count, columns, data types, descriptions, join keys, and the reason for the omission.
- Keep documentation in Markdown when possible.

## Git

- Do not commit original source CSV files unless explicitly requested.
- Do not commit generated workbooks unless explicitly requested.
- Use clear commit messages describing the project change.

## Quality checks

- Verify record counts, joins, calculated columns, and spot checks.
- Preserve source values when creating derived fields.
- Do not silently change assumptions or data definitions.
```
