---
title: "Link Prediction with Physics-Inspired Graph Neural Networks"
permalink: /portfolio/link-prediction-pignn/
date: 2024-02-22
venue: "IJCNN 2025"
role: "First author"
topics: [GNNs, Link prediction, Heterophily]
authors: "Andrea Giuseppe Di Francesco, Francesco Caso, Maria Sofia Bucarelli, Fabrizio Silvestri"
excerpt: "Predicting links when connected nodes are different: GNNs as gradient flows that can attract or repel, with links read from edge gradients."
header:
  teaser: /assets/images/portfolio/graff-lp-auc.png
links:
  - name: "Paper (arXiv)"
    url: "https://arxiv.org/abs/2402.14802"
    icon: "ai ai-arxiv"
  - name: "Code"
    url: "https://github.com/difra100/Link_Prediction_with_PIGNN_IJCNN"
    icon: "fab fa-github"
---

{% include project-header.html %}

<div class="tldr tldr--msg"><b>The message</b><p><span class="tldr__k">Problem</span>GNNs predict links well when connected nodes are similar (homophily), but fail when connected nodes are <em>different</em> (heterophily).</p><p><span class="tldr__k">Idea</span>Treat GNN layers as a physical gradient flow that can attract <em>or</em> repel neighbours, and read links out from the edge gradients.</p><p><span class="tldr__k">Result</span>A simple, constant-parameter model that beats far heavier subgraph methods (ELPH, NCNC) by up to 12.4% on heterophilic graphs.</p></div>

<div class="stat-row">
  <div class="stat"><div class="stat__num">3 / 4</div><div class="stat__label">heterophilic datasets where it beats all baselines</div></div>
  <div class="stat"><div class="stat__num">+12.4%</div><div class="stat__label">over subgraph methods (ELPH, NCNC)</div></div>
  <div class="stat"><div class="stat__num">+65.5%</div><div class="stat__label">on the new edge-gradient separation metric</div></div>
</div>

## The challenge: the heterophily gap

Standard Graph Neural Networks rely on message passing, which tends to make connected nodes look similar (**over-smoothing**). This is a major issue for **heterophilic graphs** (e.g., dating apps or transaction networks, where connected nodes differ). While physics-inspired models exist for node classification, applying them to **link prediction**, where the underlying reason for a connection might be latent, remained an unsolved challenge.

## The solution: gradient flows & a novel readout

I developed **GRAFF-LP**, a framework that treats GNN layers as a discretization of a gradient flow, minimizing a learnable energy function.

- **Physics-inspired backbone:** the model uses symmetric weights, ensuring interpretable behavior. I proved that GRAFF-LP dynamically induces attraction (for similar nodes) and repulsion (for dissimilar nodes).
- **Gradient-based readout:** I introduced a novel readout function based on **edge gradients** rather than raw node features. Unlike the standard Hadamard product, this function directly quantifies the "potential" of a query link, allowing the model to explicitly learn to separate existing edges from non-existing ones based on their gradient dynamics.

<figure class="half">
  <img src="{{ '/assets/images/portfolio/graff-lp-gradients-minesweeper.png' | relative_url }}" alt="Edge gradient distribution on minesweeper">
  <img src="{{ '/assets/images/portfolio/graff-lp-gradients-questions.png' | relative_url }}" alt="Edge gradient distribution on questions">
  <figcaption>GRAFF-LP progressively separates the gradients of positive and negative edges across layers.</figcaption>
</figure>

## The impact

- **State of the art:** outperformed baselines in 3 out of 4 heterophilic datasets (including Roman Empire and Amazon Ratings), consistently ranking in the top 2 and surpassing complex subgraph-based methods like ELPH and NCNC (improvements up to **12.4%**).
- **New metric:** I proposed a new metric based on edge gradients to measure how well a model separates true links from false ones. It revealed that GRAFF-LP, thanks to its physics priors, learns to distinguish edges by separating their gradients, and optimizes this metric more effectively than any other model (up to **65.52%** improvement).
- **Universal improvement:** the proposed readout function improved the performance of other baseline models as well, showing it captures fundamental signal properties that standard readouts miss.
- **Efficiency:** achieved these results while remaining the **lightest model in its class**, with constant parameter complexity regardless of depth via weight sharing.

![AUC comparison]({{ '/assets/images/portfolio/graff-lp-auc.png' | relative_url }}){: .align-center style="max-width: 520px"}

Presented at **IJCNN 2025** in Rome ([news]({{ '/news/2025/06/ijcnn-2025/' | relative_url }})).
