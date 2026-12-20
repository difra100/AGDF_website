---
title: "Portfolio"
permalink: /portfolio/
layout: single
classes: wide
---

🛠️ **Projects from my first-author papers.** Click on a project for the full story: the challenge, my solution, and its impact.

<div class="grid__wrapper">
{% assign projects = site.portfolio | sort: "order" %}
{% for post in projects %}
  {% include archive-single.html type="grid" %}
{% endfor %}
</div>
