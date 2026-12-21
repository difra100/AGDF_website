---
layout: single
title: "Andrea Giuseppe Di Francesco"
permalink: /
author_profile: true
classes: home-page
header:
  overlay_color: "#0b090a"
  actions:
    - label: "Publications"
      url: "/publications/"
    - label: "Portfolio"
      url: "/portfolio/"
excerpt: '<span class="quote-mark">“</span>Our intelligence is what makes us smarter, and AI is an extension of that quality.<span class="quote-mark">”</span><span class="quote-by">Yann LeCun</span>'
---

<div class="now-box">
  <div class="now-box__icon"><i class="fab fa-amazon"></i></div>
  <p><strong>Now:</strong> Applied Scientist Intern at <strong>Amazon</strong> in <strong>Madrid</strong> 🇪🇸, with the Amazon Books Science team.</p>
</div>

## About me

I am a third-year **Ph.D. student in Data Science** at [Sapienza University of Rome](https://www.uniroma1.it/) ([DIAG](https://www.diag.uniroma1.it/)), supervised by Prof. [Fabrizio Silvestri](https://sites.google.com/diag.uniroma1.it/fabriziosilvestri/home) and Dr. Franco Maria Nardini ([ISTI-CNR](https://www.isti.cnr.it/), Pisa). I was a visiting Ph.D. student in Prof. Pietro Liò's group at the **University of Cambridge**.

<ul class="interests">
  <li>Graph Neural Networks</li>
  <li>GraphRAG</li>
  <li>Retrieval-Augmented Generation</li>
  <li>Graph–LLM alignment</li>
  <li>Learned retrieval across modalities</li>
</ul>

## Research

My Ph.D. is a journey from *how to design* GNNs to *where they really matter*.

<div class="story">
  <div class="story__step">
    <span class="story__when">2023 – 2025</span>
    <span class="story__title">Principled GNN design</span>
    <p>I started by building GNNs with architectural inductive biases against known message-passing flaws: physics-inspired dynamics for <a href="{{ '/portfolio/link-prediction-pignn/' | relative_url }}">link prediction under heterophily</a> (IJCNN 2025) and GNNs that <a href="{{ '/portfolio/early-exit-gnn/' | relative_url }}">learn how deep to go</a>.</p>
  </div>
  <div class="story__step">
    <span class="story__when">2025</span>
    <span class="story__title">The “GNN crisis”</span>
    <p>Then the field showed that well-tuned classic GNNs match most specialised designs. So I changed the question: not “how do we build a better GNN?” but “where does relational structure make a difference that text-only LLM pipelines miss?”</p>
  </div>
  <div class="story__step">
    <span class="story__when">2025 – now</span>
    <span class="story__title">GNNs for GraphRAG</span>
    <p>Multi-hop question answering over knowledge graphs. Plugging GNNs into LLMs as graph encoders turned out to be fragile: graph tokens <a href="{{ '/portfolio/token-collapse/' | relative_url }}">collapse</a> to the same vector for every question (ICLR 2027). So I moved the GNN to what it does best, ranking and retrieving over the graph itself: <a href="{{ '/portfolio/graph-neural-reranking/' | relative_url }}">re-ranking documents</a> (AIxIA 2026) and retrieving the facts an LLM needs to answer.</p>
  </div>
  <div class="story__step">
    <span class="story__when">2025 – now</span>
    <span class="story__title">Learned retrieval beyond text</span>
    <p>The same question, what external knowledge is relevant, exists in other modalities. In cellular biology, <a href="{{ '/portfolio/pt-rag/' | relative_url }}">PT-RAG</a> (NeurIPS 2026) learns which gene perturbations to retrieve through the prediction task itself.</p>
  </div>
</div>

Next, I am looking at agentic graph retrieval and at better ways to align graph encoders with language models.

## Experience

<ul class="cv-list">
  <li><span class="cv-when">Nov 2026 – now</span><span class="cv-what"><strong>Applied Scientist Intern</strong>, Amazon — Madrid, Spain<small>Amazon Books Science team</small></span></li>
  <li><span class="cv-when">Jan – Apr 2026</span><span class="cv-what"><strong>Teaching Assistant</strong>, Geometric Deep Learning (L65) — University of Cambridge<small>Prof. Pietro Liò &amp; Dr. Petar Veličković</small></span></li>
  <li><span class="cv-when">Jun 2025 – Apr 2026</span><span class="cv-what"><strong>Visiting Ph.D. Student</strong>, Computer Laboratory — University of Cambridge<small>Prof. Pietro Liò's group · GraphRAG, GNNs, single-cell perturbation modelling</small></span></li>
  <li><span class="cv-when">Dec 2023 – now</span><span class="cv-what"><strong>Research Associate</strong> — ISTI-CNR, Pisa</span></li>
  <li><span class="cv-when">2024 – 2025</span><span class="cv-what"><strong>Teaching Assistant</strong>, Laboratory of Computer Science — Sapienza University of Rome</span></li>
</ul>

## Education

<ul class="cv-list">
  <li><span class="cv-when">2023 – now</span><span class="cv-what"><strong>Ph.D. in Data Science</strong> — Sapienza University of Rome<small>Supervisors: Prof. Fabrizio Silvestri &amp; Dr. Franco Maria Nardini (ISTI-CNR)</small></span></li>
  <li><span class="cv-when">2021 – 2023</span><span class="cv-what"><strong>M.Sc. in Artificial Intelligence and Robotics</strong> — Sapienza University of Rome<small>110/110 cum laude · Honours Programme</small></span></li>
  <li><span class="cv-when">2018 – 2021</span><span class="cv-what"><strong>B.Sc. in Management Engineering</strong> — Sapienza University of Rome<small>110/110 cum laude</small></span></li>
</ul>

[Full CV (PDF)]({{ '/assets/files/CV_Andrea_Giuseppe_Di_Francesco.pdf' | relative_url }}){: .btn .btn--primary} [One-page résumé (PDF)]({{ '/assets/files/Resume_Andrea_Giuseppe_Di_Francesco.pdf' | relative_url }}){: .btn .btn--inverse} <small>Updated December 2026</small>

## Latest news

<ul class="news-list">
{% for post in site.posts limit:6 %}
  <li><span class="news-date">{{ post.date | date: "%b %Y" }}</span> <a href="{{ post.url | relative_url }}">{{ post.title }}</a></li>
{% endfor %}
</ul>

[All news &rarr;]({{ '/news/' | relative_url }}){: .btn .btn--inverse .btn--small}
