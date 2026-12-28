# Mechanical Vibrations — The Teacher as Course Designer

What should a student be able to predict, change, and measure after reading an engineering lesson? This repository is a phone-first mechanical vibrations prototype by Javed Alam that explores how teachers can design, test, and publish their own interactive course material for students and independent learners. The prototype contains four chapters and five browser simulators, which serve as the working examples.

- **Live site:** https://jalam1001.github.io/mechanical-vibrations/
- **The study (HTML):** https://jalam1001.github.io/mechanical-vibrations/study/teacher-as-course-designer.html
- **The study (PDF):** https://jalam1001.github.io/mechanical-vibrations/study/teacher-as-course-designer.pdf

## Chapters

| Chapter | Live URL |
| --- | --- |
| Chapter 1 — Introduction to Mechanical Vibrations | https://jalam1001.github.io/mechanical-vibrations/chapters/01-introduction.html |
| Chapter 2 — Analysis of Single-Degree-of-Freedom Systems | https://jalam1001.github.io/mechanical-vibrations/chapters/02-single-degree-of-freedom.html |
| Chapter 3 — Analysis of Two-Degree-of-Freedom Systems | https://jalam1001.github.io/mechanical-vibrations/chapters/03-two-degree-of-freedom.html |
| Chapter 4 — Transverse Vibration of Beams | https://jalam1001.github.io/mechanical-vibrations/chapters/04-beam-vibration.html |

## Simulators

| Simulator | Pairs with | Live URL |
| --- | --- | --- |
| SIM-001 — Single-Degree-of-Freedom System | Chapter 2 | https://jalam1001.github.io/mechanical-vibrations/simulations/sdof_simulator_v5.html |
| SIM-002 — Two-Degree-of-Freedom Spring–Mass System | Chapter 3 | https://jalam1001.github.io/mechanical-vibrations/simulations/vibration_lab_v5.html |
| SIM-003 — Rolling Disk in a Spring-Supported Bowl | Chapter 3 | https://jalam1001.github.io/mechanical-vibrations/simulations/rolling_disk_simulator.html |
| SIM-004 — Beam Mode Simulator | Chapter 4 | https://jalam1001.github.io/mechanical-vibrations/simulations/beam_mode_simulator.html |
| SIM-005 — Footbridge Resonance | Chapter 4 | https://jalam1001.github.io/mechanical-vibrations/simulations/footbridge_resonance_simulator.html |

## Repository layout

```
.
├── index.html                 Home page: title, abstract of the study, experiment cards, chapter list, simulation library
├── study/
│   ├── teacher-as-course-designer.html   The study, "The Teacher as Course Designer" (editable source)
│   ├── teacher-as-course-designer.pdf    PDF generated from the study HTML
│   └── build-pdf.sh                      Regenerates the PDF from the study HTML
├── chapters/
│   ├── 01-introduction.html
│   ├── 02-single-degree-of-freedom.html
│   ├── 03-two-degree-of-freedom.html
│   └── 04-beam-vibration.html
├── simulations/
│   ├── sdof_simulator_v5.html          SIM-001
│   ├── vibration_lab_v5.html           SIM-002
│   ├── rolling_disk_simulator.html     SIM-003
│   ├── beam_mode_simulator.html        SIM-004
│   └── footbridge_resonance_simulator.html  SIM-005
├── assets/
│   ├── css/site.css           Shared top navigation, skip link (scoped under .site-nav / .site-skip)
│   ├── fonts/                 Noto Sans Math, used only when printing the study PDF
│   ├── favicon.svg            Oscillation-mark favicon
│   └── illustrations/         Reserved for figures
└── references/                Reserved for references
```

## Study source and PDF

The editable source of “The Teacher as Course Designer” is the HTML article, `study/teacher-as-course-designer.html`. The PDF `study/teacher-as-course-designer.pdf` is generated from that HTML, so both stay on the same revision.

Regenerate the PDF after editing the HTML:

```bash
study/build-pdf.sh
```

The script uses headless Chrome/Chromium (`--print-to-pdf`, no browser header or footer) and Letter pages. The study’s print stylesheet hides the site navigation, the skip link, the “Download the study as PDF” button, and the page footer, and loads `assets/fonts/NotoSansMath-Regular.ttf` so the MathML Greek letters embed in the PDF. The download link sits in the title block, under the date, not in the navigation bar.

## Navigation

Every page carries the same small top navigation: **Home**, **The study**, **Chapters**, **Simulators**. Chapters also show previous/next chapter links. Each simulator shows a "Back to Chapter N" link. Chapters 2 and 3 link to the study with "How this course was designed".

## Publishing

The site is served by GitHub Pages from the `main` branch root (`.nojekyll` is present). Pushing to `main` publishes the site.
