---
title: "Selected Publications"
permalink: /publications/
---

A selection of my work. The full list is on [Google Scholar](https://scholar.google.com/citations?user=tOcD-KkAAAAJ).

{% assign me = "Andrea Giuseppe Di Francesco" %}
{% assign sections = "conference:Conferences,workshop:Workshops,journal:Journals,preprint:Preprints" | split: "," %}
{% for s in sections %}
  {% assign key = s | split: ":" | first %}
  {% assign label = s | split: ":" | last %}
  {% assign pubs = site.data.publications | where: "type", key %}
  {% if pubs.size > 0 %}
<h2>{{ label }}</h2>
<ul class="pub-list">
  {% for p in pubs %}
  <li class="pub">
    {% if p.venue %}<span class="pub__venue">{{ p.venue }}</span>{% else %}<span class="pub__venue pub__venue--pre">Preprint {{ p.year }}</span>{% endif %}
    <div class="pub__title">{{ p.title }}</div>
    <div class="pub__authors">{{ p.authors | replace: me, "<strong>Andrea Giuseppe Di Francesco</strong>" }}</div>
    <div class="pub__links">{% if p.project %}<a class="btn btn--small btn--primary" href="{{ p.project | relative_url }}">Project page</a> {% endif %}{% for l in p.links %}<a class="btn btn--small btn--inverse" href="{{ l.url }}">{{ l.name }}</a> {% endfor %}</div>
  </li>
  {% endfor %}
</ul>
  {% endif %}
{% endfor %}
