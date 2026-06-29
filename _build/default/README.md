# Bubble Detector 🔴

A command-line tool written in OCaml that scores financial assets against classic bubble warning signs — inspired by frameworks used by economists like Robert Shiller and Jeremy Grantham.

## What it does

Given an asset's price history and a few qualitative flags, it runs 5 signal checks and returns a bubble risk score.

**Signals checked:**
- 📈 Parabolic Price Move — is the current price >2 standard deviations above the mean?
- 💸 Extreme Valuation — is the P/E ratio above 35?
- 🏦 Debt-Fuelled Speculation — is the rally being driven by borrowed money?
- 🛒 Retail Investor Frenzy — is there a surge in retail participation?
- 📣 Narrative Hype — is "this time is different" thinking widespread?

Each signal carries a weight (1–3). The final score determines the verdict:
- 🔴 HIGH BUBBLE RISK — 75%+ of signals firing
- 🟡 ELEVATED RISK — 45–74%
- 🟢 LOW RISK — below 45%

## Example output

```
Asset: Dot-com Era Tech
Score: 12 / 12 — HIGH BUBBLE RISK
  [FIRED] Parabolic Price Move
  [FIRED] Extreme Valuation (P/E)
  [FIRED] Debt-Fuelled Speculation
  [FIRED] Retail Investor Frenzy
  [FIRED] Narrative Hype

Asset: AI Infrastructure 2025
Score: 9 / 12 — HIGH BUBBLE RISK
  [FIRED] Parabolic Price Move
  [FIRED] Extreme Valuation (P/E)
  [  ok ] Debt-Fuelled Speculation
  [FIRED] Retail Investor Frenzy
  [FIRED] Narrative Hype
```

## Getting started

**Prerequisites:** OCaml 5.1.1+, opam, dune

```bash
# Install dependencies
opam install dune

# Build
dune build

# Run
dune exec bubble_detector
```

## Project structure

```
lib/bubble.ml      — types, signal detectors, scoring engine
bin/main.ml        — sample assets and entry point
```

## Built with

- [OCaml](https://ocaml.org/) — same language used in production at Jane Street
- [dune](https://dune.build/) — OCaml build system
