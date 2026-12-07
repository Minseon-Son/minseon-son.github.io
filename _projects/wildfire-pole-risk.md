---
layout: page
title: Pole-level Wildfire Risk Prediction
description: 2026 Weather Big Data Contest (KMA) · Deep Learning term project
importance: 2
img: assets/img/projects/wildfire-thumb.jpg
---

Predicting which utility poles in Gangwon Province face high wildfire danger, with explainable features. Team of 4.

Code: [github.com/Minseon-Son/kma-wildfire-pole-risk](https://github.com/Minseon-Son/kma-wildfire-pole-risk)

**My role:** Data collection and preprocessing, including spatial joins of terrain, forest, land cover, trail, wildfire history, and weather data to each pole. Modeling was done by teammates.

<div class="row justify-content-sm-center">
    <div class="col-sm-7 mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/projects/wildfire-map.jpg" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    Utility poles (blue) and historical wildfire locations (orange) in Gangwon Province.
</div>

**Approach:** LightGBM classifiers for FFDRI ≥ 80, annual (Model A) and daily weather-conditioned (Model B), interpreted with SHAP · time-based split (train 2017–2021, test 2023)

**Data:** DEM, forest type maps, land cover, hiking trails, wildfire history, ASOS weather · Python, GeoPandas, Rasterio, QGIS

Presented as a poster at the DELTA Joint Data Science Conference, 2026.
