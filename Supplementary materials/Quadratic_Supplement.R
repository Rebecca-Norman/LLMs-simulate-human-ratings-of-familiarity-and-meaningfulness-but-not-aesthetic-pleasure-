# Supplemental analysis- predicting pleasure with quadratic term


# load packages 

library(tidyverse)
library(ggplot2)
library(interactions)
library(emmeans)
library(patchwork)
library(cowplot)


# re do with [plot] for quadratic term, is quadratic term significant, do we 
# get reversal with quadratic term

# load data

dat <- read.csv("Predicting_pleasure_interactions.csv")

# check for high familiarity low meaningfulness items
dat %>%
  group_by(phenomenon, context) %>%
  summarise(
    total = n(),
    both = sum(familiarity > mean(familiarity, na.rm = TRUE) + sd(familiarity, na.rm = TRUE) &
                 meaningfulness < mean(meaningfulness, na.rm = TRUE) - sd(meaningfulness, na.rm = TRUE),
               na.rm = TRUE),
    .groups = "drop"
  )

ggplot(dat, aes(familiarity, meaningfulness)) +
  geom_jitter(width = 0.1, height = 0.1, alpha = 0.4) +
  facet_grid(phenomenon ~ context)


## Interactions: LLM pleasure ratings ################################################################


## Fit models #################################################################

# In context

verbing_context_LLM <- lm(pleasure ~ meaningfulness * familiarity,
                          data = filter(dat, context == "In Context" & phenomenon == "verbing"))


metaphor_context_LLM <- lm(pleasure ~ meaningfulness * familiarity,
                           data = filter(dat, context == "In Context" & phenomenon == "metaphor"))

# In isolation

verbing_isolation_LLM <- lm(pleasure ~ meaningfulness * familiarity,
                            data = filter(dat, context == "In Isolation" & phenomenon == "verbing"))


metaphor_isolation_LLM <- lm(pleasure ~ meaningfulness * familiarity,
                             data = filter(dat, context == "In Isolation" & phenomenon == "metaphor"))

## Interactions: predicting human pleasure ratings ################################################################


## Fit models

# In context

verbing_context_human <- lm(pleasure_human ~ meaningfulness * familiarity,
                            data = filter(dat, context == "In Context" & phenomenon == "verbing"))


metaphor_context_human <- lm(pleasure_human ~ meaningfulness * familiarity,
                             data = filter(dat, context == "In Context" & phenomenon == "metaphor"))


# In isolation

verbing_isolation_human <- lm(pleasure_human ~ meaningfulness * familiarity,
                              data = filter(dat, context == "In Isolation" & phenomenon == "verbing"))

metaphor_isolation_human <- lm(pleasure_human ~ meaningfulness * familiarity,
                               data = filter(dat, context == "In Isolation" & phenomenon == "metaphor"))



## test simple slopes of familiarity against zero for all conditions

# Verbing in context

verbing_in_context_human <- dat %>% subset(phenomenon == "verbing" & context == "In Context")

inter_ratings_verbing_in_context_human.emt <- emtrends(
  verbing_context_human, 
  ~ meaningfulness,
  var = "familiarity",
  at = list(
    meaningfulness = c(mean(verbing_in_context_human$meaningfulness) -
                         sd(verbing_in_context_human$meaningfulness),
                       mean(verbing_in_context_human$meaningfulness),
                       mean(verbing_in_context_human$meaningfulness) +
                         sd(verbing_in_context_human$meaningfulness)))
)
test(inter_ratings_verbing_in_context_human.emt, null = 0)

# meaningfulness familiarity.trend     SE  df t.ratio p.value
# 3.20            0.0748            0.1260 239   0.592  0.5547
# 5.06            0.2439            0.0739 239   3.302  0.0011
# 6.91            0.4131            0.0682 239   6.057 <0.0001

# metaphor in context

metaphor_in_context_human <- dat_cent %>% subset(phenomenon == "metaphor" & context == "In Context")


inter_ratings_metaphor_in_context_human.emt <- emtrends(
  metaphor_context_human, 
  ~ meaningfulness,
  var = "familiarity",
  at = list(
    meaningfulness = c(mean(metaphor_in_context_human$meaningfulness) -
                         sd(metaphor_in_context_human$meaningfulness),
                       mean(metaphor_in_context_human$meaningfulness),
                       mean(metaphor_in_context_human$meaningfulness) +
                         sd(metaphor_in_context_human$meaningfulness)))
)
test(inter_ratings_metaphor_in_context_human.emt, null = 0)

