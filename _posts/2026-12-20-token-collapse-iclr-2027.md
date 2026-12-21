---
title: "Token Collapse paper accepted at ICLR 2027"
date: 2026-12-20
tags: [paper, iclr]
header:
  teaser: /assets/images/portfolio/token-collapse-title.jpg
photos:
  - src: /assets/images/portfolio/token-collapse-title.jpg
    alt: "On the Token Collapse Phenomenon in Textual Graph Soft Prompting"
---

Happy to share that our paper **"On the Token Collapse Phenomenon in Textual Graph Soft Prompting"** has been accepted at **ICLR 2027**! 🎉

We show that in graph soft prompting (e.g. G-Retriever), the graph tokens collapse to nearly the same vector for every input: replacing them with the dataset mean or a token from another example barely changes accuracy, and a learned constant prompt that never sees the graph matches the original method. We trace the same failure in later methods, and propose a two-stage pipeline that yields informative, non-collapsed graph tokens.

Joint work with Rishabh Jain, Franco Maria Nardini, Nicola Tonellotto, Pietro Liò and Fabrizio Silvestri.

[Project page & video]({{ '/portfolio/token-collapse/' | relative_url }}){: .btn .btn--primary} [arXiv](https://arxiv.org/abs/2610.31572){: .btn .btn--inverse} [Code](https://github.com/difra100/Token_Collapse_KGQA){: .btn .btn--inverse}
