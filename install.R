# Installs the R packages used in Time_Series_Project.ipynb
packages <- c("forecast", "ggplot2", "astsa", "portes", "nortest", "IRkernel")
missing <- packages[!packages %in% rownames(installed.packages())]
if (length(missing) > 0) install.packages(missing, repos = "https://cloud.r-project.org")

# Registers the R kernel in Jupyter
IRkernel::installspec(user = TRUE)
