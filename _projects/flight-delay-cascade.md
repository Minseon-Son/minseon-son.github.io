---
layout: page
title: Detection of Cascading Flight Delays
description: Intervention Prioritization and Policy Analysis · Capstone Design 2026
importance: 1
img: assets/img/projects/flight-thumb.jpg
---

When an aircraft flies several legs a day, delay beyond the scheduled turnaround slack propagates to every remaining flight. This project asks, at the moment a delayed flight departs, how much downstream delay it will cause and which flights to prioritize for intervention. Team of 4.

**My role** — Project manager. Designed the research questions and analysis plan, preprocessed the data, interpreted results, and authored the poster. Implementation was carried out with AI coding tools under my direction.

**Research questions**

1. When does delay propagate to the next flight, and how much is recovered on the ground?
2. What information matters most for detecting cascading delays early?
3. With a limited intervention budget, which flights should be targeted?
4. Can rule-based simulation be trusted to evaluate intervention effects?

<div class="row justify-content-sm-center">
    <div class="col-sm-10 mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/projects/flight-eda-by-leg.jpg" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    Share of departures delayed 15+ minutes by the aircraft's leg of the day: delay accumulates along the same aircraft.
</div>

**Data** — 21.1M U.S. domestic flights (Sep 2023 – Aug 2026, 365 airports) from BTS On-Time data, joined with hourly METAR weather, FAA OPSNET ATC delays, airport network features, and the FAA aircraft registry. 15.1M aircraft rotations constructed, with slack defined against an empirical minimum turnaround time.

**Methods**

- Delay propagation: spline regression with aircraft, date, and airport fixed effects
- Cascading delay detection: LightGBM, comparing information sets available at departure time
- Prioritization: daily top-k% selection, comparing simple baselines, a rule-based formula, and ML ranking
- Validation: rule-based simulation versus observed outcomes
- Year-based split (train / validation / test), day-level bootstrap confidence intervals

**Findings**

- Delay beyond slack propagates at about 1.03 minutes per minute; only 2.6% of connections absorb more than half of the excess on the ground.
- Aircraft rotation plans are the most informative feature set (PR-AUC +0.081); airport information is the best substitute when plans are unknown.
- Selecting 5% of delayed flights daily with departure-time information only, the ML ranking captures 34.8% of cascading delay, about 2.1× ranking by departure delay (16.9%).
- Simulation ranks policies largely consistently with observed outcomes (Spearman 0.88), but effect sizes differ by policy, so observational evaluation remains necessary.

<div class="row justify-content-sm-center">
    <div class="col-sm-10 mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/projects/flight-fig1.jpg" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    RQ1. Delayed flights turn faster than usual, but rarely absorb more than half of the excess delay on the ground.
</div>

<div class="row justify-content-sm-center">
    <div class="col-sm-10 mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/projects/flight-fig3.jpg" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    RQ3. Share of cascading delay captured when selecting the top k% of delayed flights each day. ML ranking (solid) outperforms simple baselines (dotted) with the same information.
</div>

**Stack** — Python (pandas, NumPy, DuckDB), LightGBM

2nd place (peer vote), poster session, DELTA Joint Data Science Conference 2026.
