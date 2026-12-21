---
title: "On the Token Collapse Phenomenon in Textual Graph Soft Prompting"
permalink: /portfolio/token-collapse/
date: 2026-10-22
venue: "ICLR 2027"
role: "First author"
video: true
topics: [GraphRAG, LLMs, GNNs, Alignment]
authors: "Andrea Giuseppe Di Francesco, Rishabh Jain, Franco Maria Nardini, Nicola Tonellotto, Pietro Liò, Fabrizio Silvestri"
excerpt: "The graph token fed to the LLM is nearly identical for every question: graph-LLM alignment must be measured, not assumed from accuracy."
header:
  teaser: /assets/images/portfolio/token-collapse-title.jpg
teaser_style: dark
links:
  - name: "Paper (arXiv)"
    url: "https://arxiv.org/abs/2610.31572"
    icon: "ai ai-arxiv"
  - name: "Code"
    url: "https://github.com/difra100/Token_Collapse_KGQA"
    icon: "fab fa-github"
---

{% include project-header.html %}

{% include project-video.html src="/assets/videos/token-collapse.mp4" poster="/assets/images/portfolio/token-collapse-title.jpg" %}

<div class="tldr tldr--msg"><b>The message</b><p><span class="tldr__k">Problem</span>Graph soft prompting (e.g. G-Retriever) feeds a graph to an LLM as a learned "graph token". Good QA accuracy is taken as proof that the LLM uses the graph.</p><p><span class="tldr__k">Idea</span>Measure the graph tokens directly. They collapse: almost the same token for every question (cosine 0.996), and a learned constant that never sees the graph works just as well.</p><p><span class="tldr__k">Result</span>Alignment must be tested, not inferred from accuracy. Our two-stage pipeline keeps graph tokens informative (cosine 0.142).</p></div>

<div class="stat-row">
  <div class="stat"><div class="stat__num">0.996</div><div class="stat__label">cosine similarity between graph tokens of different inputs (G-Retriever)</div></div>
  <div class="stat"><div class="stat__num">6 / 6</div><div class="stat__label">later soft-prompting configurations also collapse</div></div>
  <div class="stat"><div class="stat__num">0.142</div><div class="stat__label">cosine with our two-stage pipeline</div></div>
</div>

## Background: graph soft prompting

A popular way to inject graph structure into LLM prompts is **graph soft prompting**: a GNN encodes the retrieved textual graph into one or more *graph tokens*, which a projector maps into the LLM's embedding space. **G-Retriever** combines this graph soft prompt with a **verbalised description of the same graph**, feeding both to a frozen (or LoRA-adapted) LLM.

![Graph soft prompting in G-Retriever]({{ '/assets/images/portfolio/token-collapse-gretriever.jpg' | relative_url }})

## 1 · Graph tokens collapse

Across **three benchmarks**, **three graph encoders**, **two LLM families**, and both **frozen and LoRA-adapted** models, G-Retriever's graph tokens become **almost indistinguishable across inputs**: they collapse to essentially a single point.

## 2 · What does the collapsed token do?

Under the standard setup, interventions on the token produce no resolved answer-level effect:

- Replacing it with the **dataset mean**, a **token from another example**, or one derived from a **corrupted graph** changes accuracy by less than 2 points.
- Removing the **verbalised graph** instead costs about **29 points**.
- A **learned constant prompt** that never accesses the graph **matches or surpasses G-Retriever** on all three benchmarks.

So the collapsed token works mainly as a **generic soft prompt**, not as a carrier of graph content.

![What does the collapsed token do?]({{ '/assets/images/portfolio/token-collapse-ablation.jpg' | relative_url }})

## 3 · Not just G-Retriever

The same failure is inherited by subsequent methods, **even with multi-token pooling** (GRAG-PCST, GRETPool with TopK / SAG / DiffPool, GraSP-PCST): collapse appears in all six configurations, from 1 to 100 tokens, with Sigmoid or Tanh projectors.

![Collapse across later methods]({{ '/assets/images/portfolio/token-collapse-methods.jpg' | relative_url }})

## 4 · A two-stage pipeline that mitigates collapse

We examine conditions linked to collapse and propose a **two-stage procedure**: first **align the graph encoder without the LLM** (contrastive InfoNCE towards frozen target embeddings), then plug it into the LLM. This yields **non-collapsed tokens** (cosine 0.142 vs. 0.996) while maintaining competitive performance in most cases.

![Two-stage pipeline mitigating collapse]({{ '/assets/images/portfolio/token-collapse-fix.jpg' | relative_url }})

But **token variability alone does not prove that the model uses graph information**. Via interventions and decoding probes, we show that, depending on the configuration, a token can reflect the **question**, an **answer prior**, or **graph-derived content** that the LLM may or may not use. Our results offer a practical approach to *evaluating* graph-token alignment rather than inferring it from task accuracy alone.

## The journey

- **June 2026:** talk on token collapse at ISTI-CNR, Pisa ([news]({{ '/news/2026/06/token-collapse-talk-pisa/' | relative_url }})).
- **October 2026:** preprint released on arXiv.
- **December 2026:** accepted at **ICLR 2027** ([news]({{ '/news/2026/12/token-collapse-iclr-2027/' | relative_url }})).
