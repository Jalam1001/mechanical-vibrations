# Mechanical Vibrations — The Teacher as Course Designer

What should a student be able to predict, change, and measure after reading an engineering lesson? This repository is a phone-first mechanical vibrations prototype by Javed Alam that explores how teachers can design, test, and publish their own interactive course material for students and independent learners. The prototype contains three chapters and three browser simulators, which serve as the working examples.

- **Live site:** https://jalam1001.github.io/mechanical-vibrations/
- **The study (HTML):** https://jalam1001.github.io/mechanical-vibrations/study/teacher-as-course-designer.html
- **The study (PDF):** *not yet published — the PDF file was not included with the uploaded study HTML*

## Chapters

| Chapter | Live URL |
| --- | --- |
| Chapter 1 — Introduction to Mechanical Vibrations | https://jalam1001.github.io/mechanical-vibrations/chapters/01-introduction.html |
| Chapter 2 — Analysis of Single-Degree-of-Freedom Systems | https://jalam1001.github.io/mechanical-vibrations/chapters/02-single-degree-of-freedom.html |
| Chapter 3 — Analysis of Two-Degree-of-Freedom Systems | https://jalam1001.github.io/mechanical-vibrations/chapters/03-two-degree-of-freedom.html |

## Simulators

| Simulator | Pairs with | Live URL |
| --- | --- | --- |
| SIM-001 — Single-Degree-of-Freedom System | Chapter 2 | https://jalam1001.github.io/mechanical-vibrations/simulations/sdof_simulator_v5.html |
| SIM-002 — Two-Degree-of-Freedom Spring–Mass System | Chapter 3 | https://jalam1001.github.io/mechanical-vibrations/simulations/vibration_lab_v5.html |
| SIM-003 — Rolling Disk in a Spring-Supported Bowl | Chapter 3 | https://jalam1001.github.io/mechanical-vibrations/simulations/rolling_disk_simulator.html |

## Repository layout

```
.
├── index.html                 Home page: title, abstract of the study, experiment cards, chapter list, simulation library
├── study/
│   └── teacher-as-course-designer.html   The study, "The Teacher as Course Designer"
├── chapters/
│   ├── 01-introduction.html
│   ├── 02-single-degree-of-freedom.html
│   └── 03-two-degree-of-freedom.html
├── simulations/
│   ├── sdof_simulator_v5.html          SIM-001
│   ├── vibration_lab_v5.html           SIM-002
│   └── rolling_disk_simulator.html     SIM-003
├── assets/
│   ├── css/site.css           Shared top navigation, skip link (scoped under .site-nav / .site-skip)
│   ├── favicon.svg            Oscillation-mark favicon
│   └── illustrations/         Reserved for figures
└── references/                Reserved for references
```

## Navigation

Every page carries the same small top navigation: **Home**, **The study**, **Chapters**, **Simulators**. Chapters also show previous/next chapter links. Each simulator shows a "Back to Chapter N" link. Chapters 2 and 3 link to the study with "How this course was designed".

## Publishing

The site is served by GitHub Pages from the `main` branch root (`.nojekyll` is present). Pushing to `main` publishes the site.
