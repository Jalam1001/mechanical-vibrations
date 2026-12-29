# Mechanical Vibrations — The Teacher as Course Designer

What should a student be able to predict, change, and measure after reading an engineering lesson? This repository is a phone-first mechanical vibrations prototype by Javed Alam that explores how teachers can design, test, and publish their own interactive course material for students and independent learners. The prototype contains five chapters and six browser simulators, which serve as the working examples.

- **Live site:** https://jalam1001.github.io/mechanical-vibrations/
- **The study (HTML):** https://jalam1001.github.io/mechanical-vibrations/study/teacher-as-course-designer.html
- **The study (PDF):** https://jalam1001.github.io/mechanical-vibrations/study/teacher-as-course-designer.pdf

## Future Additions — Planned Engineering Modules

> **Placeholders only.** The four modules below are planned, upcoming work. None of them has been built yet, and there is nothing to open or run.

Chapter 4 ends by looking ahead to plates: floors, bridge decks, ship hulls and panels vibrate in two dimensions, their modes have nodal lines that can be made visible as Chladni patterns, and exact solutions exist only for a few shapes and supports. The planned modules take that step, from the closed-form beam solutions of Chapter 4 to numerical modal analysis of plates.

| Planned module | Status | What it will do |
| --- | --- | --- |
| **FEM-PLATE-1** — General 2D FEM / FDM Plate Eigen-Solvers | Planned · not yet built | Numerical modal analysis beyond analytical closed-form solutions: assemble the plate stiffness and mass matrices, solve the eigenproblem for the natural frequencies ωₙ and mode shapes, and show the nodal lines. |
| **FEM-PLATE-2** — Arbitrary Plate Geometries | Planned · not yet built | Extend the solvers from rectangles and circles to polygons, plates with cutouts, L-shapes and custom contours. |
| **FEM-PLATE-3** — Mixed & Elastic Boundary Conditions | Planned · not yet built | Combine free, clamped, simply supported and point-supported edges on one plate, add elastic (spring) edge supports, and include the center-clamped Chladni plate. |
| **FEM-PLATE-4** — Experimental Validation & Modal Comparison | Planned · not yet built | Compare the computed eigenmodes and natural frequencies with published benchmarks, such as Leissa's *Vibration of Plates* (NASA SP-160, 1969), and with laboratory measurements. |

### Why these modules belong here

- **An engineering home for the numerical work.** *Mechanical Vibrations* is kept as the engineering-grade home for rigorous numerical solvers, boundary-value problems, and course and laboratory teaching. Each module will state its physical model, its governing equations and boundary conditions, and a check on the result, in the same way as the existing chapters and simulators.
- **A companion for the visual side.** The visual and artistic side of plate vibration lives in the companion experience, [Psychedelic Visions — Cymatics](https://jalam1001.github.io/psychedelic-visions/#/cymatics), which focuses on interactive classical plates, free-edge Chladni art, audio reactivity and water cymatics. The two projects complement each other: one is for exploring and seeing the patterns, the other for computing and checking them.

## Chapters

| Chapter | Live URL |
| --- | --- |
| Chapter 1 — Introduction to Mechanical Vibrations | https://jalam1001.github.io/mechanical-vibrations/chapters/01-introduction.html |
| Chapter 2 — Analysis of Single-Degree-of-Freedom Systems | https://jalam1001.github.io/mechanical-vibrations/chapters/02-single-degree-of-freedom.html |
| Chapter 3 — Analysis of Two-Degree-of-Freedom Systems | https://jalam1001.github.io/mechanical-vibrations/chapters/03-two-degree-of-freedom.html |
| Chapter 4 — Transverse Vibration of Beams | https://jalam1001.github.io/mechanical-vibrations/chapters/04-beam-vibration.html |
| Chapter 5 — Earthquake Response of Structures | https://jalam1001.github.io/mechanical-vibrations/chapters/05-earthquake-response.html |

## Simulators

| Simulator | Pairs with | Live URL |
| --- | --- | --- |
| SIM-001 — Single-Degree-of-Freedom System | Chapter 2 | https://jalam1001.github.io/mechanical-vibrations/simulations/sdof_simulator_v5.html |
| SIM-002 — Two-Degree-of-Freedom Spring–Mass System | Chapter 3 | https://jalam1001.github.io/mechanical-vibrations/simulations/vibration_lab_v5.html |
| SIM-003 — Rolling Disk in a Spring-Supported Bowl | Chapter 3 | https://jalam1001.github.io/mechanical-vibrations/simulations/rolling_disk_simulator.html |
| SIM-004 — Beam Mode Simulator | Chapter 4 | https://jalam1001.github.io/mechanical-vibrations/simulations/beam_mode_simulator.html |
| SIM-005 — Footbridge Resonance | Chapter 4 | https://jalam1001.github.io/mechanical-vibrations/simulations/footbridge_resonance_simulator.html |
| SIM-006 — Earthquake Response Lab | Chapter 5 | https://jalam1001.github.io/mechanical-vibrations/simulations/earthquake_response_lab.html |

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
│   ├── 04-beam-vibration.html
│   └── 05-earthquake-response.html
├── simulations/
│   ├── sdof_simulator_v5.html          SIM-001
│   ├── vibration_lab_v5.html           SIM-002
│   ├── rolling_disk_simulator.html     SIM-003
│   ├── beam_mode_simulator.html        SIM-004
│   ├── footbridge_resonance_simulator.html  SIM-005
│   └── earthquake_response_lab.html     SIM-006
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
