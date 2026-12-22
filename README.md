# LLMs-simulate-human-ratings-of-familiarity-and-meaningfulness-but-not-aesthetic-pleasure-
Online repository containing the code, data, and reproducible analysis pipelines for LLMs simulate human ratings of familiarity and meaningfulness but not aesthetic pleasure for novel poetic language. Licensed for open reuse.

## README
### Prompts Folder 
Contains the API prompts used to obtain LLM estimates for each rating type for each poetic device. Each python file contains six prompts- familiarity, meaningfulness and pleasure for both metaphor and verbing in either full (full context) or reduced (nocontext) context.

### Scripts folder
Contains the R scripts used to conduct the analyses and create the figures presented in the MS. Note that across these some naming conventions differ to the paper- norm type refers to rating source (human or LLM), the context conditions are referred to as 'in context' and 'in isolation' rather than 'full context' and 'reduced context'.

### Data folder
Contains the .csv files containing the data used for the analyses. Variable names correspond to the R scripts.

### Model summaries
Contains the R output for the statistical analyses. This is divided by research question (RQ).

### Supplementary materials
Contains additional supplementary analyses that were not part of the main analyses. 
