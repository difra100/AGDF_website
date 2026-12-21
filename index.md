---
layout: single
title: "Andrea Giuseppe Di Francesco · Ph.D. in Data Science, Graph Neural Networks & GraphRAG"
description: "Andrea Giuseppe Di Francesco, Ph.D. student in Data Science at Sapienza University of Rome and Applied Scientist Intern at Amazon. Research on Graph Neural Networks, GraphRAG, multi-hop reasoning and retrieval-augmented generation."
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
excerpt: '<span class="hero-kicker">Andrea Giuseppe Di Francesco</span><span class="hero-topics"><span>Graph Neural Networks</span><span>GraphRAG &amp; multi-hop reasoning</span><span>Retrieval-Augmented Generation</span><span>Knowledge injection across modalities</span></span>'
---

<div class="now-box">
  <div class="now-box__icon"><i class="fab fa-amazon"></i></div>
  <p><strong>Now:</strong> Applied Scientist Intern at <strong>Amazon</strong> in <strong>Madrid</strong> 🇪🇸, with the Amazon Books Science team.</p>
</div>

## About me

I am a third-year **Ph.D. student in Data Science** at [Sapienza University of Rome](https://www.uniroma1.it/) ([DIAG](https://www.diag.uniroma1.it/)), supervised by Prof. [Fabrizio Silvestri](https://sites.google.com/diag.uniroma1.it/fabriziosilvestri/home) and Dr. [Franco Maria Nardini](https://hpc.isti.cnr.it/~nardini/) ([HPC Lab](https://hpc.isti.cnr.it/), [ISTI-CNR](https://www.isti.cnr.it/), Pisa). I was a visiting Ph.D. student in Prof. [Pietro Liò](https://www.cl.cam.ac.uk/~pl219/)'s group at the **University of Cambridge**.


## Research

<div class="story">
  <div class="story__step">
    <span class="story__when">2023 – 2025</span>
    <span class="story__title">Principled GNN design</span>
    <p>I started by building GNNs with architectural inductive biases against known message-passing flaws: physics-inspired dynamics for <a href="{{ '/portfolio/link-prediction-pignn/' | relative_url }}">link prediction under heterophily</a> (IJCNN 2025) and GNNs that <a href="{{ '/portfolio/early-exit-gnn/' | relative_url }}">learn how deep to go</a>.</p>
  </div>
  <div class="story__step">
    <span class="story__when">2025</span>
    <span class="story__title">The “GNN crisis”</span>
    <p>A series of papers showed that well-tuned classic GNNs match most specialised architectures, on <a href="https://arxiv.org/abs/2406.08993">node-level</a> and <a href="https://arxiv.org/abs/2502.09263">graph-level</a> tasks, that our <a href="https://arxiv.org/abs/2502.14546">benchmarks</a> often fail to measure real progress, and that many <a href="https://arxiv.org/abs/2505.15547">common beliefs</a> about over-smoothing, over-squashing and heterophily need revisiting. This is what made me stop designing new architectures for their own sake.</p>
    <p>Instead, I moved to problems where GNNs are actually needed: where the <strong>topology</strong> carries the answer and <strong>multi-hop reasoning</strong> cannot be captured by simple dense embeddings, and, more generally, to the question of <strong>how to inject external knowledge into other models</strong>.</p>
  </div>
  <div class="story__step story__step--fork">
    <span class="story__when">2025 – now · two parallel lines</span>
    <div class="story__fork">
      <div class="story__branch">
        <span class="story__title">GNNs for GraphRAG</span>
        <p>Multi-hop question answering over knowledge graphs. Feeding GNN graph encoders to LLMs turned out to be fragile: graph tokens <a href="{{ '/portfolio/token-collapse/' | relative_url }}">collapse</a> to the same vector for every question (ICLR 2027). GNNs are instead effective at <a href="{{ '/portfolio/graph-neural-reranking/' | relative_url }}">re-ranking documents</a> through the graph that connects them (AIxIA 2026).</p>
      </div>
      <div class="story__branch">
        <span class="story__title">Learned retrieval beyond text</span>
        <p>Deciding which external knowledge is relevant is just as hard in other modalities. In cellular biology, <a href="{{ '/portfolio/pt-rag/' | relative_url }}">PT-RAG</a> (NeurIPS 2026) learns which gene perturbations to retrieve through the prediction task itself.</p>
      </div>
    </div>
  </div>
</div>

## Experience

<ul class="cv-list">
  <li><span class="cv-when">Nov 2026 – now</span><span class="cv-what"><strong>Applied Scientist Intern</strong>, Amazon — Madrid, Spain<small>Amazon Books Science team</small></span></li>
  <li><span class="cv-when">Jan – Apr 2026</span><span class="cv-what"><strong>Teaching Assistant</strong>, Geometric Deep Learning (L65) — University of Cambridge<small>Prof. <a href="https://www.cl.cam.ac.uk/~pl219/">Pietro Liò</a> &amp; Dr. <a href="https://petar-v.com/">Petar Veličković</a></small></span></li>
  <li><span class="cv-when">Jun 2025 – Apr 2026</span><span class="cv-what"><strong>Visiting Ph.D. Student</strong>, <a href="https://www.cst.cam.ac.uk/">Department of Computer Science and Technology</a> — University of Cambridge<small>Prof. Pietro Liò's group · GraphRAG, GNNs, single-cell perturbation modelling</small></span></li>
  <li><span class="cv-when">Dec 2023 – now</span><span class="cv-what"><strong>Research Associate</strong>, <a href="https://hpc.isti.cnr.it/">HPC Lab</a> — <a href="https://www.isti.cnr.it/">ISTI-CNR</a>, Pisa<small>Under the supervision of Dr. <a href="https://hpc.isti.cnr.it/~nardini/">Franco Maria Nardini</a></small></span></li>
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
