# AlphaOmega-Reporter-App

`alphaomega-reporter-app` is the interactive desktop application for custom AlphaOmega data visualization on macOS. It depends on the separate `AlphaOmega-Reporter` core package for loading, analysis, and PDF generation.

## Scope

- Case-directory browser and trajectory/depth selection
- Interactive MER preview controls
- Interactive LFP heatmap and bandpower visualization
- Report-builder UI backed by the core `alphaomega-reporter` package
- macOS app packaging with PyInstaller

## Install

Install the core package first, then the app:

```bash
python -m pip install -e ../AlphaOmega-Reporter
python -m pip install -e '.[dev,build]'
```

Optional performance extra:

```bash
python -m pip install -e '.[performance]'
```

Launch from source:

```bash
ao-reporter-gui
```

## macOS Build

Build the `.app` bundle:

```bash
make macos-build
```

Artifacts are written to `dist/`.

## Development

Validation:

```bash
make lint
make test
```

This repo intentionally does not duplicate the CLI/reporting engine. Shared logic belongs in the separate `AlphaOmega-Reporter` repo.
