# numerics.kaust.edu.sa update checklist

Reviewed 2026-11-26 against the live site (identical to `html/` in this repo,
last commit 2025-04-15). Publications compared against
https://www.davidketcheson.info/publications.html.

## Publications (`html/publications.html`)

### Missing entirely
- [x] Optimized linear multistep methods for stiff problems — Jensen, Ketcheson, Lóczi, *Numerical Algorithms* (2026)
- [x] Conserving mass, momentum, and energy for the BBM, KdV, and NLS equations — Ranocha, Ketcheson, *SISC* 48(4):A2314–A2341 (2026)
- [x] A Hyperbolic Approximation of the Nonlinear Schrödinger Equation — Biswas, Busaleh, Ketcheson, Muñoz-Moncayo, Rajvanshi, *Stud. Appl. Math.* 155(4):e70129 (2025)
- [x] Asymptotic-preserving and energy-conserving methods for a hyperbolic approximation of the BBM equation — Bleecke, Biswas, Ketcheson, Ranocha, Schütz, *Commun. Appl. Math. Comput.* (2025)
- [x] Preprint: High-order mass- and energy-conserving methods for NLS and its hyperbolization — arXiv:2510.14335
- [x] Preprint: Mass-conserving and energy-balancing schemes for Schrödinger–Poisson — arXiv:2604.05940
- [x] Preprint: Adaptive, efficient, and scalable water wave modeling with dispersive hyperbolic systems — arXiv:2606.12162
- [x] Preprint: Asymptotic-preserving exponential integrators for the hyperbolic KdV system — arXiv:2609.22864
- [x] Preprint: Compartmental epidemiological models with infection-driven immune escape — arXiv:2610.01111
- [x] Preprint: A hyperbolic NLS system in multiple spatial dimensions — arXiv:2611.03642
- [x] (Older) Preprint: Positivity preservation of implicit discretizations of the advection equation — Hadjimichael, Ketcheson, Lóczi (2021) — on personal site, not on group site

### Listed as preprints but now published
- [x] Solitary wave formation in the compressible Euler equations → *Multiscale Model. Simul.* 24(1):187–213
- [x] Homogenized equations for isentropic gas in a pipe… → *Commun. Math. Sci.* (2026)

### Citation details to fill in
- [x] Explicit RK methods that alleviate order reduction → add 63(4):1398–1426
- [x] Traveling-wave solutions … hyperbolic approximation of KdV → 103(3):90, year 2025 (group site says 2024)
- [x] Dispersive effective equation … periodic bathymetry → add volume 1
- [x] "Multiscale Modeling \& Simulation" → stray backslash in rendered text
- [x] "Schrodinger" → "Schrödinger" (multiple-relaxation ImEx paper)

### Process
- [x] Stopped using `html/numerics.bib`: deleted it and `publications.template`, and removed the bib step from `makesite.py`; `publications.html` is now edited directly; later retired `makesite.py`, `index.template`, `old_news.template`, and `news.txt` (no build step)

## Home page (`html/index.html`)
- [x] "What's new": newest item is from April 2025; add recent papers/preprints
- [x] "What's new": "Preprints on …" → "Preprint on …" (one paper)
- [x] Focus-area list: consider adding hyperbolic approximations of dispersive
      equations (NLS, KdV, BBM), the main theme of the 2025–26 work
- [x] Footer: "© 2011-2023"

## People (`html/people.html`)
- [ ] Confirm current members (Rajvanshi, Muñoz, Busaleh, Barrios); add anyone new
      (e.g., co-authors on recent papers who are group members, if any)
- [x] Move anyone who has graduated/left to "Former group members"
- [x] Busaleh MS thesis title "Isothermal" confirmed correct (KAUST repository, handle 10754/693753)
- [x] Remove KAUST email addresses for former members (Liu, Alamri, Biswas)
- [x] "IIT Kaunpur" → "IIT Kanpur" (two places)
- [x] "Next postion" → "Next position" (Hadjimichael)
- [x] Check "Current position" lines for alumni (Hadjimichael, Fekete, Ranocha,
      Quezada, Alghamdi, Ahmadia)
- [x] Biswas: "Next position" and "Current position" are identical; keep one
- [x] Ranocha entry: missing `<br>` between lines; image uses `hspace="250"`

## Your title (inconsistent across three pages)
- [x] `index.html`: "Professor"
- [x] `people.html`: "Associate Professor"
- [x] `ketcheson.html`: "Assistant Professor" (also research interests there date from ~2011)

## Research (`html/research.html`)
- [x] Broken image: `//www.davidketcheson.info/assets/paper_images/ketcheson2021numerical.png` returns 404
- [x] Broken link: `<a href"http://arxiv.org/abs/2103.09664">` (missing `=`)
- [x] "robsustness" → "robustness"
- [ ] Example projects are all 2019–2021; add recent work (hyperbolized dispersive
      equations, conservative methods for NLS/KdV/BBM, epidemiology)
- [x] Stray `</ul>` and unclosed `<p>` in the software section

## Software (`html/software.html`)
- [x] BSeries.jl description is a copy of NodePy's ("written in Python"); write a real one
- [x] Heading "bseries.jl" → "BSeries.jl" (also in the home-page sidebar)
- [x] Multiple `<body>` tags inside the page body

## Open positions (`html/openings.html`)
- [x] Removed: no longer recruiting. Deleted `openings.html` and `topics/`, and removed all links and recruiting text.
      `publish.sh` now deletes them from its server; the GitLab CI deployment drops them automatically.

## Site-wide
- [x] Footers: most pages say "© 2011 David Ketcheson and Matteo Parsani"; index says "2011-2023"
- [x] `html/people.html.orig` is published by `publish.sh` (rsync of the whole folder)
- [ ] Old repo `numerics-website-new` (GitHub `ketch/numerics-website-new`, last commit 2021)
      is stale; consider archiving it to avoid confusion
