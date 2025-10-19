#Set up environment

packageLoad <-
  function(x) {
    for (i in 1:length(x)) {
      #for a given package name
      if (!x[i] %in% installed.packages()) {
        #it will check if you already
        #installed the package
        install.packages(x[i])  #if not, it will install the package
      }
      library(x[i], character.only = TRUE)  #if the package is already
      #installed, it will load the library or package
    }
  }

packages <- c(
  "tidyverse",
  "palmerpenguins",
  "rmarkdown",
  "ggthemes",
  "RColorBrewer",
  "viridis",
  "ggdark",
  "plotly",
  "lterdatasampler",
  "rstatix"
)

#Load in packages
packageLoad(packages)