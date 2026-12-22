#### predicting pleasure from meaningfulness and familiarity (LLM ratings) #####

# This script contains the regression analyses for testing whether LLM ratings
# of meaningfulness and familiarity predict both human and LLM aesthetic pleasure 
# ratings.  Contains the script for creating the conditional lines interaction 
# plots shown for RQ3.

################################################################################

# load packages 

library(tidyverse)
library(ggplot2)
library(interactions)
library(emmeans)
library(patchwork)
library(cowplot)

packageVersion("emmeans")


# load data

dat <- read.csv("Predicting_pleasure_interactions.csv")



## Interactions: LLM pleasure ratings ################################################################


## Fit models #################################################################

# In context

verbing_context_LLM <- lm(pleasure ~ meaningfulness * familiarity,
                      data = filter(dat, context == "In Context" & phenomenon == "verbing"))

summary(verbing_context_LLM)

# Save model output
summary_lines <- capture.output(summary(verbing_context_LLM))
writeLines(summary_lines, con = "C:/path/summary.txt")


metaphor_context_LLM <- lm(pleasure ~ meaningfulness * familiarity,
                      data = filter(dat, context == "In Context" & phenomenon == "metaphor"))

summary(metaphor_context_LLM)
# Save model output
summary_lines <- capture.output(summary(metaphor_context_LLM))
writeLines(summary_lines, con = "C:/path/summary.txt")


# In isolation

verbing_isolation_LLM <- lm(pleasure ~ meaningfulness * familiarity,
                      data = filter(dat, context == "In Isolation" & phenomenon == "verbing"))

summary(verbing_isolation_LLM)

#save model output
summary_lines <- capture.output(summary(verbing_isolation_LLM))
writeLines(summary_lines, con = "C:/path/summary.txt")


metaphor_isolation_LLM <- lm(pleasure ~ meaningfulness * familiarity,
                       data = filter(dat, context == "In Isolation" & phenomenon == "metaphor"))

summary(metaphor_isolation_LLM)

# save model output
summary_lines <- capture.output(summary(metaphor_isolation_LLM))
writeLines(summary_lines, con = "C:/path/summary.txt")

## Interactions: predicting human pleasure ratings ################################################################


## Fit models

# In context

verbing_context_human <- lm(pleasure_human ~ meaningfulness * familiarity,
                      data = filter(dat, context == "In Context" & phenomenon == "verbing"))

summary(verbing_context_human)

# save model output
summary_lines <- capture.output(summary(verbing_context_human))
writeLines(summary_lines, con = "C:/path/summary.txt")


metaphor_context_human <- lm(pleasure_human ~ meaningfulness * familiarity,
                       data = filter(dat, context == "In Context" & phenomenon == "metaphor"))

summary(metaphor_context_human)

# save model output
summary_lines <- capture.output(summary(metaphor_context_human))
writeLines(summary_lines, con = "C:/path/summary.txt")


# In isolation

verbing_isolation_human <- lm(pleasure_human ~ meaningfulness * familiarity,
                        data = filter(dat, context == "In Isolation" & phenomenon == "verbing"))

summary(verbing_isolation_human)

# save model output
summary_lines <- capture.output(summary(verbing_isolation_human))
writeLines(summary_lines, con = "C:/path/summary.txt")


metaphor_isolation_human <- lm(pleasure_human ~ meaningfulness * familiarity,
                         data = filter(dat, context == "In Isolation" & phenomenon == "metaphor"))

summary(metaphor_isolation_human)

# save model output
summary_lines <- capture.output(summary(metaphor_isolation_human))
writeLines(summary_lines, con = "C:/path/summary.txt")



## test simple slopes of familiarity against zero for all conditions where there was a significant interaction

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

# Graphs

# LLM Pleasure ratings

## Create Interactions plots- plot simple slopes of familiarity at low (−1 SD),
# mean, and high (+1 SD) levels of meaningfulness (conditional line plot)


# In context

## Verbing

conditional_lines_verbing_context.LLM.plot = interact_plot(
  verbing_context_LLM,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.2, 0.2),   # c(x jitter, y jitter)
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity", y = "Pleasure") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Verbing- Full Context") +
  theme(legend.position = "none",
        axis.title.x = element_blank(),
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )

## Metaphor

conditional_lines_metaphor_context.LLM.plot = interact_plot(
  metaphor_context_LLM,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.1, 0.1),   # c(x jitter, y jitter)
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity", y = "Pleasure") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Metaphor- Full Context") +
  theme(legend.position = "none",
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )

