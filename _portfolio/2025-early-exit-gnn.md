---
title: "Early-Exit Graph Neural Networks"
permalink: /portfolio/early-exit-gnn/
date: 2025-05-23
venue: "Preprint"
role: "First author"
topics: [GNNs, Efficiency, Long-range]
authors: "Andrea Giuseppe Di Francesco, Maria Sofia Bucarelli, Franco Maria Nardini, Raffaele Perego, Nicola Tonellotto, Fabrizio Silvestri"
excerpt: "EEGNN: the first end-to-end differentiable framework that lets each node (or graph) halt inference the moment it is confident, on top of a stable SAS-GNN backbone."
header:
  teaser: /assets/images/portfolio/eegnn-architecture.png
links:
  - name: "Paper (arXiv)"
    url: "https://arxiv.org/abs/2505.18088"
    icon: "ai ai-arxiv"
---

{% include project-header.html %}

<div class="tldr"><b>TL;DR</b>Not every node needs a deep GNN. EEGNNs learn, end-to-end, <em>when</em> each node can stop, on top of a symmetry-based backbone that stays stable at any depth.</div>

<div class="stat-row">
  <div class="stat"><div class="stat__num">100×</div><div class="stat__label">fewer parameters than Co-GNN / Polynormer</div></div>
  <div class="stat"><div class="stat__num">+4%</div><div class="stat__label">on heterophilic & long-range benchmarks</div></div>
  <div class="stat"><div class="stat__num">O(1)</div><div class="stat__label">memory in depth</div></div>
</div>

![EEGNN architecture]({{ '/assets/images/portfolio/eegnn-architecture.png' | relative_url }})

## The challenge: the "depth dilemma"

Deep learning on graphs faces a difficult trade-off: shallow networks fail to capture long-range dependencies (*under-reaching*), while deep networks suffer from **over-smoothing** and **over-squashing**, or more generally vanishing gradients. Furthermore, fixed-depth architectures are inefficient: "easy" nodes simply do not require the same computational expense as "hard" nodes. Depth is a delicate hyperparameter.

## The solution: dynamic depth & stable dynamics

I proposed **EEGNN**, the first end-to-end differentiable framework that allows nodes to halt inference the moment they are confident, at **node or graph level**.

- **Smart exits:** I used a **Gumbel-Softmax** mechanism to let the network learn *when* to stop processing each node. Unlike existing early-exit models that rely on fixed heuristics, this allows the exit strategy to be learned end-to-end, based directly on the task loss.
- **Stable backbone (SAS-GNN):** to ensure deep layers remain useful, I introduced the **Symmetric-Anti-Symmetric (SAS)** backbone. This ODE-inspired architecture uses symmetric weights to induce attraction/repulsion (preventing smoothing) and anti-symmetric weights to preserve energy (preventing squashing), giving stable intermediate representations that support safe early exits.

<figure class="half">
  <img src="{{ '/assets/images/portfolio/eegnn-depth.png' | relative_url }}" alt="Accuracy vs. number of layers">
  <img src="{{ '/assets/images/portfolio/eegnn-exit-distribution.png' | relative_url }}" alt="Layer distribution of exited nodes">
  <figcaption>Left: SAS-GNN stays stable as depth grows. Right: distribution of the layers at which nodes exit.</figcaption>
</figure>

![Exit layers on Peptides-func and Peptides-struct]({{ '/assets/images/portfolio/eegnn-peptides-exits.png' | relative_url }}){: .align-center style="max-width: 560px"}

## The impact

- **Efficiency:** drastically reduced inference latency and energy costs by adaptively processing easier inputs with fewer layers.
- **Performance:** matched or outperformed complex attention-based and asynchronous models (up to **4% improvement**) on heterophilic and long-range benchmarks. Even when not beating the strongest baselines, EEGNNs consistently deliver favourable accuracy-efficiency trade-offs.
- **Scalability:** achieved these results with constant memory usage and significantly fewer parameters (**100× less**) than state-of-the-art competitors like Co-GNN or Polynormer.

I presented this work at the poster session of the **LOGML 2025** summer school at Imperial College London ([news]({{ '/news/2025/07/logml-summer-school/' | relative_url }})).
