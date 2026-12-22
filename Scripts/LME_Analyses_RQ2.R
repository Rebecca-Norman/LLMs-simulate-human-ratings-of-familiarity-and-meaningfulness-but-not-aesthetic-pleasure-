## Do LLM judgements of novel poetic devices, conventional, and anomalous language
## compare to humans, and is this influenced by context ########################

# This script contains the code to conduct the LME analyses investigating whether
# human and LLM judgements for each rating type (familiarity, meaningfulness, pleasure)
# correspond and whether this is affected by context (full vs reduced), and condition
# (creative, conventional, anomalous).

################################################################################

# Load packages

library(lme4)
library(tidyverse)
library(ggplot2)
library(emmeans)
library(lmerTest)

library(interactions)

# set wordking directory

setwd("Data File Source Folder")

# read in data
dat <- read.csv("Combined_Data_Long.csv")

# subset by rating type

familiarity <- dat %>% subset(rating_type == "familiarity")
meaningfulness <- dat %>% subset(rating_type == "meaningfulness")
pleasure <- dat %>% subset(rating_type == "pleasure")

##############################################################################

## Analyse using separate models for each phenomenon as in Ungerer & Armstrong (2026)

### Verbing ##################################################################


mod_familiarity_vrb <- lmer(scale(rating) ~ norm_type * condition * context +
                        (1|item), # no intercept for participant
                        data = filter(familiarity, phenomenon == "verbing"))

summary(mod_familiarity_vrb)

# Save model output
summary_lines <- capture.output(summary(mod_familiarity_vrb))
writeLines(summary_lines, con = "path/model_summary.txt")

## Inspect 3 way interaction

fam_vrb_plot <- interact_plot(mod_familiarity_vrb,
                              pred = condition,
                              modx = norm_type,
                              mod2 = context)



# test differences with emmeans

emm_familiarity_3way <- emmeans(mod_familiarity_vrb, ~ norm_type|context  *condition)
pairs(emm_familiarity_3way, adjust = "holm")

pairs_summary <- capture.output(pairs(emm_familiarity_3way, adjust = "holm"))
writeLines(pairs_summary, con = "path/model_summary.txt")


###############################################################################

mod_meaningfulness_vrb <- lmer(scale(rating) ~ norm_type * condition * context +
                             (1|item), # no intercept for participant
                           data = filter(meaningfulness, phenomenon == "verbing"))

summary(mod_meaningfulness_vrb)


summary_lines <- capture.output(summary(mod_meaningfulness_vrb))
writeLines(summary_lines, con = "path/model_summary.txt")

# Inspect three-way interaction

vrb_mean_plot <- interact_plot(mod_meaningfulness_vrb,
                               pred = condition,
                               modx = norm_type,
                               mod2 = context)


# test differences with emmeans

emm_meaningfulness_3way <- emmeans(mod_meaningfulness_vrb, ~  norm_type | condition * context)
pairs(emm_meaningfulness_3way, adjust = "holm")


pairs_summary <- capture.output(pairs(emm_meaningfulness_3way, adjust = "holm"))
writeLines(pairs_summary, con = "path/model_summary.txt")


###############################################################################

mod_pleasure_vrb <- lmer(scale(rating) ~ norm_type * condition * context +
                      (1|item), # no intercept for participant
                    data = filter(pleasure, phenomenon =="verbing"))

summary(mod_pleasure_vrb)

summary_lines <- capture.output(summary(mod_pleasure_vrb))
writeLines(summary_lines, con = "path/model_summary.txt")

# Inspect three-way interaction

vrb_pl_plot <- interact_plot(mod_pleasure_vrb,
                               pred = condition,
                               modx = norm_type,
                               mod2 = context)


# test for differences with emmeans

emm_pleasure_3way <- emmeans(mod_pleasure_vrb, ~ condition|context * norm_type)
pairs(emm_pleasure_3way_2, adjust = "holm")

pairs_summary <- capture.output(pairs(emm_pleasure_3way, adjust = "holm"))
writeLines(pairs_summary, con = "path/model_summary.txt")


#_______________________________________________________________________________

### Metaphor ###################################################################


mod_familiarity_met <- lmer(scale(rating) ~ norm_type * condition * context +
                              (1|item), # no intercept for participant
                            data = filter(familiarity, phenomenon == "metaphor"))

summary(mod_familiarity_met)

# Save model output

summary_lines <- capture.output(summary(mod_familiarity_met))
writeLines(summary_lines, con = "path/model_summary.txt")

# test differences with emmeans (two way interactions between norm type and context and norm type and condition)


emm_met_cond_norm <- emmeans(mod_familiarity_met, ~ norm_type|condition)
pairs(emm_met_cond_norm, adjust = "holm")

pairs_summary <- capture.output(pairs(emm_met_cond_norm, adjust = "holm"))
writeLines(pairs_summary, con = "path/model_summary.txt")


emm_met_context_norm <- emmeans(mod_familiarity_met, ~ context| norm_type)
pairs(emm_met_context_norm, adjust = "holm")

pairs_summary <- capture.output(pairs(emm_met_context_norm, adjust = "holm"))
writeLines(pairs_summary, con = "path/model_summary.txt")


###############################################################################

mod_meaningfulness_met <- lmer(scale(rating) ~ norm_type * condition * context +
                                 (1|item), # no intercept for participant
                               data = filter(meaningfulness, phenomenon == "metaphor"))

summary(mod_meaningfulness_met)


summary_lines <- capture.output(summary(mod_meaningfulness_met))
writeLines(summary_lines, con = "path/model_summary.txt")

# inspect 3 way interaction

mean_met_plot <- interact_plot(mod_meaningfulness_met,
                               pred = condition,
                               modx = norm_type,
                               mod2 = context)


# test differences with emmeans


emm_meaningfulness_3way_met <- emmeans(mod_meaningfulness_met, ~ norm_type | context * condition)
pairs(emm_meaningfulness_3way_met, adjust = "holm")


pairs_summary <- capture.output(pairs(emm_meaningfulness_3way_met, adjust = "holm"))
writeLines(pairs_summary, con = "path/model_summary.txt")



###############################################################################

mod_pleasure_met <- lmer(scale(rating) ~ norm_type * condition * context +
                           (1|item), # no intercept for participant
                         data = filter(pleasure, phenomenon == "metaphor"))

summary(mod_pleasure_met)

summary_lines <- capture.output(summary(mod_pleasure_met))
writeLines(summary_lines, con = "path/model_summary.txt")

## Inspect three-way interaction

pleasure_met_plot <- interact_plot(mod_pleasure_met,
                                   pred = condition,
                                   modx = norm_type,
                                   mod2 = context)

# test for differences with emmeans



emm_pleasure_3way_met <- emmeans(mod_pleasure_met, ~ condition | norm_type * context)
pairs(emm_pleasure_3way_met, adjust = "holm")


pairs_summary <- capture.output(pairs(emm_pleasure_3way_met, adjust = "holm"))
writeLines(pairs_summary, con = "path/model_summary.txt")