# meaningfulness familiarity.trend     SE  df t.ratio p.value
# 4.61            0.3692            0.1100 239   3.366  0.0009
# 5.76            0.2299            0.0730 239   3.148  0.0019
# 6.90            0.0906            0.0776 239   1.168  0.2440
#################################################################################


## Quadratic familiarity term: LLM pleasure from LLM ratings ###################

# Each model is the linear model above plus familiarity^2.
# The I(familiarity^2) row of summary() tests whether the curvature is significant.
# Negative estimate = inverted U (levels off or turns down), positive = U shape.

# In context

verbing_context_LLM_quad <- update(verbing_context_LLM, . ~ . + I(familiarity^2))
summary(verbing_context_LLM_quad)

metaphor_context_LLM_quad <- update(metaphor_context_LLM, . ~ . + I(familiarity^2))
summary(metaphor_context_LLM_quad)

# In isolation

verbing_isolation_LLM_quad <- update(verbing_isolation_LLM, . ~ . + I(familiarity^2))
summary(verbing_isolation_LLM_quad)

metaphor_isolation_LLM_quad <- update(metaphor_isolation_LLM, . ~ . + I(familiarity^2))
summary(metaphor_isolation_LLM_quad)

# Quadratic term from all four models in one table

quad_models_LLM <- list(
  "Verbing- Full Context"     = verbing_context_LLM_quad,
  "Metaphor- Full Context"    = metaphor_context_LLM_quad,
  "Verbing- Reduced Context"  = verbing_isolation_LLM_quad,
  "Metaphor- Reduced Context" = metaphor_isolation_LLM_quad
)

quad_terms_LLM <- t(sapply(quad_models_LLM, function(m) {
  coef(summary(m))["I(familiarity^2)", ]
}))
quad_terms_LLM

#                           Estimate Std. Error   t value   Pr(>|t|)
# Verbing- Full Context     -0.07102306 0.04873914 -1.457208 0.14637708
# Metaphor- Full Context    -0.13194284 0.05381978 -2.451568 0.01494347
# Verbing- Reduced Context  -0.06502852 0.04989980 -1.303182 0.19377192
# Metaphor- Reduced Context -0.08584643 0.04796446 -1.789793 0.07475852

# Plots (simple curves at -1 SD, mean, +1 SD meaningfulness)

quad_plots_LLM <- lapply(names(quad_models_LLM), function(name) {
  interact_plot(
    quad_models_LLM[[name]],
    pred = familiarity,
    modx = meaningfulness,
    plot.points = TRUE,
    jitter = c(0.1, 0.1),
    interval = TRUE,
    legend.main = "Meaningfulness"
  ) +
    coord_cartesian(ylim = c(0, 7)) +
    theme_classic(base_size = 14) +
    labs(title = name, x = "Familiarity", y = "Pleasure")
})

wrap_plots(quad_plots_LLM, ncol = 2, guides = "collect")

check_shape <- function(m) {
  d <- model.frame(m)
  fam <- seq(min(d$familiarity), max(d$familiarity), length.out = 200)
  levs <- mean(d$meaningfulness) + c(-1, 0, 1) * sd(d$meaningfulness)
  
  do.call(rbind, lapply(levs, function(mn) {
    p <- predict(m, data.frame(familiarity = fam, meaningfulness = mn))
    data.frame(
      meaningfulness = mn,
      at_min = p[[1]], at_max = p[[length(p)]],
      highest = max(p), fam_highest = fam[which.max(p)],
      lowest = min(p), fam_lowest = fam[which.min(p)],
      rise_then_fall = max(p) > max(p[1], p[length(p)]),
      fall_then_rise = min(p) < min(p[1], p[length(p)])
    )
  }))
}

