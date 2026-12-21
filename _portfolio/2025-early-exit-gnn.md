---
title: "Early-Exit Graph Neural Networks"
permalink: /portfolio/early-exit-gnn/
date: 2025-05-23
venue: "Under review"
role: "First author"
topics: [GNNs, Adaptive depth, Long-range, Graph Neural ODEs]
authors: "Andrea Giuseppe Di Francesco, Maria Sofia Bucarelli, Franco Maria Nardini, Raffaele Perego, Nicola Tonellotto, Fabrizio Silvestri"
excerpt: "GNNs that decide, node by node, how deep to go, trained only on the task loss over a provably stable backbone."
header:
  teaser: /assets/images/portfolio/eegnn-sssp-exits.png
links:
  - name: "Paper (arXiv, earlier version)"
    url: "https://arxiv.org/abs/2505.18088"
    icon: "ai ai-arxiv"
---

{% include project-header.html %}

<div class="tldr tldr--msg"><b>The message</b><p><span class="tldr__k">Problem</span>How deep should a GNN be? Too shallow and information never arrives; too deep and representations degrade, and the right depth differs for every node and task.</p><p><span class="tldr__k">Idea</span>Let each node (or graph) decide <em>when to stop</em>, with exit heads trained only on the task loss, on top of SAS-GNN, a provably stable backbone whose intermediate states stay informative at any depth.</p><p><span class="tldr__k">Result</span>The model goes deep when the task needs it and exits early when it doesn't: state-of-the-art on long-range shortest paths (MAE 0.065, over 100× better than the budget-driven early-exit baseline).</p></div>

<div class="stat-row">
  <div class="stat"><div class="stat__num">0.065</div><div class="stat__label">MAE on ECHO <code>sssp</code>: best of all baselines (runner-up GRIT: 0.121)</div></div>
  <div class="stat"><div class="stat__num">&gt;100×</div><div class="stat__label">lower error than APGCN, the budget-driven early-exit GNN</div></div>
  <div class="stat"><div class="stat__num">O(1)</div><div class="stat__label">memory in depth, thanks to weight sharing</div></div>
</div>

## Why depth is a delicate hyperparameter

In a message-passing GNN, the number of layers decides how far information travels. Too few layers and a node never hears from the nodes it needs (*under-reaching*). Too many and representations degrade: they become all alike (*over-smoothing*) or distant information gets compressed through bottlenecks (*over-squashing*). The right depth is unknown in advance, and it differs from one node, graph and task to another.

Early exits sound like the natural fix: let each input stop when it is confident. But they only work if the intermediate layers are still informative, and standard GNNs do not stay stable when they go deep, even with residual connections:

<figure>
  <img src="{{ '/assets/images/portfolio/eegnn-depth-stability.png' | relative_url }}" alt="Accuracy versus number of layers on Texas for classic MPNNs and SAS-GNN" style="max-width: 640px; background: #fff; border-radius: 8px">
  <figcaption>Accuracy as depth grows on the heterophilic <code>Texas</code> graph. Classic MPNNs, with or without residual connections, degrade; SAS-GNN (dark blue) stays flat up to 50 layers.</figcaption>
</figure>

## What I built

1. **SAS-GNN, a stable backbone.** A weight-shared, ODE-inspired GNN that combines an **anti-symmetric** term (which keeps information from fading, so long-range signals survive) with a **symmetric** term (which lets neighbours attract *or* repel, so they don't collapse to the same vector under heterophily). I prove it is stable and non-dissipative while still inducing attraction and repulsion, so any layer can serve as a trustworthy exit point.
2. **EEGNN, learned exits.** At every layer, a small confidence head decides for each node (or each graph) whether to *exit* or *continue*. It is trained with a Straight-Through Gumbel-Softmax **only on the task loss**: no budget penalty, no hand-tuned thresholds. The exit probability also scales the update step (*Neural Adaptive Step*), so an exited node simply stops changing.

The depth budget *L* becomes an upper bound instead of a hyperparameter to tune: set it high, and the model decides how much of it to use.

## What we found

**It goes deep when the task needs it.** On the long-range `sssp` task (shortest paths), APGCN, which is trained to save compute, stops after ~8 steps and fails. EEGNN keeps propagating (median 11 steps, up to 40) and reaches the best error of all models.

<figure>
  <img src="{{ '/assets/images/portfolio/eegnn-sssp-exits.png' | relative_url }}" alt="Exit step distributions of APGCN and EEGNN on sssp" style="max-width: 640px; background: #fff; border-radius: 8px">
  <figcaption>Exit steps on <code>sssp</code> over four seeds: the budget-aware APGCN halts prematurely (MAE 6.73); EEGNN sustains deep propagation (MAE 0.065).</figcaption>
</figure>

**…and exits early when it doesn't.** On the same molecules, EEGNN learns different depths for different tasks: mostly two layers for `Peptides-func`, slightly deeper for `Peptides-struct`, in line with evidence that neither task really needs long-range propagation.

<figure>
  <img src="{{ '/assets/images/portfolio/eegnn-peptides-exits-v2.png' | relative_url }}" alt="Graph-level exit distributions on Peptides-func and Peptides-struct" style="max-width: 560px; background: #fff; border-radius: 8px">
</figure>

**The backbone matters.** Attaching the same exit heads to GCN, GAT or GraphSAGE gives erratic results as depth changes; on SAS-GNN they stay stable. On partial backbones (only the symmetric or only the anti-symmetric part), exits help on some datasets and hurt on others.

<figure>
  <img src="{{ '/assets/images/portfolio/eegnn-backbones.png' | relative_url }}" alt="Accuracy versus depth budget on Questions for early exits on different backbones" style="max-width: 560px; background: #fff; border-radius: 8px">
  <figcaption>Early exits on classic backbones vs. EEGNN, as the depth budget grows (<code>Questions</code>).</figcaption>
</figure>

**Competitive across the board.** On the ECHO long-range benchmark, EEGNN is the best model on `sssp` and SAS-GNN is third on `ecc`; graph transformers remain stronger on `diam`, as expected from global attention. On heterophilic node classification, SAS-GNN is the best model on `Questions` (79.6) without dropout, normalisation or bias, and with an order of magnitude fewer parameters than graph transformers.

<figure>
  <img src="{{ '/assets/images/portfolio/eegnn-echo-table.png' | relative_url }}" alt="ECHO benchmark results" style="max-width: 640px; background: #fff; border-radius: 8px">
  <figcaption>ECHO benchmark (lower is better). Red: best; blue: second; green: third.</figcaption>
</figure>

## Honest limits

As a graph neural ODE, the backbone forgoes dropout and normalisation, which are what drive accuracy on some benchmarks (e.g. `Amazon Ratings`, `PascalVOC-SP`). An oracle analysis also shows that a better exit policy could unlock much more accuracy (e.g. 51.5 → 68.4 on `Amazon Ratings`): closing that gap is the next step.

I first presented this work at the poster session of the **LOGML 2025** summer school at Imperial College London ([news]({{ '/news/2025/07/logml-summer-school/' | relative_url }})). The current version extends it with the ECHO long-range benchmark, OGB-scale experiments and a full theoretical analysis.
