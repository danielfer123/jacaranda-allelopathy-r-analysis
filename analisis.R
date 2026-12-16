# =====================================================================
# Efecto alelopático de Jacaranda mimosifolia sobre amaranto
# Análisis en RStudio  |  Guía: ejecuta un bloque a la vez (Ctrl+Enter)
# =====================================================================
# PASO 0. Pon los 3 CSV en la misma carpeta que este script y
#         en RStudio: Session > Set Working Directory > To Source File Location

# ---------- 1. PAQUETES (solo la primera vez se instalan) -------------
paquetes <- c("tidyverse", "car", "rstatix", "FSA", "lme4", "lmerTest", "emmeans")
nuevos <- paquetes[!paquetes %in% installed.packages()[, "Package"]]
if (length(nuevos)) install.packages(nuevos)
invisible(lapply(paquetes, library, character.only = TRUE))

# ---------- 2. DATOS ---------------------------------------------------
plantulas <- read_csv("datos_plantulas.csv")      # 1 fila por plántula germinada
cajas     <- read_csv("germinacion_cajas.csv")    # 1 fila por caja de Petri
semillas  <- read_csv("germinacion_semillas.csv") # 1 fila por semilla (Germino = 1/0)

# La concentración debe ser FACTOR para el ANOVA
plantulas <- plantulas %>% mutate(Conc = factor(Concentracion, levels = c(0, 25, 50, 75, 100)),
                                  Caja = factor(Caja))
cajas     <- cajas     %>% mutate(Conc = factor(Concentracion, levels = c(0, 25, 50, 75, 100)))
semillas  <- semillas  %>% mutate(Conc = factor(Concentracion, levels = c(0, 25, 50, 75, 100)),
                                  Caja = factor(Caja))
dir.create("resultados", showWarnings = FALSE)

# ---------- 3. DESCRIPTIVOS -------------------------------------------
desc <- plantulas %>% group_by(Conc) %>%
  summarise(n = n(),
            Raiz_media = mean(Raiz), Raiz_DE = sd(Raiz), Raiz_EE = sd(Raiz) / sqrt(n()),
            Hip_media = mean(Hipocotilo), Hip_DE = sd(Hipocotilo), Hip_EE = sd(Hipocotilo) / sqrt(n()))
print(desc)

