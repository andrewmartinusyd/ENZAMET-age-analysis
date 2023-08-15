
library(tidyverse)
library(haven)
library(knitr)
library(dplyr)
library(summarytools)
library(lubridate)
library(gtsummary)
library(officer)
library(tidyverse)
library(flextable)
library(janitor)
library(labelled)
library(gtreg)
library(survival)
library(survminer)
library(glmulti)
library(modelsummary)
library(wrapr) #for use with string-interpolation to substitute values into a string (sinterp)
library(english)
library(rlang)
library(Publish)
library(forestplot)

vad <- "Y:/Statistics/1 STUDIES/Oncology/ANZUP/ENZAMET/8.5 Analysis/11 N470/03 Manuscript/data/VAD/"
raw <- "Y:/Statistics/1 STUDIES/Oncology/ANZUP/ENZAMET/8.5 Analysis/11 N470/03 Manuscript/data/RAW_RDE_labelled/"
qol <- "Y:/Statistics/1 STUDIES/Oncology/ANZUP/ENZAMET/8.5 Analysis/07 QoL/Manuscript/data/vad/"

extractdate <- lubridate::as_date(file.info(paste0(raw,"/rd_frmenroldet.sas7bdat"))$mtime)


options(knitr.kable.NA = '')

set_flextable_defaults(font.family = "Calibri",
                       font.size = 11,
                       padding = 2,
                       table.layout = "autofit")

border = fp_border(color = "black", style = "solid", width = 1)





