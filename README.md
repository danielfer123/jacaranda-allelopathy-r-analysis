# Jacaranda extract and amaranth seedlings
UNAM · Plant physiology coursework · November 2026

Daniel Fernando Angulo Cerón, Juan Antonio Jasso Moreno and Jesús Armando López Soto.
Daniel contributed to design and execution, ImageJ measurement, R programming, analysis, figures and report preparation in LaTeX.

## Question
How did germination and seedling length vary across five extract concentrations after two weeks? Each concentration had three Petri dishes with ten seeds each. Of 150 seeds, 123 germinated. At 25% extract, mean root length across germinated seedlings was 0.78 cm versus 4.07 cm in the control.

## Run the supplementary review
Open jacaranda.Rproj and run `source("review.R")` or run `Rscript review.R` from the project root. Base R checks dish counts, summarises lengths, tests dish-level outcomes and plots dish means. The reference CSV files in results were calculated independently in Python. The supplementary R code has not been runtime-tested.

## Files
- data/germinacion_semillas.csv — one row per seed. Semilla is the within-dish index and Germino indicates germination (1 = yes).
- data/germinacion_cajas.csv — dish totals planted, germinated and ungerminated, with germination percentage.
- data/datos_plantulas.csv — germinated seedlings only. Raiz and Hipocotilo are ImageJ lengths in cm. Plantula indexes seedlings within a dish. Do not assume it matches Semilla.
- Concentracion is extract percentage, Replica is the replicate number and Caja identifies the dish.
- report/report.pdf — original Spanish group report.
- original/analisis.R — original Spanish coursework script. Run separately from data/ after reviewing its automatic package installation step. It includes additional exploratory models.

## Interpretation
The original report tests individual lengths. Seedlings share dishes. As a sensitivity check, using one mean per dish gives approximate Kruskal–Wallis p-values of 0.035 for roots and 0.182 for hypocotyls. Germination by dish gives 0.881. These exploratory omnibus tests have just three dishes per group and do not establish pairwise differences. No licence for redistribution is specified.
