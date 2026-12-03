---
layout: page
permalink: /repositories/
title: repositories
description:
nav: true
nav_order: 3
---

<div class="repo-grid">
  {% for repo in site.data.repositories.repos %}
  <a class="repo-card" href="{{ repo.url }}">
    <div class="repo-name"><i class="fa-brands fa-github"></i> {{ repo.name }}</div>
    <p class="repo-desc">{{ repo.description }}</p>
    {% if repo.lang %}<div class="repo-lang"><span class="repo-dot"></span>{{ repo.lang }}</div>{% endif %}
  </a>
  {% endfor %}
</div>

<p class="repo-more"><a href="https://github.com/Minseon-Son">More on GitHub →</a></p>
