# Allelopathic Effects of Jacaranda mimosifolia on Amaranth Seedlings

![R](https://img.shields.io/badge/R-Statistical_Computing-276DC3?logo=r)
![ImageJ](https://img.shields.io/badge/ImageJ-Image_Analysis-00A98F)
![Biology](https://img.shields.io/badge/Plant_Physiology-Experimental_Biology-2E7D32)
![UNAM](https://img.shields.io/badge/UNAM-Faculty_of_Sciences-003B5C)

**Undergraduate Experimental Biology Project | November 2026**

Faculty of Sciences — National Autonomous University of Mexico (UNAM)

---

## 01. Project Overview

This project investigates the allelopathic effects of *Jacaranda mimosifolia* extracts on the germination and early development of amaranth seedlings.

The study combines experimental plant physiology, digital image analysis and statistical programming in R to investigate plant–plant chemical interactions and their influence on early growth.

## 02. Research Objectives

- Evaluate the effects of different extract concentrations on seed germination.
- Quantify changes in root and hypocotyl development.
- Compare physiological responses across experimental treatments.
- Apply statistical methods to investigate treatment differences.
- Evaluate the influence of experimental design on statistical inference.

## 03. Experimental Design

| Parameter | Description |
|---|---|
| Experimental approach | Controlled germination experiment |
| Extract source | Jacaranda mimosifolia |
| Target organism | Amaranth |
| Extract concentrations | 0%, 25%, 50%, 75%, 100% |
| Experimental units | 15 Petri dishes |
| Replicates per treatment | 3 |
| Total seeds | 150 |
| Germinated seedlings | 123 |
| Experimental duration | 14 days |
| Measurement units | Centimetres |
| Image analysis | ImageJ |
| Statistical software | R / RStudio |

## 04. Technical Toolkit

| Tool | Application |
|---|---|
| R | Statistical computing |
| RStudio | Analysis environment |
| ImageJ | Digital measurement of plant structures |
| tidyverse | Data manipulation |
| ggplot2 | Scientific visualisation |
| car | Statistical assumption testing |
| rstatix | Statistical comparisons |
| FSA | Dunn's multiple comparisons |
| lme4 | Mixed-effects modelling |
| emmeans | Estimated marginal means |
| LaTeX | Scientific writing and typesetting |

## 05. Statistical Methodology

The analytical workflow includes:

- Data preparation and descriptive statistics.
- Shapiro–Wilk normality tests.
- Levene's test for homogeneity of variance.
- One-way ANOVA and Welch's ANOVA.
- Kruskal–Wallis non-parametric tests.
- Dunn's post-hoc comparisons with Holm adjustment.
- Exploratory mixed-effects models.
- Binomial and quasibinomial modelling of germination.

The original report focuses on non-parametric comparisons.
Additional modelling approaches are included in the analysis script.

## 06. Experimental Results

### Germination Response

![Germination rate](germination.png)

### Root Growth Response

![Root growth](roots.png)

### Hypocotyl Growth Response

![Hypocotyl growth](hypocotyls.png)

### Comparative Dose–Response Analysis

![Comparative response](comparison.png)

### Descriptive statistics

| Extract concentration | Germination | Mean root length (cm) | Mean hypocotyl length (cm) |
|---|---:|---:|---:|
| Control (0%) | 83.33% | 4.071 | 3.615 |
| 25% | 83.33% | 0.780 | 3.480 |
| 50% | 80.00% | 0.615 | 2.990 |
| 75% | 86.67% | 1.399 | 2.736 |
| 100% | 76.67% | 0.953 | 2.144 |

### Key Findings

- Mean root length was approximately **81% lower** at the 25% extract concentration compared with the control.
- Germination rates ranged from 76.67% to 86.67%.
- Mean hypocotyl length decreased progressively with increasing extract concentration.
- Root growth exhibited a non-linear response across treatments.

## 07. Statistical Interpretation and Limitations

Seedlings grown within the same Petri dish shared experimental conditions and may exhibit correlated responses.

To explore the influence of the experimental unit, an additional sensitivity analysis was conducted using dish-level means.

| Response variable | Seedling-level p-value | Dish-level p-value |
|---|---:|---:|
| Germination | — | 0.881 |
| Root length | < 0.001 | 0.035 |
| Hypocotyl length | < 0.001 | 0.182 |

These exploratory Kruskal–Wallis comparisons highlight the importance of accounting for experimental independence.

The limited number of independent replicates per treatment should be considered when interpreting the results.

Future research could incorporate additional independent replicates and further evaluation of mixed-effects models.

## 08. Repository Contents

| File | Description |
|---|---|
| [analisis.R](analisis.R) | Original statistical analysis script |
| [review.R](review.R) | Supplementary statistical review |
| [datos_plantulas.csv](datos_plantulas.csv) | Individual seedling measurements |
| [germinacion_cajas.csv](germinacion_cajas.csv) | Dish-level germination data |
| [germinacion_semillas.csv](germinacion_semillas.csv) | Individual seed germination records |
| [dish_means.csv](dish_means.csv) | Experimental unit summaries |
| [seedling_means.csv](seedling_means.csv) | Treatment-level descriptive statistics |
| [jacaranda.Rproj](jacaranda.Rproj) | RStudio project |
| [report.pdf](report.pdf) | Original scientific report in Spanish |

## 09. Reproducibility

### Requirements

- R
- RStudio
- Required R packages listed in the original analysis script

### Running the original analysis

1. Download or clone this repository.
2. Open `jacaranda.Rproj` in RStudio.
3. Review the package installation instructions in `analisis.R`.
4. Execute the analysis from the repository root.

```r
source("analisis.R")
```

### Running the supplementary analysis

```r
source("review.R")
```

The supplementary script verifies dataset consistency,
calculates dish-level means and performs additional
non-parametric statistical comparisons.

### Execution Environment

Both analysis scripts were successfully executed
in Posit Cloud.

| Component | Version |
|---|---|
| R | 4.6.2 |
| Operating System | Ubuntu 24.04.5 LTS |
| tidyverse | 2.0.0 |
| ggplot2 | 4.0.5 |
| lme4 | 2.1-0 |
| lmerTest | 3.2-1 |
| emmeans | 2.0.5 |
| rstatix | 1.1.0 |
| FSA | 0.10.2 |

### Generated Outputs

The original analysis generates five figures,
including growth boxplots, germination rates
and statistical diagnostic plots.

The supplementary analysis generates:

- Dish-level summary statistics.
- Graphical comparisons of experimental units.
- Kruskal–Wallis statistical test results.

### Model Diagnostics

The binomial mixed-effects model for seed
germination produced a singular fit, confirmed
using `lme4::isSingular()`.

The estimated random-intercept variance for
Petri dishes was zero.

This finding highlights the importance of
evaluating model complexity, experimental
replication and statistical assumptions
when interpreting biological data.

## 10. Research Contributions

### Daniel Fernando Angulo Cerón

- Experimental design and implementation.
- Digital image analysis using ImageJ.
- Data processing and statistical programming in R.
- Scientific data visualisation.
- Statistical interpretation.
- Scientific writing and LaTeX typesetting.

### Project Authors

- Daniel Fernando Angulo Cerón
- Juan Antonio Jasso Moreno
- Jesús Armando López Soto

**Institution:** Universidad Nacional Autónoma de México (UNAM)

**Faculty:** Faculty of Sciences

**Course:** Plant Physiology

**Year:** 2026

---

## About the Author

**Daniel Fernando Angulo Cerón**

Biology student with interests in Earth observation, geospatial analysis, environmental data science, biodiversity conservation and international climate cooperation.

[LinkedIn Profile](https://www.linkedin.com/in/danielangulo95/)

---

*This repository documents an undergraduate educational project. The findings should be interpreted within the limitations of the experimental design.*
