---
title: "Early-Exit Graph Neural Networks"
order: 1
excerpt: "EEGNN: the first end-to-end differentiable framework that lets each node halt inference the moment it is confident."
header:
  teaser: /assets/images/portfolio/eegnn-architecture.png
links:
  - name: "arXiv"
    url: "https://arxiv.org/abs/2505.18088"
---

[arXiv](https://arxiv.org/abs/2505.18088){: .btn .btn--primary}

![EEGNN architecture](/assets/images/portfolio/eegnn-architecture.png)

## The challenge: the "depth dilemma"

Deep learning on graphs faces a difficult trade-off: shallow networks fail to capture long-range dependencies (*under-reaching*), while deep networks suffer from **over-smoothing** and **over-squashing**. Furthermore, fixed-depth architectures are inefficient: "easy" nodes simply do not require the same computational expense as "hard" nodes. Depth is a delicate hyperparameter.

## The solution: dynamic depth & stable dynamics

I proposed **EEGNN**, the first end-to-end differentiable framework that allows nodes to halt inference the moment they are confident.

- **Smart exits:** I used a **Gumbel-Softmax** mechanism to let the network learn *when* to stop processing each node. Unlike existing early-exit models that rely on fixed heuristics, this allows the exit strategy to be learned end-to-end, based directly on the task loss.
- **Stable backbone (SAS-GNN):** to ensure deep layers remain useful, I introduced the **Symmetric-Anti-Symmetric (SAS)** backbone. This ODE-inspired architecture uses symmetric weights to induce attraction/repulsion (preventing smoothing) and anti-symmetric weights to preserve energy (preventing squashing).

<figure class="half">
  <img src="/assets/images/portfolio/eegnn-depth.png" alt="Accuracy vs. number of layers">
  <img src="/assets/images/portfolio/eegnn-exit-distribution.png" alt="Layer distribution of exited nodes">
  <figcaption>Left: SAS-GNN stays stable as depth grows. Right: distribution of the layers at which nodes exit.</figcaption>
</figure>

![Exit layers on Peptides-func and Peptides-struct](/assets/images/portfolio/eegnn-peptides-exits.png){: .align-center style="max-width: 560px"}

## The impact

- **Efficiency:** drastically reduced inference latency and energy costs by adaptively processing easier inputs with fewer layers.
- **Performance:** matched or outperformed complex attention-based and asynchronous models (up to **4% improvement**) on heterophilic and long-range benchmarks.
- **Scalability:** achieved these results with constant memory usage and significantly fewer parameters (**100× less**) than state-of-the-art competitors like Co-GNN or Polynormer.
