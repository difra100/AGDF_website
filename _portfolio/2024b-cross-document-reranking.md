---
title: "Cross-Document Neural Re-Ranking via Query-Induced Subgraphs"
permalink: /portfolio/graph-neural-reranking/
date: 2024-06-17
venue: "AIxIA 2026"
role: "First author"
topics: [Information retrieval, GNNs, Re-ranking]
authors: "Andrea Giuseppe Di Francesco, Christian Maria Giannetti, Nicola Tonellotto, Fabrizio Silvestri"
excerpt: "Retrieved documents are not independent: a GNN re-ranks them over a sparse query-induced graph, at linear cost."
header:
  teaser: /assets/images/portfolio/gnrr-pipeline.png
links:
  - name: "Paper (arXiv)"
    url: "https://arxiv.org/abs/2406.11720"
    icon: "ai ai-arxiv"
  - name: "Code"
    url: "https://github.com/difra100/Graph-Neural-Re-Ranking-via-Corpus-Graph"
    icon: "fab fa-github"
---

{% include project-header.html %}

<div class="tldr tldr--msg"><b>The message</b><p><span class="tldr__k">Problem</span>Re-rankers score each retrieved document in isolation, even though documents retrieved for the same query support or contradict each other.</p><p><span class="tldr__k">Idea</span>Connect the candidates into a sparse, query-induced graph and let a GNN re-rank them using their neighbours, at linear cost.</p><p><span class="tldr__k">Result</span>+5.2% AP on hard queries (TREC-DLHard), where dense self-attention re-rankers actually get worse.</p></div>

<div class="stat-row">
  <div class="stat"><div class="stat__num">+5.2%</div><div class="stat__label">relative AP over TCT-ColBERT on TREC-DLHard</div></div>
  <div class="stat"><div class="stat__num">+9.0%</div><div class="stat__label">AP over a self-attention re-ranker</div></div>
  <div class="stat"><div class="stat__num">O(c·K)</div><div class="stat__label">online cost, vs O(K²) for self-attention</div></div>
</div>

![GNRR pipeline]({{ '/assets/images/portfolio/gnrr-pipeline.png' | relative_url }})

## The challenge: the isolation problem in ranking

Modern neural re-rankers are powerful, but they typically score query-document pairs **in isolation**. This neglects the broader context provided by the other documents in the candidate set: by ignoring how documents relate to one another, these models miss crucial signals that could refine the true relevance of a candidate. Self-attention re-rankers do model cross-document interactions, but at a **quadratic cost** in the number of candidates.

## The solution: context-aware ranking via graphs

I proposed **Graph Neural Re-Ranking (GNRR)**, which turns re-ranking into a graph learning problem.

- **Query-induced subgraphs:** from a **pre-computed semantic corpus graph**, GNRR extracts a sparse subgraph induced by the query's candidate documents, modeling their lexical and semantic relationships.
- **Hybrid scoring:** the architecture combines "individual" relevance signals (from TCT-ColBERT) with "local" structural signals propagated by a GNN, so a document's score is adjusted by the quality and relevance of its neighbours.
- **Linear scaling:** since the corpus graph has a fixed degree *c*, online cost is **O(c·K)** instead of the **O(K²)** of self-attention over *K* candidates.

## The impact

- **Hard queries:** on **TREC-DLHard**, the most challenging benchmark, GNRR achieves **+5.2% relative AP** over TCT-ColBERT and **+9.0% AP** over a self-attention re-ranker.
- **Complementary signal:** self-attention re-ranking actually *degrades* AP on DLHard (−3.5% vs. TCT-ColBERT), suggesting that sparse corpus-graph structure provides a re-ranking signal that dense self-attention fails to capture.
- **Architecture matters:** among the five GNN operators evaluated, the **GCN** variant is the only one that consistently improves over TCT-ColBERT across all three TREC benchmarks (DL19, DL20, DLHard).
- **Efficiency:** GNN models need fewer parameters and lower per-query latency than self-attention at K = 1000, with linear rather than quadratic scaling.