## In Isolation

## Verbing

conditional_lines_verbing_isolation.LLM.plot = interact_plot(
  verbing_isolation_LLM,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  interval = TRUE,
  jitter = c(0.15, 0.1), # c(x jitter, y jitter)
  point.size = 1.5, 
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Verbing- Reduced Context") +
  theme(legend.position = "none",
        axis.title.y = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )

## Metaphor

conditional_lines_metaphor_isolation.LLM.plot = interact_plot(
  metaphor_isolation_LLM,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  interval = TRUE,
  jitter = c(0.1, 0.1),   # c(x jitter, y jitter)
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) +   
  labs(title = "Metaphor- Reduced Context") +
  theme(legend.position = "none",
        axis.title.y = element_blank(),
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )


# legend <- get_legend(conditional_lines_metaphor_isolation.plot + theme(legend.position = "bottom"))

# combine plots by phenomenon


conditional_line_plots_LLM <- plot_grid((conditional_lines_verbing_context.LLM.plot | conditional_lines_verbing_isolation.LLM.plot) / 
                                          (conditional_lines_metaphor_context.LLM.plot | conditional_lines_metaphor_isolation.LLM.plot),
  ncol = 1,
  rel_heights = c(1, 0.05),
  align = "hv",
  axis = "tblr",
  legend
)

conditional_line_plots_LLM <- ggdraw() +
  draw_plot(
    conditional_line_plots_LLM,
    x = 0,
    y = 0,
    width = 1,
    height = 0.95
  ) +
  draw_label(
    "Predicting LLM pleasure from LLM judgements",
    x = 0.5,
    y = 0.965,
    hjust = 0.5,
    vjust = 0.5,
    fontface = "bold",
    size = 20
  )

conditional_line_plots_LLM


# Human pleasure ratings

## Create Interactions plots- plot simple slopes of familiarity at low (−1 SD),
# mean, and high (+1 SD) levels of meaningfulness (conditional line plot)

# In context
  
## Verbing
  
  conditional_lines_verbing_context_human.plot = interact_plot(
    verbing_context_human,
    pred = familiarity,
    modx = meaningfulness,
    plot.points = TRUE,
    jitter = c(0.2, 0.2),
    interval = TRUE,
    legend.main = "Meaningfulness"
  ) + 
  labs(x = "Familiarity", y = "Pleasure") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Verbing- Full Context") +
  theme(legend.position = "none",
        axis.title.x = element_blank(),
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )
# conditional_lines_verbing_context_human.plot

## Metaphor

conditional_lines_metaphor_context_human.plot = interact_plot(
  metaphor_context_human,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.2, 0.2),
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity", y = "Pleasure") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Metaphor- Full Context") +
  theme(legend.position = "none",
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )
# conditional_lines_metaphor_context_human.plot


## In Isolation

## Verbing

conditional_lines_verbing_isolation_human.plot = interact_plot(
  verbing_isolation_human,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.2, 0.2),
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Verbing- Reduced Context") +
  theme(legend.position = "none",
        axis.title.y = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )
# conditional_lines_verbing_isolation_human.plot

## Metaphor

conditional_lines_metaphor_isolation_human.plot = interact_plot(
  metaphor_isolation_human,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.2, 0.2),
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Metaphor- Reduced Context") +
  theme(legend.position = "none",
        axis.title.y = element_blank(),
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )
# conditional_lines_metaphor_isolation_human.plot

# legend <- get_legend(conditional_lines_metaphor_isolation_human.plot + theme(legend.position = "bottom"))

# combine plots by phenomenon



conditional_line_plots_human <- plot_grid(
  (conditional_lines_verbing_context_human.plot |
     conditional_lines_verbing_isolation_human.plot) /
    (conditional_lines_metaphor_context_human.plot |
       conditional_lines_metaphor_isolation_human.plot),
  ncol = 1,
  rel_heights = c(1, 0.05),
  align = "hv",
  axis = "tblr",
  legend
)

conditional_line_plots_human <- ggdraw() +
  draw_plot(
    conditional_line_plots_human,
    x = 0,
    y = 0,
    width = 1,
    height = 0.95
  ) +
  draw_label(
    "Predicting human pleasure from LLM judgements",
    x = 0.5,
    y = 0.965,
    hjust = 0.5,
    vjust = 0.5,
    fontface = "bold",
    size = 20
  )

conditional_line_plots_human
###############################################################################

