# Beamer Presentation Template

A self-contained Beamer presentation template built on the [Metropolis](https://github.com/matze/mtheme) theme with 16:9 aspect ratio, a semantic four-colour palette, TikZ progress bar, navigation buttons, and custom highlight boxes.

## Features

- **Metropolis theme** — clean, modern slide design at 16:9 / 12pt
- **Handout / presentation toggle** — comment one line to switch modes
- **Four-colour semantic palette** — blue (tasks), red (results), green (takeaways), purple (resources)
- **Per-part colour tracking** — itemize markers and progress bar colour follow `\currentpartcolor`
- **TikZ progress bar** — proportional fill in the footline, coloured by current part
- **Custom boxes** — `resultbox` (red), `takeawaybox` (green left-rule) via `tcolorbox`
- **Big question heading** — centred, underlined question prompt
- **Part title slides** — full-frame section dividers with tinted backgrounds
- **Navigation system** — hyperlinked buttons between main and backup slides
- **Custom title & thank-you pages** — TikZ-drawn, no Metropolis default frames
- **Backup slide section** — distinct muted styling, excluded from slide count
- **Makefile** — `pdf`, `handout`, `quick`, `clean` targets

## Requirements

### LaTeX Distribution

You need a full TeX Live or MacTeX installation with the following packages:

| Package                  | Purpose                           |
|--------------------------|-----------------------------------|
| `beamer`                 | Presentation document class       |
| `beamertheme-metropolis` | Metropolis theme                  |
| `pgf` / `tikz`          | Diagrams, progress bar, title page|
| `tcolorbox`              | Result and takeaway boxes         |
| `pgfplots`               | Plots (optional, loaded)          |
| `booktabs`               | Clean table rules                 |
| `appendixnumberbeamer`   | Exclude backup slides from count  |
| `etoolbox`               | LaTeX programming utilities       |
| `amsmath`, `amssymb`, `mathtools` | Mathematics              |

### Installation

#### macOS

Install [MacTeX](https://www.tug.org/mactex/) (full distribution, ~4 GB):

```sh
# Option 1: Download from https://www.tug.org/mactex/
# Option 2: Via Homebrew
brew install --cask mactex
```

After installation, open a new terminal so that `/Library/TeX/texbin` is on your `PATH`. Verify:

```sh
pdflatex --version
kpsewhich beamerthememetropolis.sty   # should print a path
```

If you prefer a smaller installation, use [BasicTeX](https://www.tug.org/mactex/morepackages.html) (~100 MB) and install missing packages manually:

```sh
brew install --cask basictex
# Open a new terminal, then:
sudo tlmgr update --self
sudo tlmgr install beamer metropolis pgf tcolorbox pgfplots booktabs \
  appendixnumberbeamer etoolbox mathtools environ trimspaces
```

#### Linux (Debian / Ubuntu)

```sh
sudo apt update
sudo apt install texlive-full
```

For a smaller footprint:

```sh
sudo apt install texlive-latex-base texlive-latex-recommended \
  texlive-latex-extra texlive-fonts-recommended texlive-science \
  texlive-pictures
```

Verify:

```sh
pdflatex --version
kpsewhich beamerthememetropolis.sty
```

#### Linux (Arch)

```sh
sudo pacman -S texlive
```

Or for a minimal setup: `sudo pacman -S texlive-basic texlive-latexrecommended texlive-latexextra texlive-pictures texlive-fontsrecommended texlive-mathscience`

#### Linux (Fedora)

```sh
sudo dnf install texlive-scheme-full
```

## Quick Start

```sh
# Clone (or use as GitHub template)
git clone https://github.com/YOUR_USERNAME/beamer-template.git
cd beamer-template

# Build the PDF
make pdf
# or directly:
pdflatex presentation.tex && pdflatex presentation.tex

# Build handout (no overlays)
make handout

# Clean build artifacts
make clean
```

## Usage

1. Open `presentation.tex`
2. Edit the metadata block (`\title`, `\author`, `\institute`, etc.)
3. Replace the example slides with your content
4. Keep the preamble commands you need; delete what you do not
5. Run `make pdf` to build

### Switching Between Presentation and Handout Mode

Near the top of `presentation.tex`, you will find two `\documentclass` lines. Uncomment the one you want:

```latex
% Presentation mode (overlays active):
\documentclass[12pt,aspectratio=169]{beamer}

% Handout mode (no overlays):
%\documentclass[12pt,aspectratio=169,handout]{beamer}
```

Or use `make handout`, which handles the swap automatically.

### Changing Part Colours

Before each group of slides, call:

```latex
\renewcommand{\currentpartcolor}{accent2}
```

This updates the progress bar, itemize markers, and any colour-aware commands.

### Adding Backup Slides

Place backup slides after `\appendix`. They automatically get muted styling and are excluded from the main slide count.

### Navigation Buttons

Link a main slide to a backup slide:

```latex
% On the main slide:
\backuplink{my-backup}{See details}

% On the backup slide:
\hypertarget{my-backup}{}
\begin{frame}{\backuptitle{Details}}
  ...
  \returnlink{main-label}{Back}
\end{frame}
```

## Repository Structure

```
presentation.tex   — Main presentation file (preamble + slides)
Makefile            — Build targets: pdf, handout, quick, clean
figures/            — Place your figures here (PDF or PNG)
LICENSE             — MIT
README.md           — This file
.gitignore          — LaTeX build artifacts
```

## Using as a GitHub Template

To make this a GitHub template repository:

1. Push to GitHub
2. Go to **Settings** > **General**
3. Check **Template repository**

Others can then click **Use this template** to create a new repo with this structure.

## Colour Reference

| Name      | Hex       | Role                     |
|-----------|-----------|--------------------------|
| `accent1` | `#1565C0` | Blue — tasks, questions  |
| `accent2` | `#C62828` | Red — results, alerts    |
| `accent3` | `#2E7D32` | Green — takeaways        |
| `accent4` | `#6A1B9A` | Purple — highlights      |

## License

MIT — see [LICENSE](LICENSE).
