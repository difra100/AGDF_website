---
title: "News"
permalink: /news/
classes: wide
---

{% for post in site.posts %}
{% assign year = post.date | date: "%Y" %}
{% if year != current_year %}{% assign current_year = year %}
<h2 class="news-year">{{ year }}</h2>
{% endif %}
<article class="news-item">
  <div class="news-item__date">{{ post.date | date: "%B %Y" }}</div>
  <h3 class="news-item__title"><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h3>
  <div class="news-item__body">
    {{ post.content }}
  </div>
  {% if post.photos and post.photos.size > 0 %}
  <a class="photo-strip" href="{{ post.url | relative_url }}" aria-label="Photos: {{ post.title }}">
    {% for ph in post.photos limit:4 %}
    <span class="photo-strip__item"><img src="{{ ph.src | relative_url }}" alt="{{ ph.alt }}" loading="lazy">{% if forloop.last and post.photos.size > 4 %}<span class="photo-strip__more">+{{ post.photos.size | minus: 4 }}</span>{% endif %}</span>
    {% endfor %}
  </a>
  {% endif %}
</article>
{% endfor %}
