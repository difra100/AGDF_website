---
title: "Portfolio"
permalink: /portfolio/
layout: single
classes: wide
---

🛠️ **My research projects, from the most recent to the first.** Each card opens a page with the story behind the paper: the problem, what I built, and what we found, with code, papers and videos.

{% assign projects = site.portfolio | sort: "date" | reverse %}
{% assign current_year = "" %}
{% for p in projects %}
  {% assign year = p.date | date: "%Y" %}
  {% if year != current_year %}
    {% unless forloop.first %}</div>{% endunless %}
    {% assign current_year = year %}
<h2 class="proj-year">{{ year }}</h2>
<div class="proj-grid">
  {% endif %}
  <a class="proj-card" href="{{ p.url | relative_url }}">
    <div class="proj-card__img{% if p.teaser_style %} proj-card__img--{{ p.teaser_style }}{% endif %}">
      <img src="{{ p.header.teaser | default: '/assets/images/agdf-mark.svg' | relative_url }}" alt="{{ p.title }}" loading="lazy">
    </div>
    <div class="proj-card__body">
      <div class="proj-card__title">{{ p.title }}</div>
      <div class="proj-card__excerpt">{{ p.excerpt | strip_html | truncate: 170 }}</div>
      <div class="proj-card__meta">
        {% if p.venue %}<span class="tag tag--venue">{{ p.venue }}</span>{% endif %}
        {% if p.role %}<span class="tag tag--role">{{ p.role }}</span>{% endif %}
        {% if p.video %}<span class="tag tag--video">▶ video</span>{% endif %}
      </div>
    </div>
  </a>
  {% if forloop.last %}</div>{% endif %}
{% endfor %}
