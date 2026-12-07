---
layout: page
title: Detection of Cascading Flight Delays
description: Intervention Prioritization and Policy Analysis · Capstone Design 2026
importance: 1
img: assets/img/projects/flight-thumb.jpg
---

Delay beyond an aircraft's turnaround slack spreads to the rest of its flights that day. At the moment a delayed flight departs, can we tell how much delay it will cause downstream, and which flights to prioritize? Team of 4.

**My role:** Project manager. Designed the research questions and analysis plan, handled preprocessing, directed the implementation pipeline, interpreted the results, and authored the poster.

<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/projects/flight-eda-by-leg.jpg" class="img-fluid rounded z-depth-1" %}
    </div>
    <div class="col-sm mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/projects/flight-fig3.jpg" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    Left: delays accumulate along the same aircraft through the day. Right: share of cascading delay captured when selecting the top k% of delayed flights daily; ML ranking (solid) beats simple baselines (dotted).
</div>

**Key findings**

- Delay beyond slack propagates at ~1.03 min per minute; only 2.6% of connections absorb more than half of it on the ground.
- Selecting 5% of delayed flights daily, the ML ranking captures **34.8%** of cascading delay vs. 16.9% for ranking by departure delay.
- Rule-based simulation ranks policies consistently with observed outcomes (Spearman 0.88), but misestimates effect sizes.

**Data & methods:** 21.1M U.S. domestic flights (2023–2026) with weather, ATC, and aircraft data · fixed-effects spline regression · LightGBM · day-level bootstrap

Presented as a poster at the DELTA Joint Data Science Conference, 2026.

**Awards**

- 1st place (Gold Award), Data Science Capstone Design Competition, Ewha Womans University, 2026
