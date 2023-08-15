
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


#similar to SAS macro variables
#to use in place of variable use bquote(.()) e.g. replace 'itm_arm' with 'bquote(.(arm))'
arm = quote(dummy_itmarm) #update this to either itm_arm, dummy_itmarm  if using dummy/real tx allocations for ITT analysis set
arm_sfty = quote(dummy_itmarm_sfty) #update this to either itmarm_sfty, dummy_itmarm_sfty  if using dummy/real tx allocations for Safety analysis set
arm_pp = quote(dummy_itmarm_pp) #update this to either itmarm_pp, dummy_itmarm_pp if using dummy/real tx allocations for Per-Protocol set

experimental = quote(Dummy_Enza_LuPSMA) #update this to either Enzalutamide+Lu-PSMA or Dummy_Enza+Lu_PSMA 
exp <- quote(Dummy_LuPSMA_ENZA) # formatted values from SAS
control = quote(Dummy_Enza) #update this to either Enzalutamide or Dummy_Enza
ctrl <- quote(Dummy_ENZA) # formatted values from SAS


