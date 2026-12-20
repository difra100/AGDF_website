---
title: "News"
permalink: /news/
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
</article>
{% endfor %}
