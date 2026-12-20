---
title: "Energy-Guided Smoothness to Improve Robustness in Graph Classification"
permalink: /portfolio/energy-guided-robustness/
date: 2024-12-11
venue: "Preprint"
role: "Co-author"
topics: [GNNs, Label noise, Robustness]
authors: "Farooq Ahmad Wani, Maria Sofia Bucarelli, Andrea Giuseppe Di Francesco, Oleksandr Pryymak, Fabrizio Silvestri"
excerpt: "Why do GNNs resist noisy labels? We link robustness to Dirichlet energy and propose two smoothness-promoting training strategies."
teaser_style: none
links:
  - name: "Paper (arXiv)"
    url: "https://arxiv.org/abs/2412.08419"
    icon: "ai ai-arxiv"
---

{% include project-header.html %}

<div class="tldr"><b>TL;DR</b>GNNs are robust to label noise <em>because</em> they are smooth. Make that smoothness explicit and they become more robust, at no cost on clean data.</div>

## The question

Graph Neural Networks are powerful at graph classification, yet real-world datasets often contain **noisy labels**. When and why do GNNs fail under label noise, and what makes them robust when they succeed?

## What we found

- **Failure modes:** GNNs struggle to generalise under noise on **low-order graphs**, with **low label coverage**, or when the model is **over-parameterised**.
- **Robustness = smoothness:** we establish both empirical and theoretical links between GNN robustness and the reduction of the total **Dirichlet energy** of the learned node representations, which captures the hypothesised smoothness inductive bias of GNNs.

## What we propose

Two training strategies to enhance robustness:

1. A novel inductive bias in the weight matrices, obtained by **removing negative eigenvalues**, connected to Dirichlet energy minimisation.
2. Extending to GNNs a **loss penalty that promotes learned smoothness**.

Neither approach hurts performance in noise-free settings, supporting the hypothesis that the source of GNN robustness is their smoothness inductive bias.

This line of work on noisy graph labels also led to the **IJCNN 2025 Competition: Learning with Noisy Graph Labels** ([ResearchGate](https://www.researchgate.net/publication/397634203_IJCNN_2025_Competition_Learning_with_Noisy_Graph_Labels)).
