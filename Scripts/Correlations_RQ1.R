# This script contains the analyses for the correlations between each rating source 
# (human and LLM) for each poetic device (verbing and metaphor) and each rating type 
# (familiarity, meaningfulness, pleasure) both in and out of context, collapsed
# across triplet type. Contains the code for creating the correlation plots.

# set working directory

setwd("data file location")

# load packages

library(tidyverse)
library(ggplot2)

# read in data

dat <- read.csv("Correlation_Data.csv")

## Prepare data

# split by context
In_Context <- dat %>% subset(context == "In Context")
In_Isolation <- dat %>% subset(context == "In Isolation")

#split by phenomenon

In_Context_Verbing <- In_Context %>% subset(phenomenon == "verbing")
In_Context_Metaphor <- In_Context %>% subset(phenomenon == "metaphor")

In_Isolation_Verbing <- In_Isolation %>% subset(phenomenon == "verbing")
In_Isolation_Metaphor <- In_Isolation %>% subset(phenomenon == "metaphor")
# Split by rating_type

## In Context
### Verbing

In_Context_Verbing_familiarity <- In_Context_Verbing %>% subset(rating_type == "familiarity")
In_Context_Verbing_meaningfulness <- In_Context_Verbing %>% subset(rating_type == "meaningfulness")
In_Context_Verbing_pleasure <- In_Context_Verbing %>% subset(rating_type == "pleasure")

### Metaphor
In_Context_Metaphor_familiarity <- In_Context_Metaphor %>% subset(rating_type == "familiarity")
In_Context_Metaphor_meaningfulness <- In_Context_Metaphor %>% subset(rating_type == "meaningfulness")
In_Context_Metaphor_pleasure <- In_Context_Metaphor %>% subset(rating_type == "pleasure")

## In Isolation
### Verbing

In_Isolation_Verbing_familiarity <- In_Isolation_Verbing %>% subset(rating_type == "familiarity")
In_Isolation_Verbing_meaningfulness <- In_Isolation_Verbing %>% subset(rating_type == "meaningfulness")
In_Isolation_Verbing_pleasure <- In_Isolation_Verbing %>% subset(rating_type == "pleasure")

### Metaphor
In_Isolation_Metaphor_familiarity <- In_Isolation_Metaphor %>% subset(rating_type == "familiarity")
In_Isolation_Metaphor_meaningfulness <- In_Isolation_Metaphor %>% subset(rating_type == "meaningfulness")
In_Isolation_Metaphor_pleasure <- In_Isolation_Metaphor %>% subset(rating_type == "pleasure")



### Correlations###############################################################
#______________________________________________________________________________


# Verbing in context ##########################################################


# Familiarity

cor.test(In_Context_Verbing_familiarity$model_rating, In_Context_Verbing_familiarity$human_rating,
         method = c("spearman"), exact = FALSE)

# Spearman's rank correlation rho
# 
# data:  dat_context_vrb$familiarity_LLM and dat_context_vrb$familiarity
# S = 615519, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#      rho 
# 0.742616 

# meaningfulness

cor.test(In_Context_Verbing_meaningfulness$model_rating, In_Context_Verbing_meaningfulness$human_rating,
         method = c("spearman"), exact = FALSE)


# Spearman's rank correlation rho
# 
# data:  dat_context_vrb$meaningfulness_LLM and dat_context_vrb$meaningfulness
# S = 648787, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#       rho 
# 0.7287048 

# pleasure


cor.test(In_Context_Verbing_pleasure$model_rating, In_Context_Verbing_pleasure$human_rating,
         method = c("spearman"), exact = FALSE)


# Spearman's rank correlation rho
# 
# data:  dat_context_vrb$pleasure_LLM and dat_context_vrb$pleasure
# S = 1551931, p-value = 1.865e-08
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#       rho 
# 0.3510486


# Metaphor in context ##########################################################

# Familiarity

cor.test(In_Context_Metaphor_familiarity$model_rating, In_Context_Metaphor_familiarity$human_rating,
         method = c("spearman"), exact = FALSE)

# Spearman's rank correlation rho
# 
# data:  dat_context_met$familiarity_LLM and dat_context_met$familiarity
# S = 836266, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#       rho 
# 0.6503091 

# meaningfulness


cor.test(In_Context_Metaphor_meaningfulness$model_rating, In_Context_Metaphor_meaningfulness$human_rating,
         method = c("spearman"), exact = FALSE)


# Spearman's rank correlation rho
# 
# data:  dat_context_met$meaningfulness_LLM and dat_context_met$meaningfulness
# S = 1126892, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#      rho 
# 0.528782 

# pleasure
cor.test(In_Context_Metaphor_pleasure$model_rating, In_Context_Metaphor_pleasure$human_rating,
         method = c("spearman"), exact = FALSE)

# Spearman's rank correlation rho
# 
# data:  dat_context_met$pleasure_LLM and dat_context_met$pleasure
# S = 1665464, p-value = 1.42e-06
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#      rho 
# 0.303574

# Verbing in isolation ##########################################################


# Familiarity