lapply(quad_models_LLM, check_shape)
# 
# $`Verbing- Full Context`
# meaningfulness   at_min   at_max  highest fam_highest   lowest fam_lowest rise_then_fall fall_then_rise
# 1       3.202095 3.145933 2.994172 3.437243    3.236181 2.994172          6           TRUE          FALSE
# 2       5.057613 3.968330 3.592406 4.167911    2.859296 3.592406          6           TRUE          FALSE
# 3       6.913131 4.790727 4.190640 4.915868    2.457286 4.190640          6           TRUE          FALSE
# 
# $`Metaphor- Full Context`
# meaningfulness   at_min   at_max  highest fam_highest   lowest fam_lowest rise_then_fall fall_then_rise
# 1       4.613272 5.383992 4.955923 5.383992           1 4.858902   5.190955          FALSE           TRUE
# 2       5.757202 5.707975 4.852103 5.707975           1 4.841071   6.396985          FALSE           TRUE
# 3       6.901131 6.031959 4.748283 6.031959           1 4.748283   7.000000          FALSE          FALSE
# 
# $`Verbing- Reduced Context`
# meaningfulness   at_min    at_max  highest fam_highest    lowest fam_lowest rise_then_fall fall_then_rise
# 1       1.352542 2.365224 0.4978565 2.549337    2.155779 0.4978565          6           TRUE          FALSE
# 2       3.802469 2.973070 1.5687562 3.279396    2.482412 1.5687562          6           TRUE          FALSE
# 3       6.252396 3.580915 2.6396559 4.040383    2.809045 2.6396559          6           TRUE          FALSE
# 
# $`Metaphor- Reduced Context`
# meaningfulness   at_min   at_max  highest fam_highest   lowest fam_lowest rise_then_fall fall_then_rise
# 1       3.535888 4.943336 2.008619 5.008817    1.783920 2.008619          7           TRUE          FALSE
# 2       5.382716 4.961938 2.476997 5.098130    2.115578 2.476997          7           TRUE          FALSE
# 3       7.229544 4.980540 2.945375 5.213015    2.447236 2.945375          7           TRUE          FALSE


# indicates that for verbing, pleasure is attenuated as familiarity increases, evidence of 
# inverted 'u' in both, this is clearest for reduced context.
# No effects for metaphor 


# LLM predicting human pleasure with quadratic term ###########################
# In context
# In context

verbing_context_human_quad <- update(verbing_context_human, . ~ . + I(familiarity^2))
summary(verbing_context_LLM_quad)

metaphor_context_human_quad <- update(metaphor_context_human, . ~ . + I(familiarity^2))
summary(metaphor_context_human_quad)

# In isolation

verbing_isolation_human_quad <- update(verbing_isolation_human, . ~ . + I(familiarity^2))
summary(verbing_isolation_human_quad)

metaphor_isolation_human_quad <- update(metaphor_isolation_human, . ~ . + I(familiarity^2))
summary(metaphor_isolation_human_quad)

# Quadratic term from all four models in one table

quad_models_human <- list(
  "Verbing- Full Context"     = verbing_context_human_quad,
  "Metaphor- Full Context"    = metaphor_context_human_quad,
  "Verbing- Reduced Context"  = verbing_isolation_human_quad,
  "Metaphor- Reduced Context" = metaphor_isolation_human_quad
)

quad_terms_human <- t(sapply(quad_models_human, function(m) {
  coef(summary(m))["I(familiarity^2)", ]
}))
quad_terms_human
#                             Estimate Std. Error   t value   Pr(>|t|)
# Verbing- Full Context     -0.07102306 0.04873914 -1.457208 0.14637708
# Metaphor- Full Context    -0.13194284 0.05381978 -2.451568 0.01494347
# Verbing- Reduced Context  -0.06502852 0.04989980 -1.303182 0.19377192
# Metaphor- Reduced Context -0.08584643 0.04796446 -1.789793 0.07475852

# Plots (simple curves at -1 SD, mean, +1 SD meaningfulness)

quad_plots_human <- lapply(names(quad_models_human), function(name) {
  interact_plot(
    quad_models_human[[name]],
    pred = familiarity,
    modx = meaningfulness,
    plot.points = TRUE,
    jitter = c(0.1, 0.1),
    interval = TRUE,
    legend.main = "Meaningfulness"
  ) +
    coord_cartesian(ylim = c(0, 7)) +
    theme_classic(base_size = 14) +
    labs(title = name, x = "Familiarity", y = "Pleasure")
})

