# Box plots of subjective ratings ###################################

# This script contains the code used to create the side-by-side box plots for each
# phenomenon (metaphor and verbing) from each rating source (human and LLM) for each
# rating type (familiarity, meaningfulness, pleasure) in each condition (creative,
# conventional, anomalous) in full and reduced context.

## set up ######################################################################

# set working directory

setwd("Data file source folder")

# Load packages
library(RColorBrewer)
library(ggeffects) 

library(tidyverse)
library(ggplot2)

# Define plot theme

# {r define-box-plot-theme}
theme_boxplot <- theme_classic() +
  theme(legend.position = "right", 
        strip.background = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5),
        strip.text = element_text(size = rel(1.1))
  )

dat <- read.csv("Combined_Data_Long.csv")
dat <- dat |>
  mutate(context = case_match(context,
                             "In Context" ~ "Full Context",
                             "In Isolation" ~ "Reduced Context",
                             .default = context
  ))

dat <- dat |>
  mutate(norm_type = case_match(norm_type,
                              "human" ~ "Human",
                              .default = norm_type
  ))

## box plots ################################################################

# Familiarity

familiarity_verbing.boxplot <- ggplot(filter(dat, 
                                             rating_type == "familiarity" & phenomenon == "verbing"), 
                                      aes(x= fct_relevel(condition, "creative", "conventional", "anomalous"), y=rating, fill=norm_type)) +
  geom_boxplot() +
  # colorblind-safe and print-friendly colors from Dark2 palette of RColorBrewer
  scale_fill_manual(name = "Rating source", values=brewer.pal(3, "Dark2")) +
  labs(title = "Verbing", y = "Familiarity") +
  scale_x_discrete(labels = str_to_sentence) +
  facet_wrap(~ context) + 
  theme_boxplot +
  theme(axis.text.x = element_blank(),
        axis.ticks.x = element_blank())
familiarity_verbing.boxplot


familiarity_metaphor.boxplot <- ggplot(filter(dat, 
                                              rating_type == "familiarity" & phenomenon == "metaphor"), 
                                       aes(x= fct_relevel(condition, "creative", "conventional", "anomalous"), y=rating, fill=norm_type)) +
  geom_boxplot() +
  # colorblind-safe and print-friendly colors from Dark2 palette of RColorBrewer
  scale_fill_manual(name = "Rating source", values=brewer.pal(3, "Dark2")) +
  labs(title = "Metaphor", y = "Familiarity") +
  scale_x_discrete(labels = str_to_sentence) +
  facet_wrap(~ context) + 
  theme_boxplot +
  theme(axis.text.x = element_blank(),
        axis.ticks.x = element_blank())
familiarity_metaphor.boxplot


#_______________________________________________________________________________

# Meaningfulness 

meaningfulness_verbing.boxplot <- ggplot(filter(dat, 
                                                rating_type == "meaningfulness" & phenomenon == "verbing"), 
                                         aes(x= fct_relevel(condition, "creative", "conventional", "anomalous"), y=rating, fill=norm_type)) +
  geom_boxplot() +
  # colorblind-safe and print-friendly colors from Dark2 palette of RColorBrewer
  scale_fill_manual(name = "Rating source", values=brewer.pal(3, "Dark2")) +
  labs(y = "Meaningfulness") +
  scale_x_discrete(labels = str_to_sentence) +
  facet_wrap(~ context) + 
  theme_boxplot +
  theme(axis.text.x = element_blank(),
        axis.ticks.x = element_blank(),
        strip.text = element_blank())
meaningfulness_verbing.boxplot


meaningfulness_metaphor.boxplot <- ggplot(filter(dat, 
                                                 rating_type == "meaningfulness" & phenomenon == "metaphor"), 
                                          aes(x= fct_relevel(condition, "creative", "conventional", "anomalous"), y=rating, fill=norm_type)) +
  geom_boxplot() +
  # colorblind-safe and print-friendly colors from Dark2 palette of RColorBrewer
  scale_fill_manual(name = "Rating source", values=brewer.pal(3, "Dark2")) +
  labs(y = "Meaningfulness") +
  scale_x_discrete(labels = str_to_sentence) +
  facet_wrap(~ context) + 
  theme_boxplot +
  theme(axis.text.x = element_blank(),
        axis.ticks.x = element_blank(),
        strip.text = element_blank())
meaningfulness_metaphor.boxplot


#_______________________________________________________________________________

# Pleasure

pleasure_verbing.boxplot <- ggplot(filter(dat, 
                                          rating_type == "pleasure" & phenomenon == "verbing"), 
                                   aes(x= fct_relevel(condition, "creative", "conventional", "anomalous"), y=rating, fill=norm_type)) +
  geom_boxplot() +
  # colorblind-safe and print-friendly colors from Dark2 palette of RColorBrewer
  scale_fill_manual(name = "Rating source", values=brewer.pal(3, "Dark2")) +
  labs( y = "Pleasure") +
  scale_x_discrete(labels = str_to_sentence) +
  facet_wrap(~ context) + 
  theme_boxplot +
  theme(strip.text = element_blank(),
        axis.text.x = element_text(angle = 45, vjust = 1, hjust = 1)
  )
pleasure_verbing.boxplot


pleasure_metaphor.boxplot <- ggplot(filter(dat, 
                                           rating_type == "pleasure" & phenomenon == "metaphor"), 
                                    aes(x= fct_relevel(condition, "creative", "conventional", "anomalous"), y=rating, fill=norm_type)) +
  geom_boxplot() +
  # colorblind-safe and print-friendly colors from Dark2 palette of RColorBrewer
  scale_fill_manual(name = "Rating source", values=brewer.pal(3, "Dark2")) +
  labs( y = "Pleasure") +
  scale_x_discrete(labels = str_to_sentence) +
  facet_wrap(~ context) + 
  theme_boxplot +
  theme(strip.text = element_blank(),
        axis.text.x = element_text(angle = 45, vjust = 1, hjust = 1)
  )
pleasure_metaphor.boxplot

library(cowplot)
library(patchwork)


# combine plots by phenomenon

ratings.boxplot <- (familiarity_verbing.boxplot + familiarity_metaphor.boxplot + 
                      meaningfulness_verbing.boxplot + meaningfulness_metaphor.boxplot + 
                      pleasure_verbing.boxplot + pleasure_metaphor.boxplot) +
  plot_layout(ncol = 2, guides = "collect") &
  guides(fill = guide_legend(override.aes = list(shape = NA, linetype = 0))) &
  theme(legend.position = "bottom")

ratings.boxplot

