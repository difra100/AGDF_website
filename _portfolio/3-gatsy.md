---
title: "GATSY: Music Artist Similarity with Graph Attention Networks"
order: 3
excerpt: "Learning artist similarity from graph structure alone, robust to missing hand-crafted features. IJCNN 2025."
header:
  teaser: /assets/images/portfolio/gatsy-ndcg.png
---

[arXiv · IJCNN 2025](https://arxiv.org/abs/2311.00635){: .btn .btn--primary} [GitHub](https://github.com/difra100/GATSY-Music_Artist_Similarity){: .btn .btn--inverse}

## The challenge: subjectivity & data scarcity

Defining "similarity" between music artists is inherently subjective and difficult to quantify. Furthermore, existing GNN recommenders rely heavily on expensive, hand-crafted features (like audio statistics). When these features are unavailable, standard models struggle to find meaningful patterns, leading to poor analysis.

## The solution: attention-driven structural learning

I introduced **GATSY**, a GNN framework designed to learn artist similarities by integrating cultural and musicological context. Unlike traditional models, GATSY shifts reliance away from raw audio features, focusing instead on the **structural relationships between artists**.

- **Attention mechanism:** by leveraging multi-head attention, GATSY learns to weigh neighbor importance dynamically. This allows it to navigate heterophilic connections (where similar artists have different labels/music genres) more effectively than standard message passing.

<figure class="half">
  <img src="/assets/images/portfolio/gatsy-attention.png" alt="Attention-based aggregation in GATSY">
  <img src="/assets/images/portfolio/gatsy-tsne.png" alt="t-SNE of artist embeddings">
  <figcaption>Left: attention-weighted neighbour aggregation. Right: t-SNE of the learned artist embeddings.</figcaption>
</figure>

## The impact

- **State of the art:** GATSY outperformed GraphSAGE and other baselines (GCN, GIN) on both reduced and full datasets, achieving an **nDCG of 0.5664** (vs. 0.5023 for the best baseline).
- **Robustness:** while previous models lost up to ~75% of their performance when hand-crafted features were removed, GATSY dropped by **only 11%**, showing its ability to learn effectively from graph topology alone.
- **Data enrichment:** we augmented the existing OLGA dataset with new label information to better measure graph heterophily, contributing a richer benchmark to the research community.
- **Efficiency:** achieved these results while using **46% fewer parameters** than competing architectures like GraphSAGE.
- **Recommender system:** we show how GATSY can be used as a recommender system and how to easily include new artists in the graph without degrading recommendation quality.

![nDCG with random vs. hand-crafted features](/assets/images/portfolio/gatsy-ndcg.png){: .align-center style="max-width: 520px"}
