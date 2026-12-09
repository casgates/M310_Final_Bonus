<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>From Combine to Career: Which Metrics Really Matter?</title>
    <style>
        :root {
            --ink: #17312a;
            --muted: #58716a;
            --bg: #f5f8f7;
            --surface: #ffffff;
            --line: #d6e2de;
            --accent: #1f7a5a;
            --blue: #3b82f6;
            --green: #5bb77a;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: var(--bg);
            color: var(--ink);
            font-family: Inter, ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
            line-height: 1.5;
        }

        main {
            width: min(1420px, calc(100% - 40px));
            margin: 0 auto;
            padding: 30px 0 60px;
        }

        header {
            padding: 30px 0 22px;
            border-bottom: 1px solid var(--line);
        }

        .eyebrow {
            margin: 0 0 7px;
            color: var(--accent);
            font-size: 0.78rem;
            font-weight: 700;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        h1 {
            margin: 0;
            font-size: clamp(2rem, 4vw, 3.8rem);
            line-height: 1.05;
            letter-spacing: -0.04em;
        }

        h2 {
            margin: 0;
            font-size: 1.45rem;
            letter-spacing: -0.02em;
        }

        h3 {
            margin: 0;
            font-size: 1.1rem;
        }

        p {
            margin: 0;
        }

        .lede {
            margin-top: 14px;
            max-width: 850px;
            color: var(--muted);
            font-size: 1.08rem;
        }

            .lede p + p {
                margin-top: 12px;
            }

        .intro-grid {
            display: grid;
            grid-template-columns: minmax(0, 1.65fr) minmax(270px, .75fr);
            gap: 24px;
            align-items: start;
            margin-top: 14px;
        }

            .intro-grid .lede {
                margin-top: 0;
                max-width: none;
            }

        .intro-graphic {
            position: relative;
            overflow: hidden;
            min-height: 286px;
            padding: 20px;
            color: #eef8f4;
            background: radial-gradient(circle at 82% 15%, rgba(91,183,122,.34), transparent 36%), linear-gradient(145deg, #123d33, #0c2731 70%);
            border: 1px solid rgba(255,255,255,.12);
            border-radius: 14px;
            box-shadow: 0 16px 35px rgba(15,49,42,.18);
        }

            .intro-graphic::after {
                content: '';
                position: absolute;
                width: 170px;
                height: 170px;
                right: -88px;
                bottom: -88px;
                border: 1px solid rgba(238,248,244,.2);
                border-radius: 50%;
                box-shadow: 0 0 0 18px rgba(238,248,244,.04), 0 0 0 36px rgba(238,248,244,.035);
            }

        .graphic-kicker {
            margin: 0 0 18px;
            color: #9de1bd;
            font-size: .72rem;
            font-weight: 800;
            letter-spacing: .13em;
            text-transform: uppercase;
        }

        .journey-art {
            position: relative;
            z-index: 1;
            display: grid;
            grid-template-columns: 1fr auto 1fr;
            gap: 11px;
            align-items: center;
        }

        .journey-stage {
            min-height: 170px;
            padding: 15px 13px;
            border: 1px solid rgba(255,255,255,.18);
            border-radius: 11px;
            background: rgba(255,255,255,.08);
        }

            .journey-stage.season {
                background: rgba(59,130,246,.18);
            }

        .stage-number {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 25px;
            height: 25px;
            border-radius: 50%;
            color: #0c2731;
            background: #9de1bd;
            font-size: .7rem;
            font-weight: 800;
        }

        .season .stage-number {
            background: #8ec5ff;
        }

        .stage-title {
            display: block;
            margin-top: 12px;
            color: #fff;
            font-size: .94rem;
            font-weight: 800;
            letter-spacing: .04em;
        }

        .stage-caption {
            margin-top: 4px;
            color: rgba(238,248,244,.75);
            font-size: .76rem;
            line-height: 1.35;
        }

        .metric-pills {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            margin-top: 18px;
        }

        .metric-pill {
            padding: 4px 7px;
            border: 1px solid rgba(157,225,189,.42);
            border-radius: 999px;
            color: #c6f1d8;
            font-size: .66rem;
            font-weight: 700;
        }

        .season .metric-pill {
            border-color: rgba(142,197,255,.46);
            color: #c9e4ff;
        }

        .journey-arrow {
            color: #9de1bd;
            font-size: 1.7rem;
            font-weight: 300;
        }

        .season-field {
            position: relative;
            height: 62px;
            margin-top: 17px;
            overflow: hidden;
            border-radius: 7px;
            background: repeating-linear-gradient(90deg, rgba(142,197,255,.25) 0, rgba(142,197,255,.25) 1px, transparent 1px, transparent 23px), linear-gradient(180deg, rgba(91,183,122,.35), rgba(59,130,246,.24));
        }

            .season-field::before, .season-field::after {
                content: '';
                position: absolute;
                left: 10%;
                right: 10%;
                height: 1px;
                background: rgba(238,248,244,.48);
            }

            .season-field::before {
                top: 20px;
            }

            .season-field::after {
                bottom: 20px;
            }

        .field-marker {
            position: absolute;
            left: 50%;
            top: 50%;
            width: 26px;
            height: 26px;
            transform: translate(-50%, -50%) rotate(-22deg);
            border-radius: 48% 52% 48% 52%;
            background: #f4c56b;
            box-shadow: 0 4px 10px rgba(0,0,0,.2);
        }

            .field-marker::before {
                content: '';
                position: absolute;
                top: 5px;
                bottom: 5px;
                left: 7px;
                right: 7px;
                border-top: 2px solid #7b4d2a;
                border-bottom: 2px solid #7b4d2a;
            }

            .field-marker::after {
                content: '•••';
                position: absolute;
                left: 7px;
                top: 3px;
                color: #7b4d2a;
                font-size: 8px;
                letter-spacing: 2px;
            }

        .journey-footnote {
            position: relative;
            z-index: 1;
            margin-top: 15px;
            color: rgba(238,248,244,.8);
            font-size: .72rem;
        }

        .question {
            margin-top: 20px;
            padding: 16px 18px;
            background: #e7f1ed;
            border-left: 4px solid var(--accent);
            font-size: 1.12rem;
            font-weight: 600;
        }

        section {
            margin-top: 34px;
        }

        .section-intro {
            margin-top: 7px;
            max-width: 100%;
            color: var(--muted);
        }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 14px;
            margin-top: 18px;
        }

        .summary {
            background: var(--surface);
            border: 1px solid var(--line);
            border-radius: 10px;
            padding: 17px 18px;
        }

            .summary .label {
                color: var(--muted);
                font-size: .8rem;
                text-transform: uppercase;
                letter-spacing: .08em;
            }

            .summary .value {
                display: block;
                margin-top: 4px;
                font-size: 1.6rem;
                font-weight: 700;
            }

        .recommendation {
            background: #173f35;
            color: #fff;
            border-radius: 12px;
            padding: 22px 24px;
            margin-top: 22px;
        }

            .recommendation h2 {
                color: #fff;
            }

            .recommendation p {
                margin-top: 9px;
                max-width: 100%;
                color: #e1eeea;
            }

        .rec-hero {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 18px;
            margin: 18px 0 4px;
        }

        .rec-kicker {
            display: block;
            color: #bde4d2;
            font-size: .76rem;
            font-weight: 800;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        .rec-hero strong {
            display: block;
            margin-top: 4px;
            font-size: 1.25rem;
        }

        .rec-signal {
            min-width: 150px;
            padding: 12px 16px;
            background: #d8eee5;
            border-radius: 10px;
            color: #173f35;
            text-align: center;
        }

            .rec-signal span, .rec-signal b {
                display: block;
            }

            .rec-signal span {
                font-size: .76rem;
                font-weight: 800;
                letter-spacing: .08em;
                text-transform: uppercase;
            }

            .rec-signal b {
                margin-top: 3px;
                font-size: 1.1rem;
            }

        .rec-grid, .rec-actions {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 12px;
            margin-top: 20px;
        }

        .rec-card, .rec-action {
            padding: 16px;
            background: rgba(255, 255, 255, .96);
            border: 1px solid rgba(216, 238, 229, .9);
            border-radius: 10px;
            color: #173f35;
        }

            .rec-card h3, .rec-action h3 {
                margin: 0;
                color: #173f35;
                font-size: 1rem;
            }

            .rec-card p, .rec-action p {
                margin: 7px 0 0;
                color: #58716a;
                font-size: .86rem;
            }

        .rec-card .rec-metric {
            display: block;
            margin-top: 10px;
            color: #1f7a5a;
            font-size: 1.2rem;
            font-weight: 800;
        }

        .association-chart {
            margin-top: 22px;
            padding: 16px;
            background: rgba(0, 0, 0, .12);
            border: 1px solid rgba(255, 255, 255, .24);
            border-radius: 10px;
        }

            .association-chart h3 {
                margin: 0 0 12px;
                color: #ffffff;
                font-size: 1rem;
            }

        .association-row {
            display: grid;
            grid-template-columns: 180px minmax(0, 1fr) 58px;
            gap: 10px;
            align-items: center;
            margin-top: 9px;
            color: #e1eeea;
            font-size: .84rem;
        }

        .association-track {
            height: 12px;
            overflow: hidden;
            background: rgba(255, 255, 255, .2);
            border-radius: 999px;
        }

        .association-fill {
            width: var(--bar);
            height: 100%;
            background: linear-gradient(90deg, #8ee0b3, #f5d77a);
            border-radius: inherit;
        }

        .association-value {
            font-weight: 800;
            text-align: right;
        }

        .rec-caution {
            margin-top: 18px;
            padding: 13px 16px;
            background: rgba(255, 255, 255, .1);
            border-left: 4px solid #f5d77a;
            color: #f5f8f7;
            font-size: .88rem;
        }

        .analysis-transition {
            padding: 24px;
            background: linear-gradient(135deg, #173f35, #1f7a5a);
            border-radius: 14px;
            color: #ffffff;
            overflow: hidden;
        }

            .analysis-transition h2 {
                color: #ffffff;
                margin-top: 0;
            }

            .analysis-transition > p {
                max-width: 100%;
                margin-top: 10px;
                color: #e1eeea;
            }

        .analysis-pipeline {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 12px;
            margin-top: 20px;
        }

        .analysis-step {
            position: relative;
            min-height: 170px;
            padding: 16px;
            background: rgba(255, 255, 255, .96);
            border: 1px solid rgba(216, 238, 229, .9);
            border-radius: 12px;
            color: var(--ink);
        }

            .analysis-step::after {
                content: none;
                position: absolute;
                top: 50%;
                right: -19px;
                z-index: 2;
                color: #000000;
                font-size: 1.5rem;
                font-weight: 800;
                transform: translateY(-50%);
            }

            .analysis-step:last-child::after {
                content: none;
            }

        .analysis-step .step-number {
            display: inline-grid;
            width: 30px;
            height: 30px;
            place-items: center;
            border-radius: 50%;
            background: #d8eee5;
            color: #173f35;
            font-weight: 800;
        }

        .analysis-step h3 {
            margin: 12px 0 6px;
            color: #173f35;
            font-size: 1rem;
        }

        .analysis-step p {
            margin: 0;
            color: #58716a;
            font-size: .88rem;
        }

        .analysis-outcome {
            margin-top: 18px;
            padding: 13px 16px;
            background: rgba(255, 255, 255, .12);
            border: 1px solid rgba(255, 255, 255, .28);
            border-radius: 9px;
            color: #ffffff;
            font-weight: 700;
        }

        .chart-panel {
            background: var(--surface);
            border: 1px solid var(--line);
            border-radius: 12px;
            padding: 18px;
            margin-top: 18px;
            overflow: hidden;
        }

        .heatmap-wrap {
            overflow-x: auto;
        }

        .heatmap-svg, .scatter-svg {
            display: block;
            width: 100%;
            height: auto;
        }

            .heatmap-svg text.svg-axis-label[y="70"] {
                transform-box: fill-box;
                transform-origin: center;
                transform: translateY(32px) rotate(-45deg);
            }

            .heatmap-svg rect[width="87"] {
                transform: translateY(70px);
            }

            .heatmap-svg .svg-row-label, .heatmap-svg .svg-value {
                transform: translateY(70px);
            }

            .heatmap-svg text.svg-axis-label[y="371"], .heatmap-svg text.svg-legend-value, .heatmap-svg rect[y="356"] {
                transform: translateY(48px);
            }

        .svg-title {
            fill: var(--ink);
            font-size: 16px;
            font-weight: 700;
        }

        .svg-subtitle {
            fill: var(--muted);
            font-size: 11px;
        }

        .svg-axis-label, .svg-row-label {
            fill: var(--ink);
            font-size: 11px;
            font-weight: 600;
        }

        .svg-row-label {
            font-size: 13px;
        }

        .svg-value {
            font-size: 12px;
            font-weight: 700;
        }

        .svg-legend-value, .svg-legend-label, .tick-label {
            font-size: 10px;
        }

        .scatter-svg .svg-legend-label,
        .scatter-svg circle[cx="530"][cy="394"],
        .scatter-svg circle[cx="668"][cy="394"] {
            transform: translateX(-100px);
        }

        .grid-line {
            stroke: #dfe8e5;
            stroke-width: 1;
        }

        .axis-line {
            stroke: #58716a;
            stroke-width: 1.3;
        }

        .axis-title {
            fill: var(--muted);
            font-size: 11px;
            font-weight: 600;
        }

        .chart-note {
            margin-top: 8px;
            color: var(--muted);
            font-size: .84rem;
        }

        .category-note {
            display: block;
            margin-top: 6px;
            color: var(--muted);
            font-size: .72rem;
        }

        .chart-links {
            margin-top: 14px;
            padding: 11px 14px;
            color: var(--muted);
            background: #e7f1ed;
            border-left: 3px solid var(--accent);
            font-size: .88rem;
        }

            .chart-links a {
                color: var(--accent);
                font-weight: 700;
            }

        .flowchart-panel {
            margin: 18px auto 0;
            max-width: 820px;
            padding: 16px;
            background: var(--surface);
            border: 1px solid var(--line);
            border-radius: 12px;
        }

        .flowchart-image {
            display: block;
            width: 100%;
            height: auto;
            border-radius: 8px;
        }

        .flowchart-caption {
            margin-top: 10px;
            color: var(--muted);
            font-size: .84rem;
            text-align: center;
        }

            .flowchart-caption a {
                color: var(--accent);
                font-weight: 700;
            }

        .ssf-section {
            padding: 0 0 4px;
        }

            .ssf-section > h2 {
                margin: 0;
                padding: 18px 24px;
                color: #ffffff;
                background: linear-gradient(135deg, #173f35, #1f7a5a);
                border-radius: 12px;
            }

        .ssf-callout {
            margin: 18px 0 0;
            padding: 14px 20px;
            color: #173f35;
            background: #e7f3ee;
            border-left: 5px solid #1f9d6a;
            border-radius: 8px;
            font-weight: 750;
            font-style: italic;
        }

        .ssf-flowcharts {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px;
            margin-top: 20px;
        }

        .ssf-flowchart-card {
            margin: 0;
            padding: 10px;
            background: #ffffff;
            border: 1px solid var(--line);
            border-radius: 14px;
            box-shadow: 0 8px 20px rgba(23, 63, 53, .08);
            overflow: hidden;
        }

            .ssf-flowchart-card img {
                display: block;
                width: 100%;
                height: auto;
                border-radius: 8px;
            }

        .averages-graphic {
            max-width: 1100px;
            margin: 18px auto 0;
        }

            .averages-graphic img {
                display: block;
                width: 100%;
                height: auto;
            }

        .averages-layout {
            display: block;
            margin-top: 18px;
        }

            .averages-layout::after {
                display: block;
                clear: both;
                content: "";
            }

            .averages-layout .section-intro {
                margin-top: 0;
            }

            .averages-layout .averages-graphic {
                float: right;
                width: 52%;
                max-width: 700px;
                margin: 0 0 18px 24px;
            }

        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 14px;
            font-size: .9rem;
        }

        .average-position-title {
            margin: 18px 0 6px;
            color: var(--ink);
            font-size: 1rem;
        }

            .data-table th, .data-table td {
                padding: 8px 10px;
                border-bottom: 1px solid var(--line);
                text-align: left;
            }

            .data-table th {
                color: var(--muted);
                font-size: .76rem;
                letter-spacing: .06em;
                text-transform: uppercase;
            }

            .data-table td:not(:first-child) {
                font-variant-numeric: tabular-nums;
            }

        .scatter-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px;
        }

            .scatter-grid .chart-panel:last-child {
                grid-column: 1 / -1;
            }

        .method {
            display: grid;
            grid-template-columns: 1.1fr .9fr;
            gap: 18px;
        }

        .method-block {
            background: var(--surface);
            border: 1px solid var(--line);
            border-radius: 12px;
            padding: 18px;
        }

            .method-block p + p {
                margin-top: 10px;
            }

        footer {
            margin-top: 36px;
            padding-top: 18px;
            border-top: 1px solid var(--line);
            color: var(--muted);
            font-size: .82rem;
        }

        @media (max-width: 900px) {
            main {
                width: min(100% - 24px, 720px);
                padding-top: 18px;
            }

            .summary-grid, .scatter-grid, .method, .intro-grid, .ssf-flowcharts, .analysis-pipeline, .rec-grid, .rec-actions {
                grid-template-columns: 1fr;
            }

            .rec-hero {
                align-items: flex-start;
                flex-direction: column;
            }

            .association-row {
                grid-template-columns: 1fr;
                gap: 4px;
            }

            .association-value {
                text-align: left;
            }

            .journey-art {
                grid-template-columns: 1fr;
            }

            .journey-arrow {
                justify-self: center;
                transform: rotate(90deg);
            }

            .scatter-grid .chart-panel:last-child {
                grid-column: auto;
            }

            .chart-panel {
                padding: 12px;
            }

            .averages-layout .averages-graphic {
                float: none;
                width: 100%;
                max-width: 1100px;
                margin: 18px auto 0;
            }

            .analysis-step::after {
                content: none;
            }
        }
    </style>
</head>
<body>
    <main>
        <header>
            <p class="eyebrow">M310 Lab Final · Scout briefing</p>
            <h1>From Combine to Career: Which Metrics Really Matter?</h1>
            <div class="intro-grid">
                <div class="lede">
                    <p><strong>The NFL Combine measures athletic potential, but which metrics actually translate into on-field success?</strong> To answer this question, defensive linemen, linebackers, and defensive backs were evaluated against interceptions, sacks, total tackles, and tackles for loss, while wide receivers and tight ends were assessed against receiving yards, receiving touchdowns, and yards after catch. By comparing Combine performance with actual NFL production, this analysis seeks to identify which athletic attributes are the strongest predictors of professional success—and which may be overrated.</p>
                    <p>My analysis identified <strong>ESPN's Next Generation Stats (NGS) Final Score as the Combine measurement most strongly associated with NFL success</strong> for Wide Receivers (WR), Tight Ends (TE), Cornerbacks (CB), and Defensive Tackles (DT). For Outside Linebackers (OLB), <strong>Broad Jump performance demonstrated the strongest association with success</strong>, suggesting that lower-body explosiveness may be a particularly valuable characteristic for evaluating prospects at that position.</p>
                    <p>These findings highlight the importance of evaluating NFL Combine results based on the specific demands of each position rather than applying the same performance standards across all players. While NGS Final Score emerged as the strongest overall indicator for four of the five positions studied, Broad Jump stood out for outside linebackers, reinforcing the value of a position-specific scouting approach.</p>
                    <p>It is important to recognize that <strong>these results represent statistical associations, not proven cause-and-effect relationships</strong>. The analysis measures how Combine performance relates to the project's defined NFL success criteria, which include career starts, Pro Bowl and All-Pro recognition, and season-specific success classifications. A strong association does not guarantee that a prospect will become a successful NFL player.</p>
                    <p>Ultimately, these findings provide scouts with data-driven guidance on which measurements deserve closer attention. Combine results should complement, rather than replace, evaluations of game film, football intelligence, technical skills, positional responsibilities, and overall player development potential.</p>
                </div>
                <div class="intro-graphic" role="img" aria-label="Illustration of the NFL scouting journey from Combine measurements to NFL season performance and playing opportunities.">
                    <p class="graphic-kicker">The draft-to-season journey</p>
                    <div class="journey-art">
                        <div class="journey-stage combine">
                            <span class="stage-number">01</span>
                            <span class="stage-title">NFL COMBINE</span>
                            <p class="stage-caption">Measure the tools that travel with a prospect.</p>
                            <div class="metric-pills"><span class="metric-pill">40-YARD</span><span class="metric-pill">VERTICAL</span><span class="metric-pill">NGS</span></div>
                        </div>
                        <div class="journey-arrow" aria-hidden="true">→</div>
                        <div class="journey-stage season">
                            <span class="stage-number">02</span>
                            <span class="stage-title">NFL SEASON</span>
                            <p class="stage-caption">Turn measurable traits into starts, snaps, and opportunity.</p>
                            <div class="season-field" aria-hidden="true"><span class="field-marker"></span></div>
                        </div>
                    </div>
                    <p class="journey-footnote">Combine data is the starting signal. Position-specific context connects it to success.</p>
                </div>
            </div>
            <div class="question">Research question: Which NFL Combine performance metrics should scouts prioritize when evaluating prospects for the specific positions they are looking to draft?</div>
        </header>
        <section>
            <div class="summary-grid">
                <div class="summary"><span class="label">Player profiles analyzed</span><span class="value">510</span><span class="chart-note">Across the project datasets</span></div>
                <div class="summary"><span class="label">Position Categories evaluated</span><span class="value">5</span><span class="chart-note"><b>Defensive: </b>Defensive Linemen, Linebackers, and Defensive Backs <br /> <b>Offensive: </b>Receivers<small class="category-note">QB and RB were excluded because available data was insufficient for reliable analysis.</small></span></div>
                <div class="summary"><span class="label">Statistics evaluated</span><span class="value">Combine Stats | Season Stats</span><span class="chart-note">Physical Measurables, Running, Strength, NGS Ratings, Tackles, Sacks, Interceptions, Fumbles Recovered <br /> Receptions, Reception Yards, Touchdowns</span></div>
            </div>
            <div class="recommendation">
                <h2>How successful players correlate to combine results.</h2>
                <p>The first step in my analysis was to establish the criteria for determining what constitutes a successful NFL season. With the assistance of AI, I developed a statistical algorithm that evaluates individual player performance against position-specific NFL averages for the 2023–2025 regular seasons. This evaluation focused on defensive linemen, linebackers, defensive backs, wide receivers, and tight ends, providing a consistent framework for measuring on-field success while accounting for the unique performance expectations of each position.</p>
            </div>
        </section>
        <section class="ssf-section" aria-labelledby="ssf-flowchart-title">
            <h2 id="ssf-flowchart-title">Defining Success: The Season Success Factor (SSF)</h2>
            <p class="section-intro">
                What defines a successful NFL season, and how can success be measured consistently across players with vastly different positional responsibilities? To address this question, the Season Success Factor (SSF) was developed as a standardized, quantitative evaluation methodology that measures individual player production relative to established NFL positional averages. Rather than defining success solely by draft position, career longevity, or a single statistical category, the SSF incorporates multiple performance indicators to establish a more balanced assessment of professional production.
                <br /><br />
                The methodology evaluates each player independently for the 2023, 2024, and 2025 NFL regular seasons. To establish a minimum level of participation, players must appear in at least 25% of the scheduled regular-season games, equating to a minimum of five games. This requirement reduces the potential for limited participation and isolated statistical performances to distort the evaluation. Seasons preceding a player's draft year are excluded to ensure that players are evaluated only during applicable seasons.
                <br /><br />
                Individual statistical performances are compared against corresponding NFL positional and seasonal averages. Where comparable per-game benchmarks are available, statistical production is normalized to account for differences in games played, and a statistical shrinkage adjustment is applied to reduce the influence of limited sample sizes. Additional safeguards are incorporated for low-frequency statistics, such as interceptions and receiving touchdowns, to prevent isolated events from disproportionately influencing the overall evaluation. When comparable per-game benchmarks are unavailable, actual season production is evaluated against NFL seasonal averages.
                <br /><br />
                Each statistical category is assigned a performance rating ranging from zero to four points, representing significantly below-average through significantly above-average production. Position-specific weighting factors are then applied to reflect the relative importance of each statistical category. For example, sacks receive greater emphasis when evaluating defensive linemen, total tackles receive greater emphasis for linebackers, and interceptions carry greater significance for defensive backs. Offensive receivers are evaluated primarily on their receiving production and scoring contributions.
                <br /><br />
                The weighted statistical ratings are aggregated into a composite Season Success Score ranging from 0 to 100. A player who satisfies the minimum participation requirement and achieves a composite score of 50 or greater is designated as having a successful season (Yes), while an eligible player scoring below 50 is designated as unsuccessful (No). Players with insufficient participation receive an unsuccessful designation, while missing or non-applicable seasons are identified separately.
                <br /><br />
                Ultimately, the SSF provides a consistent, measurable outcome against which NFL Combine performance metrics can be evaluated. By establishing a standardized definition of professional statistical success, this study can investigate the relationships between pre-draft athletic performance and subsequent NFL production, identifying which Combine metrics demonstrate the strongest associations with successful outcomes at each position.
                <br /><br />
                The SSF is a project-developed comparative performance model, incorporating established statistical principles of normalization, small-sample adjustment, and weighted composite indicator construction (Brown, 2008; OECD/European Union/EC-JRC, 2008). It is intended to measure observable statistical production rather than provide a comprehensive assessment of a player's overall football ability.
            </p>
            <div class="ssf-callout">Success is not measured by a single statistic, but by a player’s collective production relative to the expectations of their position.</div>
            <div class="ssf-flowcharts">
                <figure class="ssf-flowchart-card">
                    <img src="Defensive_SeasonSuccessFactor_FlowChart.webp" alt="Defensive Season Success Factor methodology flowchart for defensive linemen, linebackers, and defensive backs.">
                </figure>
                <figure class="ssf-flowchart-card">
                    <img src="Receiving_SeasonSuccessFactor_FlowChart.webp" alt="Receiver Season Success Factor methodology flowchart for wide receivers and tight ends.">
                </figure>

            </div>
            <div class="ssf-callout" style="text-align: center">Evaluate each season independently. Record score, method and evaluation status</div>
        </section>
        <section aria-labelledby="averages-graphic-title">
            <h2 id="averages-graphic-title">NFL Defensive and Offensive Production Averages</h2>
            <div class="averages-layout">
                <figure class="chart-panel averages-graphic" style="vertical-align: top; padding-top: 15px; margin-top: 15px">
                    <img src="defensive_offensive_averages_matrix_2x2.svg" alt="Two-by-two matrix of NFL defensive and offensive per-player averages by position group for the 2023, 2024, and 2025 seasons.">
                    <figcaption class="flowchart-caption">Source: <a href="https://www.pro-football-reference.com/players/W/WoodCr00/gamelog/2025/" target="_blank" rel="noopener">Pro-Football-Reference</a>.</figcaption>
                </figure>
                <div class="averages-copy">
                    <p class="section-intro">
                        To determine which NFL Combine performance metrics translate into professional success, a standardized baseline of NFL on-field production was established. Using statistical data obtained from Pro Football Reference, average player production was calculated across the 2023, 2024, and 2025 NFL regular seasons. The analysis encompasses five positional groups: defensive linemen, linebackers, defensive backs, wide receivers, and tight ends, with wide receivers and tight ends combined into a single receiving category for this comparative analysis.
                        <br /><br />
                        Defensive players were evaluated across three primary statistical categories: interceptions, sacks, and total tackles. As illustrated in the graphic, statistical production varies considerably depending on positional responsibilities. Defensive linemen consistently recorded the highest average sack totals, while linebackers generated the highest average tackle totals. Defensive backs demonstrated the greatest interception production, reflecting their primary responsibilities in pass coverage. These differences reinforce the importance of establishing position-specific performance benchmarks rather than applying a universal standard across all defensive players.
                        <br /><br />
                        Offensive receiving production was evaluated using total receiving yards and receiving touchdowns. Average receiving yards per player declined from 337.663 in 2023 to 299.817 in 2025, representing an approximate 11.2% decrease. However, average receiving touchdowns remained relatively consistent throughout the three-year period. These year-to-year variations further demonstrate the importance of evaluating players against NFL benchmarks corresponding to their respective seasons.
                        <br /><br />
                        The averages presented in this graphic serve as the statistical foundation for the Season Success Factor (SSF) methodology. By comparing individual player production against season-specific and position-specific NFL averages, a standardized measure of relative performance can be established. These benchmarks allow the study to investigate whether individual NFL Combine metrics are associated with subsequent professional production and identify which measurable athletic attributes scouts should prioritize when evaluating prospects at specific positions.
                    </p>
                </div>
            </div>
        </section>


        <section aria-labelledby="combine-success-transition-title">
            <div class="analysis-transition">
                <h2 id="combine-success-transition-title">From Successful Players to Combine Results</h2>
                <p>Once the Season Success Factor has classified each player-season, those successful players become the outcome group for the next stage of the analysis. Their pre-draft Combine measurements are linked by <code>nfl_id</code> and compared with the measurements of players who did not meet the SSF threshold. The comparison is performed within position so the analysis asks the right scouting question: which athletic attributes are associated with success in this role, rather than which athletes appear strongest overall?</p>
                <p>The resulting position-specific correlations, sample sizes, and direction of association are then reviewed together. This allows the study to identify repeatable trends, distinguish stronger signals from weaker ones, and avoid treating a statistical association as proof of causation. The final outcome is a practical evidence base for determining which Combine results most consistently translate into successful NFL production.</p>
                <div class="analysis-pipeline" aria-label="Four-step analysis pipeline">
                    <article class="analysis-step">
                        <span class="step-number">1</span>
                        <h3>Classify with SSF</h3>
                        <p>Use season-level SSF scores to identify successful and unsuccessful player outcomes.</p>
                    </article>
                    <article class="analysis-step">
                        <span class="step-number">2</span>
                        <h3>Link the Combine</h3>
                        <p>Join Combine measurements to each player outcome using the shared <code>nfl_id</code>.</p>
                    </article>
                    <article class="analysis-step">
                        <span class="step-number">3</span>
                        <h3>Compare by position</h3>
                        <p>Calculate position-specific correlations between athletic measures and SSF success.</p>
                    </article>
                    <article class="analysis-step">
                        <span class="step-number">4</span>
                        <h3>Draw scouting conclusions</h3>
                        <p>Prioritize metrics with the clearest, most consistent association with NFL production.</p>
                    </article>
                </div>
                <div class="analysis-outcome">Outcome: identify which Combine measurements translate into successful players at each position—and which measurements may be overrated.</div>
            </div>
        </section>


        <section>
            <h2>Important findings</h2>
            <p class="section-intro">The revised all-metric comparison identifies the strongest position-specific association by absolute point-biserial correlation against overall_success. Positive values indicate that higher measurements are associated with success; negative values indicate an inverse association.</p>
            <table class="data-table"><thead><tr><th>Position</th><th>Strongest Combine metric by |r|</th><th>Correlation</th><th>Sample Size</th></tr></thead><tbody><tr><td>WR</td><td>3-Cone</td><td>-0.52</td><td>32</td></tr><tr><td>TE</td><td>NGS College Production</td><td>+0.58</td><td>41</td></tr><tr><td>OLB</td><td>40-Yard</td><td>-0.47</td><td>23</td></tr><tr><td>CB</td><td>Vertical</td><td>+0.35</td><td>50</td></tr><tr><td>DT</td><td>Hand Size</td><td>-0.32</td><td>47</td></tr></tbody></table>
        </section>


        <section>
            <h2>NFL Combine Metric Heat Chart</h2>
            <p class="section-intro">WR: 3-Cone (r = -0.52); TE: NGS College Production (r = +0.58); OLB: 40-Yard (r = -0.47); CB: Vertical (r = +0.35); DT: Hand Size (r = -0.32) The values are associations with the project’s overall_success definition, not causal effects.</p>
            <div class="chart-panel heatmap-wrap">
                <svg class="heatmap-svg" viewBox="0 0 1520 421" role="img" aria-label="Revised Combine Metric Associations with Overall Success"><title>Revised Combine Metric Associations with Overall Success</title><desc>Point-biserial correlation with overall_success across all numeric Combine measures. Color scale spans -1 to +1 and is centered at zero because correlations can be positive or negative.</desc><text x="0" y="22" class="svg-title">Revised Combine Metric Associations with Overall Success</text><text x="0" y="46" class="svg-subtitle">Point-biserial correlation with overall_success across all numeric Combine measures. Color scale spans -1 to +1 and is centered at zero because correlations can be positive or negative.</text><text x="170.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="170.5" dy="0">Height (inches)</tspan></text><text x="261.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="261.5" dy="0">Weight (pounds)</tspan></text><text x="352.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="352.5" dy="0">Hand</tspan><tspan x="352.5" dy="14">size (inches)</tspan></text><text x="443.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="443.5" dy="0">Arm</tspan><tspan x="443.5" dy="14">length (inches)</tspan></text><text x="534.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="534.5" dy="0">Wing</tspan><tspan x="534.5" dy="14">span (inches)</tspan></text><text x="625.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="625.5" dy="0">10-yard</tspan><tspan x="625.5" dy="14">split (seconds)</tspan></text><text x="716.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="716.5" dy="0">40-yard</tspan><tspan x="716.5" dy="14">dash (seconds)</tspan></text><text x="807.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="807.5" dy="0">Vertical</tspan><tspan x="807.5" dy="14">jump (inches)</tspan></text><text x="898.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="898.5" dy="0">Broad</tspan><tspan x="898.5" dy="14">jump (inches)</tspan></text><text x="989.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="989.5" dy="0">3-cone</tspan><tspan x="989.5" dy="14">drill (seconds)</tspan></text><text x="1080.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="1080.5" dy="0">Short</tspan><tspan x="1080.5" dy="14">shuttle (seconds)</tspan></text><text x="1171.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="1171.5" dy="0">Bench</tspan><tspan x="1171.5" dy="14">reps (repetitions)</tspan></text><text x="1262.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="1262.5" dy="0">NGS Athleticism</tspan><tspan x="1262.5" dy="14">Score (points)</tspan></text><text x="1353.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="1353.5" dy="0">NGS College</tspan><tspan x="1353.5" dy="14">Production Score (points)</tspan></text><text x="1444.5" y="70" text-anchor="middle" class="svg-axis-label"><tspan x="1444.5" dy="0">NGS Final</tspan><tspan x="1444.5" dy="14">Score (points)</tspan></text><text x="0" y="115" class="svg-row-label">WR</text><rect x="127" y="88" width="87" height="44" rx="5" fill="#e7f0ed" /><text x="170.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">0.03</text><rect x="218" y="88" width="87" height="44" rx="5" fill="#e8f0ee" /><text x="261.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">0.02</text><rect x="309" y="88" width="87" height="44" rx="5" fill="#ecf1ef" /><text x="352.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">-0.01</text><rect x="400" y="88" width="87" height="44" rx="5" fill="#e7efec" /><text x="443.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">0.03</text><rect x="491" y="88" width="87" height="44" rx="5" fill="#ecf1ef" /><text x="534.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">-0.01</text><rect x="582" y="88" width="87" height="44" rx="5" fill="#edf2f0" /><text x="625.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">-0.01</text><rect x="673" y="88" width="87" height="44" rx="5" fill="#e5dcd9" /><text x="716.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">-0.15</text><rect x="764" y="88" width="87" height="44" rx="5" fill="#adcdc2" /><text x="807.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">0.31</text><rect x="855" y="88" width="87" height="44" rx="5" fill="#c8ddd6" /><text x="898.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">0.18</text><rect x="946" y="88" width="87" height="44" rx="5" fill="#d0a59f" /><text x="989.5" y="116" text-anchor="middle" fill="#ffffff" class="svg-value">-0.52</text><rect x="1037" y="88" width="87" height="44" rx="5" fill="#d8bab5" /><text x="1080.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">-0.38</text><rect x="1128" y="88" width="87" height="44" rx="5" fill="#d1e3dd" /><text x="1171.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">0.14</text><rect x="1219" y="88" width="87" height="44" rx="5" fill="#c5dbd3" /><text x="1262.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">0.20</text><rect x="1310" y="88" width="87" height="44" rx="5" fill="#94bfb0" /><text x="1353.5" y="116" text-anchor="middle" fill="#17312a" class="svg-value">0.43</text><rect x="1401" y="88" width="87" height="44" rx="5" fill="#8ebbab" /><text x="1444.5" y="116" text-anchor="middle" fill="#ffffff" class="svg-value">0.46</text><text x="0" y="163" class="svg-row-label">TE</text><rect x="127" y="136" width="87" height="44" rx="5" fill="#e3edea" /><text x="170.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">0.05</text><rect x="218" y="136" width="87" height="44" rx="5" fill="#ebf2f0" /><text x="261.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">0.01</text><rect x="309" y="136" width="87" height="44" rx="5" fill="#ebeeec" /><text x="352.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">-0.03</text><rect x="400" y="136" width="87" height="44" rx="5" fill="#ecefed" /><text x="443.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">-0.03</text><rect x="491" y="136" width="87" height="44" rx="5" fill="#d9e8e3" /><text x="534.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">0.09</text><rect x="582" y="136" width="87" height="44" rx="5" fill="#c4dbd3" /><text x="625.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">0.20</text><rect x="673" y="136" width="87" height="44" rx="5" fill="#e4eeea" /><text x="716.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">0.04</text><rect x="764" y="136" width="87" height="44" rx="5" fill="#e7e3e1" /><text x="807.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">-0.10</text><rect x="855" y="136" width="87" height="44" rx="5" fill="#ebeeec" /><text x="898.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">-0.03</text><rect x="946" y="136" width="87" height="44" rx="5" fill="#e8f0ee" /><text x="989.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">0.02</text><rect x="1037" y="136" width="87" height="44" rx="5" fill="#edf2f0" /><text x="1080.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">-0.01</text><rect x="1128" y="136" width="87" height="44" rx="5" fill="#e8f0ed" /><text x="1171.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">0.03</text><rect x="1219" y="136" width="87" height="44" rx="5" fill="#ecf1ef" /><text x="1262.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">-0.02</text><rect x="1310" y="136" width="87" height="44" rx="5" fill="#75ad99" /><text x="1353.5" y="164" text-anchor="middle" fill="#ffffff" class="svg-value">0.58</text><rect x="1401" y="136" width="87" height="44" rx="5" fill="#94bfb0" /><text x="1444.5" y="164" text-anchor="middle" fill="#17312a" class="svg-value">0.43</text><text x="0" y="211" class="svg-row-label">OLB</text><rect x="127" y="184" width="87" height="44" rx="5" fill="#ecf0ed" /><text x="170.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">-0.02</text><rect x="218" y="184" width="87" height="44" rx="5" fill="#d7e6e1" /><text x="261.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.10</text><rect x="309" y="184" width="87" height="44" rx="5" fill="#b3d1c7" /><text x="352.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.28</text><rect x="400" y="184" width="87" height="44" rx="5" fill="#d0e2dc" /><text x="443.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.14</text><rect x="491" y="184" width="87" height="44" rx="5" fill="#dce9e4" /><text x="534.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.08</text><rect x="582" y="184" width="87" height="44" rx="5" fill="#d9bdb8" /><text x="625.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">-0.36</text><rect x="673" y="184" width="87" height="44" rx="5" fill="#d3aca6" /><text x="716.5" y="212" text-anchor="middle" fill="#ffffff" class="svg-value">-0.47</text><rect x="764" y="184" width="87" height="44" rx="5" fill="#9bc3b5" /><text x="807.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.40</text><rect x="855" y="184" width="87" height="44" rx="5" fill="#9ec4b7" /><text x="898.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.39</text><rect x="946" y="184" width="87" height="44" rx="5" fill="#e4eeea" /><text x="989.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.04</text><rect x="1037" y="184" width="87" height="44" rx="5" fill="#ebf2f0" /><text x="1080.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.01</text><rect x="1128" y="184" width="87" height="44" rx="5" fill="#ecefed" /><text x="1171.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">-0.02</text><rect x="1219" y="184" width="87" height="44" rx="5" fill="#cfe1db" /><text x="1262.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.15</text><rect x="1310" y="184" width="87" height="44" rx="5" fill="#dbe8e4" /><text x="1353.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.09</text><rect x="1401" y="184" width="87" height="44" rx="5" fill="#bfd8cf" /><text x="1444.5" y="212" text-anchor="middle" fill="#17312a" class="svg-value">0.22</text><text x="0" y="259" class="svg-row-label">CB</text><rect x="127" y="232" width="87" height="44" rx="5" fill="#e3d7d4" /><text x="170.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.18</text><rect x="218" y="232" width="87" height="44" rx="5" fill="#ebeeec" /><text x="261.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.03</text><rect x="309" y="232" width="87" height="44" rx="5" fill="#edf3f1" /><text x="352.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.00</text><rect x="400" y="232" width="87" height="44" rx="5" fill="#e5deda" /><text x="443.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.14</text><rect x="491" y="232" width="87" height="44" rx="5" fill="#e7e4e1" /><text x="534.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.10</text><rect x="582" y="232" width="87" height="44" rx="5" fill="#dfccc8" /><text x="625.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.26</text><rect x="673" y="232" width="87" height="44" rx="5" fill="#e1d1ce" /><text x="716.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.22</text><rect x="764" y="232" width="87" height="44" rx="5" fill="#a5c9bc" /><text x="807.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">0.35</text><rect x="855" y="232" width="87" height="44" rx="5" fill="#aecec3" /><text x="898.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">0.31</text><rect x="946" y="232" width="87" height="44" rx="5" fill="#e8e5e2" /><text x="989.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.09</text><rect x="1037" y="232" width="87" height="44" rx="5" fill="#e5ddda" /><text x="1080.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">-0.15</text><rect x="1128" y="232" width="87" height="44" rx="5" fill="#bdd7ce" /><text x="1171.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">0.23</text><rect x="1219" y="232" width="87" height="44" rx="5" fill="#c2dad1" /><text x="1262.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">0.21</text><rect x="1310" y="232" width="87" height="44" rx="5" fill="#bdd7ce" /><text x="1353.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">0.23</text><rect x="1401" y="232" width="87" height="44" rx="5" fill="#accdc1" /><text x="1444.5" y="260" text-anchor="middle" fill="#17312a" class="svg-value">0.31</text><text x="0" y="307" class="svg-row-label">DT</text><rect x="127" y="280" width="87" height="44" rx="5" fill="#e1ece8" /><text x="170.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">0.06</text><rect x="218" y="280" width="87" height="44" rx="5" fill="#e8e5e2" /><text x="261.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">-0.09</text><rect x="309" y="280" width="87" height="44" rx="5" fill="#dbc2be" /><text x="352.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">-0.32</text><rect x="400" y="280" width="87" height="44" rx="5" fill="#ebedeb" /><text x="443.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">-0.04</text><rect x="491" y="280" width="87" height="44" rx="5" fill="#dae8e3" /><text x="534.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">0.09</text><rect x="582" y="280" width="87" height="44" rx="5" fill="#e6e1de" /><text x="625.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">-0.12</text><rect x="673" y="280" width="87" height="44" rx="5" fill="#decac6" /><text x="716.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">-0.27</text><rect x="764" y="280" width="87" height="44" rx="5" fill="#e0ebe7" /><text x="807.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">0.06</text><rect x="855" y="280" width="87" height="44" rx="5" fill="#dfebe7" /><text x="898.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">0.07</text><rect x="946" y="280" width="87" height="44" rx="5" fill="#e6e0dd" /><text x="989.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">-0.12</text><rect x="1037" y="280" width="87" height="44" rx="5" fill="#dfceca" /><text x="1080.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">-0.25</text><rect x="1128" y="280" width="87" height="44" rx="5" fill="#dbe9e4" /><text x="1171.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">0.09</text><rect x="1219" y="280" width="87" height="44" rx="5" fill="#ddeae5" /><text x="1262.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">0.08</text><rect x="1310" y="280" width="87" height="44" rx="5" fill="#b2d0c6" /><text x="1353.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">0.29</text><rect x="1401" y="280" width="87" height="44" rx="5" fill="#bad5cc" /><text x="1444.5" y="308" text-anchor="middle" fill="#17312a" class="svg-value">0.25</text><text x="0" y="371" class="svg-axis-label">Correlation scale</text><rect x="125" y="356" width="68" height="18" rx="3" fill="#b65c52" /><text x="159" y="369" text-anchor="middle" fill="#ffffff" class="svg-legend-value">-1</text><rect x="197" y="356" width="68" height="18" rx="3" fill="#d2a8a2" /><text x="231" y="369" text-anchor="middle" fill="#ffffff" class="svg-legend-value">-0.5</text><rect x="269" y="356" width="68" height="18" rx="3" fill="#edf3f1" /><text x="303" y="369" text-anchor="middle" fill="#17312a" class="svg-legend-value">0</text><rect x="341" y="356" width="68" height="18" rx="3" fill="#86b6a6" /><text x="375" y="369" text-anchor="middle" fill="#ffffff" class="svg-legend-value">0.5</text><rect x="413" y="356" width="68" height="18" rx="3" fill="#1f7a5a" /><text x="447" y="369" text-anchor="middle" fill="#ffffff" class="svg-legend-value">1</text></svg>
            </div>
            <h3 class="average-position-title">Average Position Measurables &amp; Metrics</h3>
            <table class="data-table compact-table"><thead><tr><th>Position</th><th>Height (inches)</th><th>Weight (pounds)</th><th>Hand size (inches)</th><th>Arm length (inches)</th><th>Wing span (inches)</th><th>10-yard split (seconds)</th><th>40-yard dash (seconds)</th><th>Vertical jump (inches)</th><th>Broad jump (inches)</th><th>3-cone drill (seconds)</th><th>Short shuttle (seconds)</th><th>Bench reps (repetitions)</th><th>NGS Athleticism Score (points)</th><th>NGS College Production Score (points)</th><th>NGS Final Score (points)</th></tr></thead><tbody><tr><td>WR</td><td>106</td><td>106</td><td>106</td><td>106</td><td>106</td><td>96</td><td>96</td><td>95</td><td>94</td><td>32</td><td>38</td><td>28</td><td>106</td><td>106</td><td>106</td></tr><tr><td>TE</td><td>42</td><td>42</td><td>42</td><td>42</td><td>42</td><td>34</td><td>34</td><td>35</td><td>35</td><td>18</td><td>19</td><td>11</td><td>42</td><td>41</td><td>41</td></tr><tr><td>OLB</td><td>30</td><td>30</td><td>30</td><td>30</td><td>30</td><td>23</td><td>23</td><td>23</td><td>23</td><td>9</td><td>10</td><td>12</td><td>30</td><td>30</td><td>30</td></tr><tr><td>CB</td><td>60</td><td>60</td><td>60</td><td>60</td><td>60</td><td>52</td><td>52</td><td>50</td><td>45</td><td>14</td><td>20</td><td>18</td><td>60</td><td>60</td><td>60</td></tr><tr><td>DT</td><td>47</td><td>47</td><td>47</td><td>47</td><td>47</td><td>37</td><td>37</td><td>43</td><td>41</td><td>18</td><td>20</td><td>17</td><td>47</td><td>47</td><td>47</td></tr></tbody></table>
        </section>

        <div class="chart-links">Supporting Excel workbooks: <a href="M310_All_Combine_Metrics_Heatmap.xlsx" target="_blank">NFL Combine Metric Heatmap (Rev 1)</a></div>




        <section>
            <h2>Connecting the Dots: From Combine to NFL Success</h2>
            <p class="section-intro">
                Each  scatter plot illustrates the relationship between a position-specific NFL Combine measurement and a player's career starting percentage, calculated using the number of games started relative to the total team games available during their eligible NFL seasons.
                <br /><br />
                To help distinguish player outcomes, <strong>blue points represent players classified as successful</strong>, while <strong>green points represent players classified as unsuccessful</strong>, based on the current <code>overall_success</code> algorithm, which combines post-season awards, exposure-adjusted career starts, and tenure-aware yearly success.
            </p>
            <p class="section-intro">
                These visualizations allow scouts to examine how individual Combine performances relate to NFL starting opportunities, identify potential trends or outliers, and assess whether the statistical associations observed in the analysis are supported by the distribution of player-level data.
                Because career starting percentage is one component of the project's success definition, the plots should be interpreted as supporting visual evidence of the relationship between Combine measurements and playing opportunities, rather than independent proof that a particular measurement predicts NFL success.
            </p>
            <div class="scatter-grid">
                <article class="chart-panel scatter-panel">
                    <svg class="scatter-svg" viewBox="0 0 760 410" role="img" aria-label="WR: 3-Cone is the strongest association with the overall success (r=-0.52)"><title>WR: 3-Cone is the strongest association with the overall success (r=-0.52)</title><desc>Successful players are blue and unsuccessful players are green. The horizontal axis is 3-Cone drill time in seconds and starts at zero. The vertical axis is career games started as a percentage of team games and starts at zero.</desc><text x="0" y="24" class="svg-title">WR: 3-Cone is the strongest association with the overall success (r=-0.52)</text><text x="0" y="45" class="svg-subtitle">Sample size = 32; plotted points = 32</text><line x1="82" y1="338.0" x2="732" y2="338.0" class="grid-line" /><text x="70" y="342.0" text-anchor="end" class="tick-label">0%</text><line x1="82" y1="268.0" x2="732" y2="268.0" class="grid-line" /><text x="70" y="272.0" text-anchor="end" class="tick-label">25%</text><line x1="82" y1="198.0" x2="732" y2="198.0" class="grid-line" /><text x="70" y="202.0" text-anchor="end" class="tick-label">50%</text><line x1="82" y1="128.0" x2="732" y2="128.0" class="grid-line" /><text x="70" y="132.0" text-anchor="end" class="tick-label">75%</text><line x1="82" y1="58.0" x2="732" y2="58.0" class="grid-line" /><text x="70" y="62.0" text-anchor="end" class="tick-label">100%</text><line x1="82.0" y1="58" x2="82.0" y2="338" class="grid-line vertical" /><text x="82.0" y="360" text-anchor="middle" class="tick-label">0.00</text><line x1="244.5" y1="58" x2="244.5" y2="338" class="grid-line vertical" /><text x="244.5" y="360" text-anchor="middle" class="tick-label">1.79</text><line x1="407.0" y1="58" x2="407.0" y2="338" class="grid-line vertical" /><text x="407.0" y="360" text-anchor="middle" class="tick-label">3.58</text><line x1="569.5" y1="58" x2="569.5" y2="338" class="grid-line vertical" /><text x="569.5" y="360" text-anchor="middle" class="tick-label">5.37</text><line x1="732.0" y1="58" x2="732.0" y2="338" class="grid-line vertical" /><text x="732.0" y="360" text-anchor="middle" class="tick-label">7.16</text><line x1="82" y1="338" x2="732" y2="338" class="axis-line" /><line x1="82" y1="58" x2="82" y2="338" class="axis-line" /><text x="407.0" y="380" text-anchor="middle" class="axis-title">3-Cone drill (seconds); axis starts at 0</text><text x="18" y="198.0" transform="rotate(-90 18 198.0)" text-anchor="middle" class="axis-title">Career games started (%); axis starts at 0</text><circle cx="678.4" cy="140.4" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.57 seconds; starting percentage = 70.6%</title></circle><circle cx="684.8" cy="230.9" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.64 seconds; starting percentage = 38.2%</title></circle><circle cx="685.7" cy="206.2" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.65 seconds; starting percentage = 47.1%</title></circle><circle cx="690.2" cy="305.1" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.70 seconds; starting percentage = 11.8%</title></circle><circle cx="694.8" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.75 seconds; starting percentage = 5.9%</title></circle><circle cx="694.8" cy="272.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.75 seconds; starting percentage = 23.5%</title></circle><circle cx="696.6" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.77 seconds; starting percentage = 0.0%</title></circle><circle cx="701.1" cy="255.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.82 seconds; starting percentage = 29.4%</title></circle><circle cx="701.1" cy="173.3" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.82 seconds; starting percentage = 58.8%</title></circle><circle cx="701.1" cy="288.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.82 seconds; starting percentage = 17.6%</title></circle><circle cx="702.9" cy="255.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.84 seconds; starting percentage = 29.4%</title></circle><circle cx="703.9" cy="239.2" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.85 seconds; starting percentage = 35.3%</title></circle><circle cx="703.9" cy="288.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.85 seconds; starting percentage = 17.6%</title></circle><circle cx="706.6" cy="140.4" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.88 seconds; starting percentage = 70.6%</title></circle><circle cx="707.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.89 seconds; starting percentage = 0.0%</title></circle><circle cx="708.4" cy="266.6" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.90 seconds; starting percentage = 25.5%</title></circle><circle cx="708.4" cy="230.9" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.90 seconds; starting percentage = 38.2%</title></circle><circle cx="709.3" cy="288.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.91 seconds; starting percentage = 17.6%</title></circle><circle cx="712.0" cy="222.7" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 3-Cone drill = 6.94 seconds; starting percentage = 41.2%</title></circle><circle cx="713.8" cy="327.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.96 seconds; starting percentage = 3.9%</title></circle><circle cx="714.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.97 seconds; starting percentage = 0.0%</title></circle><circle cx="714.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.97 seconds; starting percentage = 0.0%</title></circle><circle cx="715.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.98 seconds; starting percentage = 0.0%</title></circle><circle cx="715.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.98 seconds; starting percentage = 0.0%</title></circle><circle cx="716.6" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 6.99 seconds; starting percentage = 0.0%</title></circle><circle cx="717.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 7.00 seconds; starting percentage = 0.0%</title></circle><circle cx="718.4" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 7.01 seconds; starting percentage = 0.0%</title></circle><circle cx="719.3" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 7.02 seconds; starting percentage = 0.0%</title></circle><circle cx="719.3" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 7.02 seconds; starting percentage = 0.0%</title></circle><circle cx="726.6" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 7.10 seconds; starting percentage = 0.0%</title></circle><circle cx="731.1" cy="332.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 7.15 seconds; starting percentage = 2.0%</title></circle><circle cx="732.0" cy="329.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 3-Cone drill = 7.16 seconds; starting percentage = 2.9%</title></circle><circle cx="530" cy="394" r="5" fill="#3b82f6" /><text x="542" y="398" class="svg-legend-label">Successful players</text><circle cx="668" cy="394" r="5" fill="#5bb77a" /><text x="680" y="398" class="svg-legend-label">Unsuccessful players</text></svg>
                    <p class="chart-note">The x-axis starts at zero and uses 3-Cone drill time (seconds). The y-axis starts at 0% and uses career games started divided by team games. Color indicates the current overall_success classification.</p>
                </article>
                <article class="chart-panel scatter-panel">
                    <svg class="scatter-svg" viewBox="0 0 760 410" role="img" aria-label="TE: NGS College Production is the strongest association with the overall success (r=+0.58)"><title>TE: NGS College Production is the strongest association with the overall success (r=+0.58)</title><desc>Successful players are blue and unsuccessful players are green. The horizontal axis is NGS College Production Score and starts at zero. The vertical axis is career games started as a percentage of team games and starts at zero.</desc><text x="0" y="24" class="svg-title">TE: NGS College Production is the strongest association with the overall success (r=+0.58)</text><text x="0" y="45" class="svg-subtitle">Sample size = 41; plotted points = 41</text><line x1="82" y1="338.0" x2="732" y2="338.0" class="grid-line" /><text x="70" y="342.0" text-anchor="end" class="tick-label">0%</text><line x1="82" y1="268.0" x2="732" y2="268.0" class="grid-line" /><text x="70" y="272.0" text-anchor="end" class="tick-label">25%</text><line x1="82" y1="198.0" x2="732" y2="198.0" class="grid-line" /><text x="70" y="202.0" text-anchor="end" class="tick-label">50%</text><line x1="82" y1="128.0" x2="732" y2="128.0" class="grid-line" /><text x="70" y="132.0" text-anchor="end" class="tick-label">75%</text><line x1="82" y1="58.0" x2="732" y2="58.0" class="grid-line" /><text x="70" y="62.0" text-anchor="end" class="tick-label">100%</text><line x1="82.0" y1="58" x2="82.0" y2="338" class="grid-line vertical" /><text x="82.0" y="360" text-anchor="middle" class="tick-label">0.0</text><line x1="244.5" y1="58" x2="244.5" y2="338" class="grid-line vertical" /><text x="244.5" y="360" text-anchor="middle" class="tick-label">20.8</text><line x1="407.0" y1="58" x2="407.0" y2="338" class="grid-line vertical" /><text x="407.0" y="360" text-anchor="middle" class="tick-label">41.5</text><line x1="569.5" y1="58" x2="569.5" y2="338" class="grid-line vertical" /><text x="569.5" y="360" text-anchor="middle" class="tick-label">62.2</text><line x1="732.0" y1="58" x2="732.0" y2="338" class="grid-line vertical" /><text x="732.0" y="360" text-anchor="middle" class="tick-label">83.0</text><line x1="82" y1="338" x2="732" y2="338" class="axis-line" /><line x1="82" y1="58" x2="82" y2="338" class="axis-line" /><text x="407.0" y="380" text-anchor="middle" class="axis-title">NGS College Production Score (points); axis starts at 0</text><text x="18" y="198.0" transform="rotate(-90 18 198.0)" text-anchor="middle" class="axis-title">Career games started (%); axis starts at 0</text><circle cx="489.2" cy="332.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 52; starting percentage = 2.0%</title></circle><circle cx="520.6" cy="305.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 56; starting percentage = 11.8%</title></circle><circle cx="528.4" cy="239.2" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 57; starting percentage = 35.3%</title></circle><circle cx="536.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 58; starting percentage = 0.0%</title></circle><circle cx="536.2" cy="305.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 58; starting percentage = 11.8%</title></circle><circle cx="544.0" cy="239.2" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 59; starting percentage = 35.3%</title></circle><circle cx="544.0" cy="296.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 59; starting percentage = 14.7%</title></circle><circle cx="559.7" cy="178.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 61; starting percentage = 56.9%</title></circle><circle cx="567.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 62; starting percentage = 0.0%</title></circle><circle cx="567.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 62; starting percentage = 0.0%</title></circle><circle cx="575.4" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 63; starting percentage = 0.0%</title></circle><circle cx="575.4" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 63; starting percentage = 0.0%</title></circle><circle cx="583.2" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 64; starting percentage = 5.9%</title></circle><circle cx="583.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 64; starting percentage = 0.0%</title></circle><circle cx="591.0" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 65; starting percentage = 0.0%</title></circle><circle cx="591.0" cy="206.2" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 65; starting percentage = 47.1%</title></circle><circle cx="598.9" cy="148.6" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; NGS College Production Score = 66; starting percentage = 67.6%</title></circle><circle cx="598.9" cy="173.3" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 66; starting percentage = 58.8%</title></circle><circle cx="606.7" cy="206.2" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 67; starting percentage = 47.1%</title></circle><circle cx="606.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 67; starting percentage = 0.0%</title></circle><circle cx="606.7" cy="123.9" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; NGS College Production Score = 67; starting percentage = 76.5%</title></circle><circle cx="606.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 67; starting percentage = 0.0%</title></circle><circle cx="614.5" cy="327.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 68; starting percentage = 3.9%</title></circle><circle cx="614.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 68; starting percentage = 0.0%</title></circle><circle cx="622.4" cy="294.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 69; starting percentage = 15.7%</title></circle><circle cx="622.4" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 69; starting percentage = 0.0%</title></circle><circle cx="622.4" cy="288.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 69; starting percentage = 17.6%</title></circle><circle cx="630.2" cy="239.2" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 70; starting percentage = 35.3%</title></circle><circle cx="638.0" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 71; starting percentage = 0.0%</title></circle><circle cx="653.7" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 73; starting percentage = 5.9%</title></circle><circle cx="653.7" cy="296.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 73; starting percentage = 14.7%</title></circle><circle cx="653.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 73; starting percentage = 0.0%</title></circle><circle cx="653.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 73; starting percentage = 0.0%</title></circle><circle cx="669.3" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 75; starting percentage = 0.0%</title></circle><circle cx="677.2" cy="222.7" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; NGS College Production Score = 76; starting percentage = 41.2%</title></circle><circle cx="685.0" cy="156.8" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; NGS College Production Score = 77; starting percentage = 64.7%</title></circle><circle cx="700.7" cy="230.9" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; NGS College Production Score = 79; starting percentage = 38.2%</title></circle><circle cx="700.7" cy="173.3" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; NGS College Production Score = 79; starting percentage = 58.8%</title></circle><circle cx="724.2" cy="156.8" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; NGS College Production Score = 82; starting percentage = 64.7%</title></circle><circle cx="732.0" cy="162.3" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; NGS College Production Score = 83; starting percentage = 62.7%</title></circle><circle cx="732.0" cy="123.9" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; NGS College Production Score = 83; starting percentage = 76.5%</title></circle><circle cx="530" cy="394" r="5" fill="#3b82f6" /><text x="542" y="398" class="svg-legend-label">Successful players</text><circle cx="668" cy="394" r="5" fill="#5bb77a" /><text x="680" y="398" class="svg-legend-label">Unsuccessful players</text></svg>
                    <p class="chart-note">The x-axis starts at zero and uses NGS College Production Score (points). The y-axis starts at 0% and uses career games started divided by team games. Color indicates the current overall_success classification.</p>
                </article>
                <article class="chart-panel scatter-panel">
                    <svg class="scatter-svg" viewBox="0 0 760 410" role="img" aria-label="OLB: 40-yard dash is the strongest association with the overall success (r=-0.47)"><title>OLB: 40-yard dash is the strongest association with the overall success (r=-0.47)</title><desc>Successful players are blue and unsuccessful players are green. The horizontal axis is 40-yard dash time in seconds and starts at zero. The vertical axis is career games started as a percentage of team games and starts at zero.</desc><text x="0" y="24" class="svg-title">OLB: 40-yard dash is the strongest association with the overall success (r=-0.47)</text><text x="0" y="45" class="svg-subtitle">Sample size = 23; plotted points = 23</text><line x1="82" y1="338.0" x2="732" y2="338.0" class="grid-line" /><text x="70" y="342.0" text-anchor="end" class="tick-label">0%</text><line x1="82" y1="268.0" x2="732" y2="268.0" class="grid-line" /><text x="70" y="272.0" text-anchor="end" class="tick-label">25%</text><line x1="82" y1="198.0" x2="732" y2="198.0" class="grid-line" /><text x="70" y="202.0" text-anchor="end" class="tick-label">50%</text><line x1="82" y1="128.0" x2="732" y2="128.0" class="grid-line" /><text x="70" y="132.0" text-anchor="end" class="tick-label">75%</text><line x1="82" y1="58.0" x2="732" y2="58.0" class="grid-line" /><text x="70" y="62.0" text-anchor="end" class="tick-label">100%</text><line x1="82.0" y1="58" x2="82.0" y2="338" class="grid-line vertical" /><text x="82.0" y="360" text-anchor="middle" class="tick-label">0.00</text><line x1="244.5" y1="58" x2="244.5" y2="338" class="grid-line vertical" /><text x="244.5" y="360" text-anchor="middle" class="tick-label">1.20</text><line x1="407.0" y1="58" x2="407.0" y2="338" class="grid-line vertical" /><text x="407.0" y="360" text-anchor="middle" class="tick-label">2.40</text><line x1="569.5" y1="58" x2="569.5" y2="338" class="grid-line vertical" /><text x="569.5" y="360" text-anchor="middle" class="tick-label">3.61</text><line x1="732.0" y1="58" x2="732.0" y2="338" class="grid-line vertical" /><text x="732.0" y="360" text-anchor="middle" class="tick-label">4.81</text><line x1="82" y1="338" x2="732" y2="338" class="axis-line" /><line x1="82" y1="58" x2="82" y2="338" class="axis-line" /><text x="407.0" y="380" text-anchor="middle" class="axis-title">40-yard dash (seconds); axis starts at 0</text><text x="18" y="198.0" transform="rotate(-90 18 198.0)" text-anchor="middle" class="axis-title">Career games started (%); axis starts at 0</text><circle cx="680.6" cy="69.0" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 40-yard dash = 4.43 seconds; starting percentage = 96.1%</title></circle><circle cx="686.1" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.47 seconds; starting percentage = 5.9%</title></circle><circle cx="687.4" cy="305.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.48 seconds; starting percentage = 11.8%</title></circle><circle cx="691.5" cy="112.9" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 40-yard dash = 4.51 seconds; starting percentage = 80.4%</title></circle><circle cx="699.6" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.57 seconds; starting percentage = 0.0%</title></circle><circle cx="699.6" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.57 seconds; starting percentage = 0.0%</title></circle><circle cx="700.9" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.58 seconds; starting percentage = 0.0%</title></circle><circle cx="700.9" cy="66.2" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 40-yard dash = 4.58 seconds; starting percentage = 97.1%</title></circle><circle cx="709.0" cy="255.6" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; 40-yard dash = 4.64 seconds; starting percentage = 29.4%</title></circle><circle cx="711.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.66 seconds; starting percentage = 0.0%</title></circle><circle cx="711.7" cy="255.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.66 seconds; starting percentage = 29.4%</title></circle><circle cx="711.7" cy="329.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.66 seconds; starting percentage = 2.9%</title></circle><circle cx="713.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.67 seconds; starting percentage = 0.0%</title></circle><circle cx="715.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.69 seconds; starting percentage = 0.0%</title></circle><circle cx="715.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.69 seconds; starting percentage = 0.0%</title></circle><circle cx="715.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.69 seconds; starting percentage = 0.0%</title></circle><circle cx="717.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.70 seconds; starting percentage = 0.0%</title></circle><circle cx="719.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.72 seconds; starting percentage = 0.0%</title></circle><circle cx="719.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.72 seconds; starting percentage = 0.0%</title></circle><circle cx="721.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.73 seconds; starting percentage = 0.0%</title></circle><circle cx="721.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.73 seconds; starting percentage = 0.0%</title></circle><circle cx="727.9" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.78 seconds; starting percentage = 0.0%</title></circle><circle cx="732.0" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; 40-yard dash = 4.81 seconds; starting percentage = 0.0%</title></circle><circle cx="530" cy="394" r="5" fill="#3b82f6" /><text x="542" y="398" class="svg-legend-label">Successful players</text><circle cx="668" cy="394" r="5" fill="#5bb77a" /><text x="680" y="398" class="svg-legend-label">Unsuccessful players</text></svg>
                    <p class="chart-note">The x-axis starts at zero and uses 40-yard dash time (seconds). The y-axis starts at 0% and uses career games started divided by team games. Color indicates the current overall_success classification.</p>
                </article>
                <article class="chart-panel scatter-panel">
                    <svg class="scatter-svg" viewBox="0 0 760 410" role="img" aria-label="CB: Vertical is the strongest association with the overall success (r=+0.35)"><title>CB: Vertical is the strongest association with the overall success (r=+0.35)</title><desc>Successful players are blue and unsuccessful players are green. The horizontal axis is Vertical Jump in inches and starts at zero. The vertical axis is career games started as a percentage of team games and starts at zero.</desc><text x="0" y="24" class="svg-title">CB: Vertical is the strongest association with the overall success (r=+0.35)</text><text x="0" y="45" class="svg-subtitle">Sample size = 50; plotted points = 50</text><line x1="82" y1="338.0" x2="732" y2="338.0" class="grid-line" /><text x="70" y="342.0" text-anchor="end" class="tick-label">0%</text><line x1="82" y1="268.0" x2="732" y2="268.0" class="grid-line" /><text x="70" y="272.0" text-anchor="end" class="tick-label">25%</text><line x1="82" y1="198.0" x2="732" y2="198.0" class="grid-line" /><text x="70" y="202.0" text-anchor="end" class="tick-label">50%</text><line x1="82" y1="128.0" x2="732" y2="128.0" class="grid-line" /><text x="70" y="132.0" text-anchor="end" class="tick-label">75%</text><line x1="82" y1="58.0" x2="732" y2="58.0" class="grid-line" /><text x="70" y="62.0" text-anchor="end" class="tick-label">100%</text><line x1="82.0" y1="58" x2="82.0" y2="338" class="grid-line vertical" /><text x="82.0" y="360" text-anchor="middle" class="tick-label">0.0</text><line x1="244.5" y1="58" x2="244.5" y2="338" class="grid-line vertical" /><text x="244.5" y="360" text-anchor="middle" class="tick-label">10.6</text><line x1="407.0" y1="58" x2="407.0" y2="338" class="grid-line vertical" /><text x="407.0" y="360" text-anchor="middle" class="tick-label">21.2</text><line x1="569.5" y1="58" x2="569.5" y2="338" class="grid-line vertical" /><text x="569.5" y="360" text-anchor="middle" class="tick-label">31.9</text><line x1="732.0" y1="58" x2="732.0" y2="338" class="grid-line vertical" /><text x="732.0" y="360" text-anchor="middle" class="tick-label">42.5</text><line x1="82" y1="338" x2="732" y2="338" class="axis-line" /><line x1="82" y1="58" x2="82" y2="338" class="axis-line" /><text x="407.0" y="380" text-anchor="middle" class="axis-title">Vertical jump (inches); axis starts at 0</text><text x="18" y="198.0" transform="rotate(-90 18 198.0)" text-anchor="middle" class="axis-title">Career games started (%); axis starts at 0</text><circle cx="533.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 29.5 inches; starting percentage = 0.0%</title></circle><circle cx="548.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 30.5 inches; starting percentage = 0.0%</title></circle><circle cx="563.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 31.5 inches; starting percentage = 0.0%</title></circle><circle cx="571.4" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 32.0 inches; starting percentage = 0.0%</title></circle><circle cx="579.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 32.5 inches; starting percentage = 0.0%</title></circle><circle cx="579.1" cy="206.2" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 32.5 inches; starting percentage = 47.1%</title></circle><circle cx="586.7" cy="299.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 33.0 inches; starting percentage = 13.7%</title></circle><circle cx="586.7" cy="305.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 33.0 inches; starting percentage = 11.8%</title></circle><circle cx="594.4" cy="294.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 33.5 inches; starting percentage = 15.7%</title></circle><circle cx="594.4" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 33.5 inches; starting percentage = 0.0%</title></circle><circle cx="594.4" cy="313.3" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 33.5 inches; starting percentage = 8.8%</title></circle><circle cx="594.4" cy="255.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 33.5 inches; starting percentage = 29.4%</title></circle><circle cx="602.0" cy="272.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 34.0 inches; starting percentage = 23.5%</title></circle><circle cx="602.0" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 34.0 inches; starting percentage = 0.0%</title></circle><circle cx="609.6" cy="288.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 34.5 inches; starting percentage = 17.6%</title></circle><circle cx="609.6" cy="313.3" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 34.5 inches; starting percentage = 8.8%</title></circle><circle cx="609.6" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 34.5 inches; starting percentage = 0.0%</title></circle><circle cx="609.6" cy="255.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 34.5 inches; starting percentage = 29.4%</title></circle><circle cx="609.6" cy="329.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 34.5 inches; starting percentage = 2.9%</title></circle><circle cx="617.3" cy="310.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 35.0 inches; starting percentage = 9.8%</title></circle><circle cx="617.3" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 35.0 inches; starting percentage = 0.0%</title></circle><circle cx="624.9" cy="296.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 35.5 inches; starting percentage = 14.7%</title></circle><circle cx="624.9" cy="321.5" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 35.5 inches; starting percentage = 5.9%</title></circle><circle cx="632.6" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 36.0 inches; starting percentage = 5.9%</title></circle><circle cx="640.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 36.5 inches; starting percentage = 0.0%</title></circle><circle cx="640.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 36.5 inches; starting percentage = 0.0%</title></circle><circle cx="640.2" cy="173.3" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 36.5 inches; starting percentage = 58.8%</title></circle><circle cx="647.9" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 37.0 inches; starting percentage = 0.0%</title></circle><circle cx="647.9" cy="156.8" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 37.0 inches; starting percentage = 64.7%</title></circle><circle cx="655.5" cy="165.1" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 37.5 inches; starting percentage = 61.8%</title></circle><circle cx="655.5" cy="272.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 37.5 inches; starting percentage = 23.5%</title></circle><circle cx="663.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 38.0 inches; starting percentage = 0.0%</title></circle><circle cx="663.2" cy="178.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 38.0 inches; starting percentage = 56.9%</title></circle><circle cx="663.2" cy="74.5" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 38.0 inches; starting percentage = 94.1%</title></circle><circle cx="670.8" cy="118.4" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 38.5 inches; starting percentage = 78.4%</title></circle><circle cx="670.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 38.5 inches; starting percentage = 0.0%</title></circle><circle cx="670.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 38.5 inches; starting percentage = 0.0%</title></circle><circle cx="678.5" cy="167.8" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 39.0 inches; starting percentage = 60.8%</title></circle><circle cx="686.1" cy="280.4" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 39.5 inches; starting percentage = 20.6%</title></circle><circle cx="686.1" cy="239.2" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 39.5 inches; starting percentage = 35.3%</title></circle><circle cx="686.1" cy="288.6" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 39.5 inches; starting percentage = 17.6%</title></circle><circle cx="693.8" cy="90.9" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 40.0 inches; starting percentage = 88.2%</title></circle><circle cx="701.4" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 40.5 inches; starting percentage = 5.9%</title></circle><circle cx="701.4" cy="329.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 40.5 inches; starting percentage = 2.9%</title></circle><circle cx="701.4" cy="247.4" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 40.5 inches; starting percentage = 32.4%</title></circle><circle cx="716.7" cy="277.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 41.5 inches; starting percentage = 21.6%</title></circle><circle cx="724.4" cy="145.8" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 42.0 inches; starting percentage = 68.6%</title></circle><circle cx="724.4" cy="222.7" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Vertical Jump = 42.0 inches; starting percentage = 41.2%</title></circle><circle cx="732.0" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 42.5 inches; starting percentage = 0.0%</title></circle><circle cx="732.0" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Vertical Jump = 42.5 inches; starting percentage = 0.0%</title></circle><circle cx="530" cy="394" r="5" fill="#3b82f6" /><text x="542" y="398" class="svg-legend-label">Successful players</text><circle cx="668" cy="394" r="5" fill="#5bb77a" /><text x="680" y="398" class="svg-legend-label">Unsuccessful players</text></svg>
                    <p class="chart-note">The x-axis starts at zero and uses Vertical Jump (inches). The y-axis starts at 0% and uses career games started divided by team games. Color indicates the current overall_success classification.</p>
                </article>
                <article class="chart-panel scatter-panel">
                    <svg class="scatter-svg" viewBox="0 0 760 410" role="img" aria-label="DT: Hand Size is the strongest association with the overall success (r=-0.32)"><title>DT: Hand Size is the strongest association with the overall success (r=-0.32)</title><desc>Successful players are blue and unsuccessful players are green. The horizontal axis is Hand Size in inches and starts at zero. The vertical axis is career games started as a percentage of team games and starts at zero.</desc><text x="0" y="24" class="svg-title">DT: Hand Size is the strongest association with the overall success (r=-0.32)</text><text x="0" y="45" class="svg-subtitle">Sample size = 47; plotted points = 47</text><line x1="82" y1="338.0" x2="732" y2="338.0" class="grid-line" /><text x="70" y="342.0" text-anchor="end" class="tick-label">0%</text><line x1="82" y1="268.0" x2="732" y2="268.0" class="grid-line" /><text x="70" y="272.0" text-anchor="end" class="tick-label">25%</text><line x1="82" y1="198.0" x2="732" y2="198.0" class="grid-line" /><text x="70" y="202.0" text-anchor="end" class="tick-label">50%</text><line x1="82" y1="128.0" x2="732" y2="128.0" class="grid-line" /><text x="70" y="132.0" text-anchor="end" class="tick-label">75%</text><line x1="82" y1="58.0" x2="732" y2="58.0" class="grid-line" /><text x="70" y="62.0" text-anchor="end" class="tick-label">100%</text><line x1="82.0" y1="58" x2="82.0" y2="338" class="grid-line vertical" /><text x="82.0" y="360" text-anchor="middle" class="tick-label">0.00</text><line x1="244.5" y1="58" x2="244.5" y2="338" class="grid-line vertical" /><text x="244.5" y="360" text-anchor="middle" class="tick-label">2.66</text><line x1="407.0" y1="58" x2="407.0" y2="338" class="grid-line vertical" /><text x="407.0" y="360" text-anchor="middle" class="tick-label">5.31</text><line x1="569.5" y1="58" x2="569.5" y2="338" class="grid-line vertical" /><text x="569.5" y="360" text-anchor="middle" class="tick-label">7.97</text><line x1="732.0" y1="58" x2="732.0" y2="338" class="grid-line vertical" /><text x="732.0" y="360" text-anchor="middle" class="tick-label">10.62</text><line x1="82" y1="338" x2="732" y2="338" class="axis-line" /><line x1="82" y1="58" x2="82" y2="338" class="axis-line" /><text x="407.0" y="380" text-anchor="middle" class="axis-title">Hand size (inches); axis starts at 0</text><text x="18" y="198.0" transform="rotate(-90 18 198.0)" text-anchor="middle" class="axis-title">Career games started (%); axis starts at 0</text><circle cx="602.0" cy="280.4" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Hand Size = 8.50 inches; starting percentage = 20.6%</title></circle><circle cx="632.6" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.00 inches; starting percentage = 0.0%</title></circle><circle cx="632.6" cy="338.0" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Hand Size = 9.00 inches; starting percentage = 0.0%</title></circle><circle cx="647.9" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.25 inches; starting percentage = 0.0%</title></circle><circle cx="655.5" cy="272.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.38 inches; starting percentage = 23.5%</title></circle><circle cx="655.5" cy="263.9" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Hand Size = 9.38 inches; starting percentage = 26.5%</title></circle><circle cx="663.2" cy="156.8" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Hand Size = 9.50 inches; starting percentage = 64.7%</title></circle><circle cx="663.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.50 inches; starting percentage = 0.0%</title></circle><circle cx="663.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.50 inches; starting percentage = 0.0%</title></circle><circle cx="663.2" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.50 inches; starting percentage = 0.0%</title></circle><circle cx="670.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.62 inches; starting percentage = 0.0%</title></circle><circle cx="670.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.62 inches; starting percentage = 0.0%</title></circle><circle cx="670.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.62 inches; starting percentage = 0.0%</title></circle><circle cx="678.5" cy="118.4" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Hand Size = 9.75 inches; starting percentage = 78.4%</title></circle><circle cx="678.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.75 inches; starting percentage = 0.0%</title></circle><circle cx="678.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.75 inches; starting percentage = 0.0%</title></circle><circle cx="678.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.75 inches; starting percentage = 0.0%</title></circle><circle cx="678.5" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.75 inches; starting percentage = 0.0%</title></circle><circle cx="678.5" cy="74.5" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Hand Size = 9.75 inches; starting percentage = 94.1%</title></circle><circle cx="686.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.88 inches; starting percentage = 0.0%</title></circle><circle cx="686.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 9.88 inches; starting percentage = 0.0%</title></circle><circle cx="693.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.00 inches; starting percentage = 0.0%</title></circle><circle cx="693.8" cy="329.8" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.00 inches; starting percentage = 2.9%</title></circle><circle cx="693.8" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.00 inches; starting percentage = 5.9%</title></circle><circle cx="693.8" cy="305.1" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.00 inches; starting percentage = 11.8%</title></circle><circle cx="693.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.00 inches; starting percentage = 0.0%</title></circle><circle cx="693.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.00 inches; starting percentage = 0.0%</title></circle><circle cx="693.8" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.00 inches; starting percentage = 0.0%</title></circle><circle cx="701.4" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.12 inches; starting percentage = 0.0%</title></circle><circle cx="709.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 0.0%</title></circle><circle cx="709.1" cy="313.3" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 8.8%</title></circle><circle cx="709.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 0.0%</title></circle><circle cx="709.1" cy="123.9" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Hand Size = 10.25 inches; starting percentage = 76.5%</title></circle><circle cx="709.1" cy="173.3" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 58.8%</title></circle><circle cx="709.1" cy="288.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 17.6%</title></circle><circle cx="709.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 0.0%</title></circle><circle cx="709.1" cy="288.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 17.6%</title></circle><circle cx="709.1" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 5.9%</title></circle><circle cx="709.1" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.25 inches; starting percentage = 0.0%</title></circle><circle cx="716.7" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.38 inches; starting percentage = 5.9%</title></circle><circle cx="716.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.38 inches; starting percentage = 0.0%</title></circle><circle cx="716.7" cy="321.5" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.38 inches; starting percentage = 5.9%</title></circle><circle cx="716.7" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.38 inches; starting percentage = 0.0%</title></circle><circle cx="724.4" cy="299.6" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.50 inches; starting percentage = 13.7%</title></circle><circle cx="724.4" cy="338.0" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.50 inches; starting percentage = 0.0%</title></circle><circle cx="732.0" cy="239.2" r="4.7" fill="#5bb77a" opacity="0.88"><title>Unsuccessful; Hand Size = 10.62 inches; starting percentage = 35.3%</title></circle><circle cx="732.0" cy="74.5" r="4.7" fill="#3b82f6" opacity="0.88"><title>Successful; Hand Size = 10.62 inches; starting percentage = 94.1%</title></circle><circle cx="530" cy="394" r="5" fill="#3b82f6" /><text x="542" y="398" class="svg-legend-label">Successful players</text><circle cx="668" cy="394" r="5" fill="#5bb77a" /><text x="680" y="398" class="svg-legend-label">Unsuccessful players</text></svg>
                    <p class="chart-note">The x-axis starts at zero and uses Hand Size (inches). The y-axis starts at 0% and uses career games started divided by team games. Color indicates the current overall_success classification.</p>
                </article>
                <article class="chart-panel scatter-panel">
                   
                    <p class="chart-note"></p>
                </article>
            </div>
            <div class="chart-links">Supporting Excel workbooks: <a href="M310_Position_Scatterplots.xlsx" target="_blank">Position Scatter Plots (updated)</a></div>

        </section>


        <section>
            <div class="recommendation">
                <h2>Recommendations for NFL Scouts</h2>
                <div class="rec-hero">
                    <div>
                        <span class="rec-kicker">Scout conclusion</span>
                        <strong>Use position-specific Combine signals to focus evaluation—not to make the decision alone.</strong>
                    </div>
                    <div class="rec-signal"><span>Study scope</span><b>5 positions · 3 seasons</b></div>
                </div>
                <p>Based on the revised all-metric analysis, scouts should use position-specific Combine signals as screening inputs: <strong>3-Cone for WR</strong>, <strong>NGS College Production for TE</strong>, <strong>40-Yard Dash for OLB</strong>, <strong>Vertical Jump for CB</strong>, and <strong>Hand Size for DT</strong>. These were the strongest absolute associations with overall_success in the recalculated dataset.</p>
                <p>The practical recommendation is to use these results as a screening and conversation tool. For metrics with negative correlations, lower times or measurements aligned with higher success in this sample. These signals should prioritize film review and deeper player research, not replace evaluation of technique, football intelligence, motor, injury history, competition level, or scheme fit.</p>

                <div class="rec-grid" aria-label="Position-specific scouting recommendations"><article class="rec-card"><h3>3-Cone</h3><span class="rec-metric">WR = -0.52</span><p>Lower values aligned with success in this sample. Complete-case sample size: 32.</p></article><article class="rec-card"><h3>NGS College Production</h3><span class="rec-metric">TE = +0.58</span><p>Higher values aligned with success in this sample. Complete-case sample size: 41.</p></article><article class="rec-card"><h3>40-Yard</h3><span class="rec-metric">OLB = -0.47</span><p>Lower values aligned with success in this sample. Complete-case sample size: 23.</p></article><article class="rec-card"><h3>Vertical</h3><span class="rec-metric">CB = +0.35</span><p>Higher values aligned with success in this sample. Complete-case sample size: 50.</p></article><article class="rec-card"><h3>Hand Size</h3><span class="rec-metric">DT = -0.32</span><p>Lower values aligned with success in this sample. Complete-case sample size: 47.</p></article></div>

                <div class="association-chart" aria-label="Strongest position-specific Combine associations">
                    <h3>Strongest observed associations with successful outcomes</h3>
                    <div class="association-row"><span>TE · NGS College Production</span><div class="association-track"><div class="association-fill" style="--bar: 58%;"></div></div><span class="association-value">+0.58</span></div>
                    <div class="association-row"><span>WR · 3-Cone</span><div class="association-track"><div class="association-fill" style="--bar: 52%;"></div></div><span class="association-value">-0.52</span></div>
                    <div class="association-row"><span>OLB · 40-Yard</span><div class="association-track"><div class="association-fill" style="--bar: 47%;"></div></div><span class="association-value">-0.47</span></div>
                    <div class="association-row"><span>CB · Vertical</span><div class="association-track"><div class="association-fill" style="--bar: 35%;"></div></div><span class="association-value">+0.35</span></div>
                    <div class="association-row"><span>DT · Hand Size</span><div class="association-track"><div class="association-fill" style="--bar: 32%;"></div></div><span class="association-value">-0.32</span></div>
                </div>

                <div class="rec-actions">
                    <article class="rec-action"><h3>Screen</h3><p>Use the position’s leading metric to identify prospects who merit additional attention.</p></article>
                    <article class="rec-action"><h3>Validate</h3><p>Confirm the signal with film, athletic context, role, scheme, and medical information.</p></article>
                    <article class="rec-action"><h3>Decide</h3><p>Combine the evidence into a complete scouting judgment rather than a single-score decision.</p></article>
                </div>

                <div class="rec-caution"><strong>Important guardrail:</strong> these are position-specific statistical associations, not causal guarantees. Several leading metrics have smaller complete-case samples, especially 3-Cone, Short Shuttle, and Bench Reps. All findings should be tested against additional seasons and larger player populations.</div>
            </div>
        </section>
        <section>
            <h2>Method and limitation</h2>
            <div class="method">
                <div class="method-block">
                    <h3>Defining NFL Player Success</h3>
                    <p>
                        For this study, a player is classified as <strong>successful (<code>overall_success = YES</code>)</strong> if they meet at least one of three criteria: <i>Earning an All-Pro or Pro Bowl selection, starting more than 60% of their eligible team's regular-season games, or meeting the season-based success requirements established for their NFL tenure.</i><br /><br />
                        <ol>
                            <li><b>Professional Recognition: </b>The player has earned at least one NFL First-Team All-Pro, Second-Team All-Pro, or Pro Bowl selection. This criterion recognizes players whose professional performance has resulted in individual honors at the NFL level.<br /><br /></li>
                            <li>
                                <b>Starting-Role Attainment:</b> The player's career games started must exceed 60% of their  possible regular-season games. This criterion accounts for differences in NFL tenure and recognizes a player's ability to establish and maintain a
                                consistent starting role. <br />

                                <ul>
                                    <li><strong>2023 entrants:</strong> 51 possible regular-season games across three seasons.</li>
                                    <li><strong>2024 entrants:</strong> 34 possible regular-season games across two seasons.</li>
                                    <li><strong>2025 entrants:</strong> 17 possible regular-season games across one season.</li>
                                </ul>
                                <br />
                                <i>For undrafted players, eligibility begins with their first recorded NFL season in the dataset.</i>
                                <br /><br />
                            </li>
                            <li><b>Season Success Factor (SSF) methodology: </b>The player must demonstrate successful on-field statistical production, as determined by the position-specific SSF methodology. <br/><br />
                                <ul>
                                    <li><b>Three eligible seasons:</b> at least 2 of 3 yearly success flags are TRUE
                                    <li><b>Two eligible seasons:</b> at least 1 of 2 yearly flags is TRUE</li>
                                    <li><b>One eligible season:</b> the single yearly flag is TRUE</li>
                                </ul>
                                </li>
                </ol>

                    <p>
                    <p>This approach provides a more balanced evaluation of NFL success by accounting for differences in player experience and opportunities. It helps prevent newer players from being unfairly compared against players who have had more seasons to establish themselves in the league.</p>
                </div>
                <div class="method-block">
                    <h3>Key Limitations of the Study</h3>
                    <p>While this study provides valuable insight into the relationship between NFL Combine performance and professional football success, several limitations should be considered when interpreting the findings.</p>
                    <p>The analysis focuses on a <strong>three-season evaluation period (2023–2025)</strong> and includes only players represented in the available NFL Combine dataset. As a result, the findings may not fully reflect long-term NFL career outcomes or apply to prospects who did not participate in the Combine or were not included in the available data.</p>
                    <p>Another important limitation involves <strong>missing Combine measurements and sample sizes</strong>. Not every player completed every Combine drill, which reduced the number of players available for certain statistical comparisons. This becomes especially important when examining individual positions, where smaller groups of players can produce correlations that are less stable or more heavily influenced by individual performances. Consequently, some relationships identified in the study may change when additional players or seasons are included.</p>
                    <p>Additionally, the study identifies <strong>statistical associations rather than cause-and-effect relationships</strong>. A strong correlation between a Combine measurement and NFL success does not necessarily mean that the measurement directly contributes to a player's success. Other factors, including coaching, injuries, playing opportunities, team systems, football intelligence, and on-field performance, may influence a player's professional career.</p>
                    <p>For the final workbook outputs, the project excluded the following source files:</p>
                    <ul>
                        <li><code>game_tracking_2023.csv</code></li>
                        <li><code>game_tracking_2024.csv</code></li>
                        <li><code>game_tracking_2025.csv</code></li>
                        <li><code>player_play.csv</code></li>
                    </ul>
                    <p>These exclusions helped keep the final workbooks focused on the datasets and calculated results needed to address the research question.</p>
                    <p><strong>Overall, the findings should be viewed as a starting point for data-driven scouting decisions rather than definitive predictions of NFL success.</strong> Expanding the analysis to include additional seasons, larger player samples, and more comprehensive performance data could improve the reliability of the results and provide scouts with a stronger foundation for evaluating future prospects.</p>
                </div>
            </div>
        </section>

        <footer>Prepared from the checked M310 project outputs. Correlations are rounded to two decimals for display; the underlying workbook retains the calculated values.</footer>
    </main>
</body>
</html>
