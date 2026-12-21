---
title: "GATSY: Music Artist Similarity with Graph Attention Networks"
permalink: /portfolio/gatsy/
date: 2023-11-01
venue: "IJCNN 2025"
role: "First author"
topics: [GNNs, Recommender systems, Music]
authors: "Andrea Giuseppe Di Francesco, Giuliano Giampietro, Indro Spinelli, Danilo Comminiello"
excerpt: "Learning artist similarity from graph structure alone with graph attention, robust to missing hand-crafted audio features."
header:
  teaser: /assets/images/portfolio/gatsy-ndcg.png
links:
  - name: "Paper (arXiv)"
    url: "https://arxiv.org/abs/2311.00635"
    icon: "ai ai-arxiv"
  - name: "Code"
    url: "https://github.com/difra100/GATSY-Music_Artist_Similarity"
    icon: "fab fa-github"
---

{% include project-header.html %}

<div class="tldr tldr--msg"><b>The message</b><p><span class="tldr__k">Problem</span>Music recommenders usually need rich, hand-crafted audio features for every artist, and those are expensive and often missing.</p><p><span class="tldr__k">Idea</span>Learn artist similarity from the <em>graph</em> of related artists with graph attention, so structure carries the signal.</p><p><span class="tldr__k">Result</span>Best nDCG (0.566 vs 0.502) with 46% fewer parameters than GraphSAGE, and only an 11% drop when the hand-crafted features are removed.</p></div>

<div class="stat-row">
  <div class="stat"><div class="stat__num">0.566</div><div class="stat__label">nDCG (vs 0.502 best baseline)</div></div>
  <div class="stat"><div class="stat__num">−11%</div><div class="stat__label">drop without hand-crafted features (vs ~−75%)</div></div>
  <div class="stat"><div class="stat__num">46%</div><div class="stat__label">fewer parameters than GraphSAGE</div></div>
</div>

## The challenge: subjectivity & data scarcity

Defining "similarity" between music artists is inherently subjective and difficult to quantify. Furthermore, existing GNN recommenders rely heavily on expensive, hand-crafted features (like audio statistics). When these features are unavailable, standard models struggle to find meaningful patterns, leading to poor analysis.

## The solution: attention-driven structural learning

I introduced **GATSY**, a GNN framework designed to learn artist similarities by integrating cultural and musicological context. Unlike traditional models, GATSY shifts reliance away from raw audio features, focusing instead on the **structural relationships between artists**.

- **Attention mechanism:** by leveraging multi-head attention, GATSY learns to weigh neighbor importance dynamically. This allows it to navigate heterophilic connections (where similar artists have different labels/music genres) more effectively than standard message passing.

<figure class="half">
  <img src="{{ '/assets/images/portfolio/gatsy-attention.png' | relative_url }}" alt="Attention-based aggregation in GATSY" style="background:#fff">
  <img src="{{ '/assets/images/portfolio/gatsy-tsne.png' | relative_url }}" alt="t-SNE of artist embeddings" style="background:#fff">
  <figcaption>Left: attention-weighted neighbour aggregation. Right: t-SNE of the learned artist embeddings.</figcaption>
</figure>

## The impact

- **State of the art:** GATSY outperformed GraphSAGE and other baselines (GCN, GIN) on both reduced and full datasets, achieving an **nDCG of 0.5664** (vs. 0.5023 for the best baseline).
- **Robustness:** while previous models lost up to ~75% of their performance when hand-crafted features were removed, GATSY dropped by **only 11%**, showing its ability to learn effectively from graph topology alone.
- **Data enrichment:** we augmented the existing OLGA dataset with new label information to better measure graph heterophily, contributing a richer benchmark to the research community.
- **Efficiency:** achieved these results while using **46% fewer parameters** than competing architectures like GraphSAGE.
- **Recommender system:** we show how GATSY can be used as a recommender system and how to easily include new artists in the graph without degrading recommendation quality.

![nDCG with random vs. hand-crafted features]({{ '/assets/images/portfolio/gatsy-ndcg.png' | relative_url }}){: .align-center style="max-width: 520px"}

Presented at **IJCNN 2025** in Rome ([news]({{ '/news/2025/06/ijcnn-2025/' | relative_url }})).