# ---------- 4. FUNCIÓN: supuestos + ANOVA + alternativas + post hoc ---
analiza <- function(dato, variable) {
  cat("\n=====================", variable, "=====================\n")
  dato$y <- dato[[variable]]
  mod <- aov(y ~ Conc, data = dato)

  # --- 4a. SUPUESTOS ---
  cat("\n-- Normalidad de residuos (Shapiro-Wilk): p > 0.05 = normal\n")
  print(shapiro.test(residuals(mod)))
  cat("\n-- Homogeneidad de varianzas (Levene): p > 0.05 = homogéneas\n")
  print(leveneTest(y ~ Conc, data = dato, center = median))
  cat("\n-- Bartlett (sensible a no normalidad)\n")
  print(bartlett.test(y ~ Conc, data = dato))

  png(paste0("resultados/supuestos_", variable, ".png"), width = 1400, height = 700, res = 150)
  par(mfrow = c(1, 2))
  qqnorm(residuals(mod), main = paste("Q-Q residuos:", variable)); qqline(residuals(mod))
  plot(fitted(mod), residuals(mod), xlab = "Valores ajustados", ylab = "Residuos",
       main = "Residuos vs ajustados"); abline(h = 0, lty = 2)
  dev.off()

  # --- 4b. ANOVA de una vía (lo que pidió la maestra) ---
  cat("\n-- ANOVA de una vía\n"); print(summary(mod))
  cat("\n-- Post hoc Tukey HSD (válido solo si se cumplen los supuestos)\n")
  print(TukeyHSD(mod))

  # --- 4c. ALTERNATIVAS ROBUSTAS (si fallan los supuestos) ---
  cat("\n-- ANOVA de Welch (varianzas desiguales)\n")
  print(oneway.test(y ~ Conc, data = dato, var.equal = FALSE))
  cat("\n-- Post hoc Games-Howell\n")
  print(games_howell_test(dato, y ~ Conc))

  cat("\n-- Kruskal-Wallis (no paramétrico)\n")
  print(kruskal.test(y ~ Conc, data = dato))
  cat("\n-- Post hoc Dunn (ajuste Holm)\n")
  print(dunnTest(y ~ Conc, data = dato, method = "holm"))

  # --- 4d. Versión con log() ---
  cat("\n-- Con log(y): Shapiro y Levene\n")
  modlog <- aov(log(y) ~ Conc, data = dato)
  print(shapiro.test(residuals(modlog)))
  print(leveneTest(log(y) ~ Conc, data = dato, center = median))

  # --- 4e. Gráfico ---
  g <- ggplot(dato, aes(Conc, y)) +
    geom_boxplot(outlier.shape = NA, fill = "grey90") +
    geom_jitter(width = 0.15, alpha = 0.6) +
    stat_summary(fun = mean, geom = "point", shape = 18, size = 4, colour = "darkgreen") +
    labs(x = "Concentración del extracto (%)", y = paste(variable, "(cm)"),
         title = paste(variable, "- Jacaranda sobre amaranto")) +
    theme_classic(base_size = 13)
  ggsave(paste0("resultados/boxplot_", variable, ".png"), g, width = 6, height = 4.5, dpi = 300)
  invisible(mod)
}

# ---------- 5. CORRER PARA CADA VARIABLE ------------------------------
analiza(plantulas, "Raiz")
analiza(plantulas, "Hipocotilo")

# ---------- 6. (OPCIONAL) MODELO MIXTO: caja como efecto aleatorio ----
# Las plántulas de una misma caja no son independientes (pseudorreplicación).
# Si tu maestra lo acepta, este es el análisis más correcto.
for (v in c("Raiz", "Hipocotilo")) {
  cat("\n=== Modelo mixto:", v, "===\n")
  m <- lmer(as.formula(paste0("log(", v, ") ~ Conc + (1|Caja)")), data = plantulas)
  print(anova(m))
  print(pairs(emmeans(m, ~ Conc), adjust = "tukey"))
}

# ---------- 7. GERMINACIÓN --------------------------------------------
# 7a. Por caja (n = 3 por concentración): ANOVA y Kruskal sobre el %
cat("\n=== Germinación por caja ===\n")
print(summary(aov(Pct_germinacion ~ Conc, data = cajas)))
print(kruskal.test(Pct_germinacion ~ Conc, data = cajas))

# 7b. Regresión logística binomial (cuenta germinadas / no germinadas)
mg <- glm(cbind(Germinadas, No_germinadas) ~ Conc, data = cajas, family = quasibinomial)
print(anova(mg, test = "F"))
print(pairs(emmeans(mg, ~ Conc), adjust = "tukey"))

# 7c. Modelo mixto a nivel de semilla (caja aleatoria)
mgm <- glmer(Germino ~ Conc + (1|Caja), data = semillas, family = binomial)
print(summary(mgm))

# 7d. Gráfico de germinación
gg <- cajas %>% group_by(Conc) %>%
  summarise(m = mean(Pct_germinacion), ee = sd(Pct_germinacion) / sqrt(n())) %>%
  ggplot(aes(Conc, m)) +
  geom_col(fill = "grey70", width = 0.6) +
  geom_errorbar(aes(ymin = m - ee, ymax = m + ee), width = 0.2) +
  labs(x = "Concentración del extracto (%)", y = "Germinación (%) ± EE") +
  theme_classic(base_size = 13)
ggsave("resultados/germinacion.png", gg, width = 6, height = 4.5, dpi = 300)
