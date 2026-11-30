---
layout: page
title: Pole-level Wildfire Risk Prediction
description: 2026 Weather Big Data Contest (KMA) · Deep Learning term project
importance: 2
img: assets/img/projects/wildfire-thumb.jpg
---

Explainable wildfire risk prediction for every utility pole in Gangwon Province, Korea. Team of 4.

**My role** — Led data collection and preprocessing: spatial joins of terrain, forest, land cover, trail, wildfire history, and weather data to each pole. Modeling was done by teammates.

<div class="row justify-content-sm-center">
    <div class="col-sm-7 mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/projects/wildfire-map.jpg" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    Utility poles (blue) and historical wildfire locations (orange) in Gangwon Province.
</div>

**Data** — DEM terrain, forest type maps, land cover, hiking trails, wildfire history, and ASOS weather, spatially joined to each pole.

**Models** — LightGBM classifiers predicting whether the Forest Fire Danger Rating Index (FFDRI) reaches 80 or higher. Feature contributions interpreted with SHAP.

- Model A: annual risk per pole
- Model B: daily, weather-conditioned risk
- Time-based split: train 2017–2021, validation 2022, test 2023

**Results (Test 2023)**

| Model      | ROC-AUC | PR-AUC | Precision | Recall | F1    |
| ---------- | ------- | ------ | --------- | ------ | ----- |
| A (annual) | 0.669   | 0.894  | 0.858     | 0.927  | 0.891 |
| B (daily)  | 0.962   | 0.652  | 0.332     | 0.854  | 0.479 |

**Stack** — Python, GeoPandas, Rasterio, QGIS, DuckDB, LightGBM, SHAP, Streamlit
