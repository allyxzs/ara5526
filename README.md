# 💦 ARA 5526 · Organizer · Water Saving

[![CI](https://github.com/allyxzs/ara5526/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5526/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5526/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5526/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5526/)

## About
A local-first, trilingual water agent for **Water Saving** in the **Organizer** role. Organize guests, RSVPs, tables and responsibilities.

- 💦 Getting started with Water Saving
- 💦 Water Saving routine
- 💦 Common Water Saving mistakes
- 💦 Water Saving review

## Screenshot
![ARA 5526 screenshot](docs/screenshot.png)

## Demo
![ARA 5526 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: general guidance that does not replace official agencies and professionals.

## Development
Crystal is the primary language: the tested core lives in `src/ara5526.cr` with specs in `spec/ara5526_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
