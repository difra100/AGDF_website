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
excerpt: "PhD student in Data Science at Sapienza University of Rome · Applied Scientist Intern at Amazon, Madrid<br>Graph Neural Networks · GraphRAG · Retrieval-augmented generation across modalities"
---

<div class="now-box">
  <div class="now-box__icon"><i class="fab fa-amazon"></i></div>
  <p><strong>Now:</strong> Applied Scientist Intern at <strong>Amazon</strong> in <strong>Madrid</strong> 🇪🇸, working with the Amazon Books Science team for six months.</p>
</div>

## About me

Welcome to my homepage! I am a **third-year Ph.D. student in Data Science** at [Sapienza University of Rome](https://www.uniroma1.it/it/pagina-strutturale/home), working under the supervision of Prof. [Fabrizio Silvestri](https://sites.google.com/diag.uniroma1.it/fabriziosilvestri/home) at [DIAG](https://www.diag.uniroma1.it/) (Dipartimento di Ingegneria Informatica, Automatica e Gestionale), in collaboration with the [Institute of Information Science and Technologies "Alessandro Faedo"](https://www.isti.cnr.it/it/) (ISTI-CNR), the largest CNR institute for Computer Science. I have been a visiting PhD student at the **University of Cambridge** in Prof. Pietro Liò's group, and I am currently an **Applied Scientist Intern at Amazon** in Madrid.

## Research

My research started with **Graph Neural Networks (GNNs)**: how to design them, understand their behavior, and improve their generalization across unseen graphs. Over time, I began to feel that graph learning progress was reaching a plateau. This motivated me to explore the potential of existing GNNs across different applications, particularly real-world problems where graph structure can make a meaningful difference.

This direction led me to **Graph Retrieval-Augmented Generation (RAG)** and to the **alignment of graph encoders with language model decoders**. I am interested in how we can compress the information contained in a textual graph into representations that a powerful text decoder can interpret and use. I believe that this connection remains poorly understood and presents challenging questions about what information is preserved, how it is represented, and how a decoder makes sense of it (see [token collapse]({{ '/portfolio/token-collapse/' | relative_url }})).

Working on this connection has broadened my interest in **alignment across data modalities** and led me to a more general question: *how can we connect external knowledge, in any modality, to a generative model whose outputs may belong to another modality?* Beyond learning compatible representations, a central challenge is deciding which external information is relevant, especially when relevance is not explicitly defined or supervised.

I have explored this question in **cellular perturbation modeling**, using [differentiable RAG]({{ '/portfolio/pt-rag/' | relative_url }}) to learn relevance implicitly through the prediction task. As external knowledge grows in scale and diversity, I see learned retrieval as a crucial bridge between the information available and the context a generative model needs. My broader goal is to understand how models can learn both *what* knowledge matters and *how* to use it across modalities.

## Experience

<ul class="cv-list">
  <li><span class="cv-when">Nov 2026 – now</span><span class="cv-what"><strong>Applied Scientist Intern</strong>, Amazon — Madrid, Spain<small>Amazon Books Science team</small></span></li>
  <li><span class="cv-when">Jan – Mar 2026</span><span class="cv-what"><strong>Teaching Assistant</strong>, Geometric Deep Learning (L65) — University of Cambridge<small>Prof. Pietro Liò &amp; Dr. Petar Veličković</small></span></li>
  <li><span class="cv-when">Jun 2025 – Apr 2026</span><span class="cv-what"><strong>Visiting PhD Student</strong>, Computer Laboratory — University of Cambridge<small>Prof. Pietro Liò's group · GraphRAG, GNNs, single-cell perturbation modelling</small></span></li>
  <li><span class="cv-when">2024 – 2025</span><span class="cv-what"><strong>Tutor</strong>, Laboratorio di Informatica — Sapienza University of Rome</span></li>
  <li><span class="cv-when">2023 – now</span><span class="cv-what"><strong>Research collaboration</strong> — ISTI-CNR, Pisa<small>HPC Lab</small></span></li>
</ul>

## Education

<ul class="cv-list">
  <li><span class="cv-when">2023 – now</span><span class="cv-what"><strong>Ph.D. in Data Science</strong> — Sapienza University of Rome<small>Advisor: Prof. Fabrizio Silvestri</small></span></li>
  <li><span class="cv-when">2021 – 2023</span><span class="cv-what"><strong>M.Sc. in Artificial Intelligence and Robotics</strong> (LM-32) — Sapienza University of Rome</span></li>
  <li><span class="cv-when">2018 – 2021</span><span class="cv-what"><strong>B.Sc. in Management Engineering</strong> (L-8) — Sapienza University of Rome<small>110/110 cum laude</small></span></li>
</ul>

[Curriculum Vitae](https://drive.google.com/drive/folders/1bImMEvrSVf3ZzZsbmGYvh3yziEUYG09b?usp=sharing){: .btn .btn--primary} <small>Updated September 2026</small>

## Latest news

<ul class="news-list">
{% for post in site.posts limit:6 %}
  <li><span class="news-date">{{ post.date | date: "%b %Y" }}</span> <a href="{{ post.url | relative_url }}">{{ post.title }}</a></li>
{% endfor %}
</ul>

[All news &rarr;]({{ '/news/' | relative_url }}){: .btn .btn--inverse .btn--small}

> "Our intelligence is what makes us smarter, and AI is an extension of that quality."
> <br>— Yann LeCun
