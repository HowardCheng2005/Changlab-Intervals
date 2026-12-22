# github functionality
usethis::use_git()
usethis::use_github()

# Install dplyr, ditdistrplus (only needs to be done once)
install.packages("dplyr")
install.packages("fitdistrplus")

# Load packages into your current R session (required every time you restart R)
library(dplyr)
library(fitdistrplus)
library(readr)
library(fitdistrplus)

# download datasets
Specimen_001_wt_fcs <- read_csv("events/Specimen_001_wt -.fcs.csv")
View(Specimen_001_wt_fcs)

Specimen_001_wt_5min_3x_fcs <- read_csv("events/Specimen_001_wt 5min 3x.fcs.csv")
View(Specimen_001_wt_5min_3x_fcs)

Specimen_001_wt_trans_fcs <- read_csv("events/Specimen_001_wt trans.fcs.csv")
View(Specimen_001_wt_trans_fcs)

## get only YG610/20-A data from the specimens

# Extract the fluorescence column as a numeric vector
YG610_specimen_001_wt <- as.numeric(
  Specimen_001_wt_fcs[["YG610/20-A"]]
)

# Check the extracted values
str(YG610_specimen_001_wt)
length(YG610_specimen_001_wt)
is.numeric(YG610_specimen_001_wt)

# Fit a normal distribution
fitted_dist_wt <- fitdist(YG610_specimen_001_wt, "norm")

# Show parameter estimates and diagnostic plots
summary(fitted_dist_wt)
plot(fitted_dist_wt)