cor.test(In_Isolation_Verbing_familiarity$model_rating, In_Isolation_Verbing_familiarity$human_rating,
         method = c("spearman"), exact = FALSE)


# Spearman's rank correlation rho
# 
# data:  dat_isolation_vrb$familiarity_LLM and dat_isolation_vrb$familiarity
# S = 438012, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#      rho 
# 0.816842 


# Meaningfulness

cor.test(In_Isolation_Verbing_meaningfulness$model_rating, In_Isolation_Verbing_meaningfulness$human_rating,
         method = c("spearman"), exact = FALSE)

# Spearman's rank correlation rho
# 
# data:  dat_isolation_vrb$meaningfulness_LLM and dat_isolation_vrb$meaningfulness
# S = 455284, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#       rho 
# 0.8096198 

# pleasure

cor.test(In_Isolation_Verbing_pleasure$model_rating, In_Isolation_Verbing_pleasure$human_rating,
         method = c("spearman"), exact = FALSE)
# 
# Spearman's rank correlation rho
# 
# data:  dat_isolation_vrb$pleasure_LLM and dat_isolation_vrb$pleasure
# S = 1137039, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#       rho 
# 0.5245389 

# Metaphor in isolation ##########################################################


# Familiarity


cor.test(In_Isolation_Metaphor_familiarity$model_rating, In_Isolation_Metaphor_familiarity$human_rating,
         method = c("spearman"), exact = FALSE)

# Spearman's rank correlation rho
# 
# data:  dat_iso_met$familiarity_LLM and dat_iso_met$familiarity
# S = 684663, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#      rho 
# 0.713703

# meaningfulness


cor.test(In_Isolation_Metaphor_meaningfulness$model_rating, In_Isolation_Metaphor_meaningfulness$human_rating,
         method = c("spearman"), exact = FALSE)

# Spearman's rank correlation rho
# 
# data:  dat_iso_met$meaningfulness_LLM and dat_iso_met$meaningfulness
# S = 753617, p-value < 2.2e-16
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#       rho 
# 0.6848694 


# pleasure
cor.test(In_Isolation_Metaphor_pleasure$model_rating, In_Isolation_Metaphor_pleasure$human_rating,
         method = c("spearman"), exact = FALSE)
# Spearman's rank correlation rho
# 
# data:  dat_iso_met$pleasure_LLM and dat_iso_met$pleasure
# S = 2068351, p-value = 0.0353
# alternative hypothesis: true rho is not equal to 0
# sample estimates:
#       rho 
# 0.1351038 

###############################################################################

# Plot correlations

# Create facet label combining phenomenon and context with new labels
dat <- dat %>%
  mutate(
    facet_label = case_when(
      phenomenon == "verbing"  & context == "In Context"  ~ "Verbing – Full Context",
      phenomenon == "verbing"  & context == "In Isolation"  ~ "Verbing – Reduced Context",
      phenomenon == "metaphor" & context == "In Context"  ~ "Metaphor – Full Context",
      phenomenon == "metaphor" & context == "In Isolation"  ~ "Metaphor – Reduced Context"
    ),
    facet_label = factor(facet_label, levels = c(
      "Verbing – Full Context", "Verbing – Reduced Context",
      "Metaphor – Full Context", "Metaphor – Reduced Context"
    )),
    rating_type = factor(rating_type, levels = c("familiarity", "meaningfulness", "pleasure"))
  )


# plot with points for human and LLM judgments

ggplot(dat, aes(x = model_rating, y = human_rating, colour = rating_type)) +
  geom_jitter(aes(shape = "LLM"), width = 0.15, height = 0.15,
              alpha = 0.4, size = 1.8) +
  geom_jitter(aes(x = human_rating, shape = "Human"), width = 0.15, height = 0.15,
              alpha = 0.4, size = 1.8) +
  geom_smooth(aes(group = rating_type), method = "lm", se = TRUE,
              linewidth = 0.8, alpha = 0.3,        
              fullrange = TRUE) +                   
  scale_colour_manual(
    name = "Rating type",
    values = c("familiarity"    = "#E69F00",
               "meaningfulness" = "#56B4E9",
               "pleasure"       = "#009E73"),
    labels = c("Familiarity", "Meaningfulness", "Pleasure")
  ) +
  scale_shape_manual(name = "Source", values = c("Human" = 17, "LLM" = 17)) +
  scale_x_continuous(breaks = 1:7, expand = expansion(add = 0.3)) +
  scale_y_continuous(breaks = 1:7, expand = expansion(add = 0.3)) +
  coord_cartesian(xlim = c(1, 7), ylim = c(1, 7)) +
  facet_wrap(~ facet_label, ncol = 2) +
  labs(
    title = "Human vs. LLM Ratings by Condition",
    x = "LLM rating",
    y = "Human rating"
  ) +
  theme_bw(base_size = 12) +
  theme(
    legend.position  = "bottom",
    legend.box       = "horizontal",
    strip.background = element_rect(fill = "grey90"),
    strip.text       = element_text(face = "bold"),
    panel.grid = element_blank()
  )