wrap_plots(quad_plots_human, ncol = 2, guides = "collect")

check_shape <- function(m) {
  d <- model.frame(m)
  fam <- seq(min(d$familiarity), max(d$familiarity), length.out = 200)
  levs <- mean(d$meaningfulness) + c(-1, 0, 1) * sd(d$meaningfulness)
  
  do.call(rbind, lapply(levs, function(mn) {
    p <- predict(m, data.frame(familiarity = fam, meaningfulness = mn))
    data.frame(
      meaningfulness = mn,
      at_min = p[[1]], at_max = p[[length(p)]],
      highest = max(p), fam_highest = fam[which.max(p)],
      lowest = min(p), fam_lowest = fam[which.min(p)],
      rise_then_fall = max(p) > max(p[1], p[length(p)]),
      fall_then_rise = min(p) < min(p[1], p[length(p)])
    )
  }))
}

lapply(quad_models_human, check_shape)
# 
# $`Verbing- Full Context`
# meaningfulness   at_min   at_max  highest fam_highest   lowest fam_lowest rise_then_fall fall_then_rise
# 1       3.202095 1.771540 1.836259 2.248383    3.587940 1.771540          1           TRUE          FALSE
# 2       5.057613 1.793064 3.188579 3.208913    5.472362 1.793064          1           TRUE          FALSE
# 3       6.913131 1.814587 4.540898 4.540898    6.000000 1.814587          1          FALSE          FALSE
# 
# $`Metaphor- Full Context`
# meaningfulness   at_min   at_max  highest fam_highest   lowest fam_lowest rise_then_fall fall_then_rise
# 1       4.613272 2.875414 4.555318 5.051372    5.070352 2.875414          1           TRUE          FALSE
# 2       5.757202 3.120238 4.662098 5.203773    4.979899 3.120238          1           TRUE          FALSE
# 3       6.901131 3.365062 4.768878 5.358177    4.889447 3.365062          1           TRUE          FALSE
# 
# $`Verbing- Reduced Context`
# meaningfulness   at_min   at_max  highest fam_highest   lowest fam_lowest rise_then_fall fall_then_rise
# 1       1.352542 1.576268 1.353269 1.878843    3.160804 1.353269          6           TRUE          FALSE
# 2       3.802469 2.223459 2.753080 2.937833    4.316583 2.223459          1           TRUE          FALSE
# 3       6.252396 2.870651 4.152892 4.171033    5.472362 2.870651          1           TRUE          FALSE
# 
# $`Metaphor- Reduced Context`
# meaningfulness   at_min   at_max  highest fam_highest   lowest fam_lowest rise_then_fall fall_then_rise
# 1       3.535888 3.383101 3.860529 4.412870    4.467337 3.383101          1           TRUE          FALSE
# 2       5.382716 3.301890 4.506367 4.794098    5.160804 3.301890          1           TRUE          FALSE
# 3       7.229544 3.220679 5.152204 5.260850    5.884422 3.220679          1           TRUE          FALSE

# verbing: full context- effect of familiarity rises at high meaningfulness. lesser extent at mean
# verbing: reduced context: rise at mean and high meaningfullness. No inverted U and the fall of
# at low meaningfulness in both cases is extrapolated (very few items with low meaningfulness and low familiarity)
# Metaphor: full context-  effect of familiarity rises, fall off is likely to be extrapolated as few items have high 
# meaningfulness. Reduced context- effect of familiarity rises and then levels off. drops are small and the large
# one at low meaningfulness is extrapolated.

quad_fig_LLM <- wrap_plots(quad_plots_LLM, ncol = 2, guides = "collect")

ggsave("quadratic_plots_LLM.pdf", plot = quad_fig_LLM, width = 12, height = 9)

quad_fig_human <- wrap_plots(quad_plots_human, ncol = 2, guides = "collect")

ggsave("quadratic_plots_human.pdf", plot = quad_fig_human, width = 12, height = 9)

scatter_fig <- ggplot(dat, aes(familiarity, meaningfulness)) +
  geom_jitter(width = 0.1, height = 0.1, alpha = 0.4) +
  facet_grid(phenomenon ~ context)

ggsave("familiarity_meaningfulness_scatter.pdf", plot = scatter_fig, width = 9, height = 7)
