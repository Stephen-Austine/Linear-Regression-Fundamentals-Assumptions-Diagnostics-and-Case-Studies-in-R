# Installs the CRAN packages used in this repository.
pkgs <- c("GGally", "car", "corrplot", "ggplot2", "lmtest", "magrittr")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
