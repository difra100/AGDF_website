---
title: "Graph Neural Re-Ranking via Corpus Graph"
order: 4
excerpt: "GNRR: re-ranking documents with GNNs over query-induced corpus subgraphs to capture cross-document interactions."
header:
  teaser: /assets/images/portfolio/gnrr-pipeline.png
---

[arXiv](https://arxiv.org/pdf/2406.11720){: .btn .btn--primary}

![GNRR pipeline](/assets/images/portfolio/gnrr-pipeline.png)

## The challenge: the isolation problem in ranking

Modern neural re-rankers are powerful, but they typically suffer from a major limitation: they evaluate query-document pairs **in isolation** (univariate scoring). This means they neglect the broader context provided by the distribution of other documents in the list. By ignoring how documents relate to one another, these models miss crucial signals that could refine the true relevance of a candidate.

## The solution: context-aware ranking via graphs

I proposed **Graph Neural Re-Ranking (GNRR)**, a pipeline that transforms the re-ranking task into a graph learning problem.

- **Corpus subgraphs:** instead of processing a flat list, GNRR constructs a **query-induced corpus subgraph**, modeling the relationships between candidate documents based on both lexical and semantic similarities.
- **Hybrid scoring:** the architecture combines traditional "individual" relevance signals (from TCT-ColBERT) with "local" structural signals extracted by a GNN. This allows the model to adjust a document's score based on the quality and relevance of its neighbors.

## The impact

- **Performance boost:** integrating the GNN module led to a **5.8% relative improvement in Average Precision** on the TREC-DL19 benchmark compared to the strong TCT-ColBERT baseline.
- **Broad effectiveness:** validated across multiple datasets (TREC-DL19, DL20, and DL-Hard), showing that capturing cross-document interactions consistently enhances ranking quality.
- **Versatility:** the pipeline is agnostic to the specific GNN architecture, showing improvements with various backbones like GCN, GraphSAGE, and GAT.
