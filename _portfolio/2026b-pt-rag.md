---
title: "PT-RAG: Differentiable Retrieval-Augmented Generation for Cellular Responses to Gene Perturbation"
permalink: /portfolio/pt-rag/
date: 2026-03-07
venue: "NeurIPS 2026"
role: "First author"
video: true
topics: [RAG, Single-cell, Generative models]
authors: "Andrea Giuseppe Di Francesco, Andrea Rubbi, Rishabh Jain, Pietro Liò"
excerpt: "The first differentiable RAG for predicting how cells respond to gene perturbations: learning which related perturbations to retrieve, conditioned on the cell state."
header:
  teaser: /assets/images/portfolio/pt-rag-title.jpg
teaser_style: dark
links:
  - name: "Paper (arXiv)"
    url: "https://arxiv.org/abs/2603.07233"
    icon: "ai ai-arxiv"
  - name: "Code (NeurIPS)"
    url: "https://github.com/difra100/PT-RAG_NIPS"
    icon: "fab fa-github"
  - name: "Code (ICLR workshop)"
    url: "https://github.com/difra100/PT-RAG_ICLR"
    icon: "fab fa-github"
---

{% include project-header.html %}

{% include project-video.html src="/assets/videos/pt-rag.mp4" poster="/assets/images/portfolio/pt-rag-title.jpg" %}

<div class="tldr tldr--msg"><b>The message</b><p><span class="tldr__k">Problem</span>To predict how a cell responds to a gene perturbation, extra knowledge about related perturbations should help, but naive retrieval actually <em>hurts</em> (Pearson on DEGs drops from 0.62 to 0.40).</p><p><span class="tldr__k">Idea</span>PT-RAG, the first differentiable RAG for this task: it <em>learns</em>, end-to-end, which perturbations to retrieve for the specific cell state.</p><p><span class="tldr__k">Result</span>−10.7% Wasserstein-2 distance over the same generator without retrieval, and it improves two different generator backbones.</p></div>

<div class="stat-row">
  <div class="stat"><div class="stat__num">−10.7%</div><div class="stat__label">Wasserstein-2 distance vs. the same generator without retrieval</div></div>
  <div class="stat"><div class="stat__num">0.62 → 0.40</div><div class="stat__label">Pearson on DEGs when using <em>naive</em> RAG</div></div>
  <div class="stat"><div class="stat__num">2</div><div class="stat__label">generator backbones improved (STATE-style, scGPT)</div></div>
</div>

## The problem

Predicting transcriptional responses to genetic perturbations is fundamental to functional genomics and **therapeutic discovery**. Recent deep learning models predict single-cell perturbation responses, but they generate each response **in isolation**, without explicitly leveraging related perturbations.

Retrieval seems the natural fix, but here **relevance is not fixed**: functionally related genes may elicit different effects across cell types. Indeed, plugging in naive retrieval (top-K similar genes, the same context for every cell type) **degrades** predictions: Pearson correlation on differentially expressed genes drops from 0.62 to 0.40.

![Naive retrieval degrades predictions]({{ '/assets/images/portfolio/pt-rag-naive.jpg' | relative_url }})

## The method: two-stage retrieval, trained end to end

**PT-RAG (Perturbation-aware Two-stage RAG)** is a plug-in retrieval-and-conditioning module for any generative perturbation-response backbone:

1. **Stage 1 — semantic retrieval:** GenePT gene-description embeddings identify **K candidate perturbations**.
2. **Stage 2 — cell-aware selection:** a differentiable **Gumbel-Softmax selector** decides which candidates to include, conditioned on the **control cell state**, the **query perturbation**, and **each candidate**. Relevance is learned implicitly through the prediction task itself, with no relevance labels.

![Two-stage retrieval, trained end to end]({{ '/assets/images/portfolio/pt-rag-retrieval.jpg' | relative_url }})

## The results

We evaluated PT-RAG on two backbones (a STATE-style generator used as a frozen random reservoir, and a fully trained scGPT) across **cross-cell-type** and **cross-perturbation** generalization tasks:

- **Lowest average Wasserstein-2** distance in all three evaluations, up to **−10.7%** relative to the same generator without retrieval (e.g. 609.7 → 544.7).
- Gains hold on **held-out cell types** and **unseen perturbations**, and on **two different generator backbones**; e.g. on scGPT cross-cell-type, W₂ drops by 5.9%.
- Gains concentrate on **distribution-level metrics**, and often improve overall predictive quality.

![Closer match to observed cell populations]({{ '/assets/images/portfolio/pt-rag-results.jpg' | relative_url }})

## The journey

- **March 2026:** the first version was accepted at the **Gen² Workshop @ ICLR 2026** ([news]({{ '/news/2026/03/iclr-2026-accepted/' | relative_url }})) and presented in Rio.
- **September 2026:** the extended version, with more backbones and harder tasks, was accepted to the **NeurIPS 2026 main track** ([news]({{ '/news/2026/09/neurips-2026-accepted/' | relative_url }})).
- **September 2026:** invited talk *"RAG Beyond NLP: Learning Relevant Context for Cellular Prediction"* at GMTD 2026, University of Cambridge ([news]({{ '/news/2026/09/cambridge-gmtd-talk/' | relative_url }})).
- **December 2026:** presented at NeurIPS 2026 in Sydney with Andrea Rubbi and Rishabh Jain ([news]({{ '/news/2026/12/neurips-2026-sydney/' | relative_url }})).