## Recreate graph from Ungerer & Armstrong 2026 (slightly different due to using item medians)

dat_human <- read.csv("norming_ratings_by_item_b.csv")


## Fit models

# In context

verbing_context <- lm(pleasure ~ meaningfulness * familiarity,
                            data = filter(dat_human, context == "In Context" & phenomenon == "verbing"))

summary(verbing_context)

metaphor_context <- lm(pleasure ~ meaningfulness * familiarity,
                             data = filter(dat_human, context == "In Context" & phenomenon == "metaphor"))

summary(metaphor_context)

# In isolation

verbing_isolation<- lm(pleasure ~ meaningfulness * familiarity,
                              data = filter(dat_human, context == "In Isolation" & phenomenon == "verbing"))

summary(verbing_isolation)

metaphor_isolation <- lm(pleasure ~ meaningfulness * familiarity,
                               data = filter(dat_human, context == "In Isolation" & phenomenon == "metaphor"))

summary(metaphor_isolation)


## Plots (human data)

# Full context

# Verbing

conditional_lines_verbing_context.plot = interact_plot(
  verbing_context,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.2, 0.2),
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity", y = "Pleasure") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Verbing- Full Context") +
  theme(legend.position = "none",
        axis.title.x = element_blank(),
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )


# Metaphor

conditional_lines_metaphor_context.plot = interact_plot(
  metaphor_context,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.2, 0.2),
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity", y = "Pleasure") +
  coord_cartesian(ylim = c(0,7.5), expand = FALSE)+
  scale_y_continuous(breaks = seq(2,6,2))+
  theme_classic(base_size = 20) + 
  labs(title = "Metaphor- Full Context") +
  theme(legend.position = "none",
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )



## In Isolation

## Verbing

conditional_lines_verbing_isolation.plot = interact_plot(
  verbing_isolation,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.2, 0.2),
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity") +
  scale_y_continuous(limits = c(0, 7), breaks = seq(2, 6, 2), expand = c(0, 0)) + 
  theme_classic(base_size = 20) + 
  labs(title = "Verbing- Reduced Context") +
  theme(legend.position = "none",
        axis.title.y = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )
conditional_lines_verbing_isolation.plot

conditional_lines_metaphor_isolation.plot = interact_plot(
  metaphor_isolation,
  pred = familiarity,
  modx = meaningfulness,
  plot.points = TRUE,
  jitter = c(0.2, 0.2),
  interval = TRUE,
  legend.main = "Meaningfulness"
) + 
  labs(x = "Familiarity") +
  coord_cartesian(ylim = c(0,7.5), expand = FALSE)+
  scale_y_continuous(breaks = seq(2,6,2))+
  theme_classic(base_size = 20) + 
  labs(title = "Metaphor- Reduced Context") +
  theme(legend.position = "none",
        axis.title.y = element_blank(),
        axis.title = element_text(size = 16),
        plot.title = element_text(hjust = 0.5, vjust = 0, size = 18),
  )
conditional_lines_metaphor_isolation.plot

legend <- get_legend(conditional_lines_metaphor_isolation.plot + theme(legend.position = "bottom",
                                                                       legend.title     = element_text(size = 16),
                                                                       legend.text      = element_text(size = 14),
                                                                       legend.key.size  = unit(0.4, "cm"),
                                                                       legend.spacing.y = unit(0.1, "cm")
))

# combine plots by phenomenon



conditional_line_plots <- plot_grid(
  (conditional_lines_verbing_context.plot |
     conditional_lines_verbing_isolation.plot) /
    (conditional_lines_metaphor_context.plot |
       conditional_lines_metaphor_isolation.plot),
  ncol = 1,
  rel_heights = c(1, 0.05),
  align = "hv",
  axis = "tblr",
  legend
)

conditional_line_plots <- ggdraw() +
  draw_plot(
    conditional_line_plots,
    x = 0,
    y = 0,
    width = 1,
    height = 0.95
  ) +
  draw_label(
    "Predicting human pleasure from human judgements",
    x = 0.5,
    y = 0.965,
    hjust = 0.5,
    vjust = 0.5,
    fontface = "bold",
    size = 20
  )

conditional_line_plots

# combine into one figure with legend

figure <- plot_grid(conditional_line_plots,conditional_line_plots_LLM,conditional_line_plots_human,
                    legend,
                    ncol = 1,
                    rel_heights = c(1, 1, 1, 0.15)  )


#_______________________________________________________________________________


