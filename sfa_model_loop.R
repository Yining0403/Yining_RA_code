
library(frontier)

# List of five different efficiency model formulas (replace with actual formulas)
efficiency_models <- list(
  y ~ x1 + x2,
  y ~ x1 + x3,
  y ~ x2 + x3,
  y ~ x1 + x2 + x3,
  y ~ x1 + x2 + x3 + x4
)

# List of all possible inefficiency variables (replace with your actual variables)
ineff_vars <- c("z1", "z2", "z3", "z4")
install.packages("gtools")
# Function to generate all possible combinations of inefficiency variables
library(gtools)
ineff_combinations <- unlist(lapply(1:length(ineff_vars), function(k) {
  combinations(length(ineff_vars), k, ineff_vars, simplify = FALSE)
}), recursive = FALSE)

# Placeholder for results
results <- list()

# Loop over efficiency models and inefficiency combinations
for (i in seq_along(efficiency_models)) {
  eff_formula <- efficiency_models[[i]]

  best_model <- NULL
  best_aic <- Inf

  for (ineff in ineff_combinations) {
    ineff_formula <- as.formula(paste("~", paste(ineff, collapse = " + ")))

    model <- tryCatch({
      sfa(eff_formula, ineff_formula, data = df)
    }, error = function(e) NULL)

    if (!is.null(model)) {
      model_aic <- AIC(model)
      if (model_aic < best_aic) {
        best_aic <- model_aic
        best_model <- model
      }
    }
  }

  results[[i]] <- best_model
}

# Now `results` list contains the best model (based on AIC) for each efficiency formula


library(frontier)

results <- list()

# Shared dataset for models 1-3
for (model_id in 1:3) {
  for (j in seq_along(ineff)) {
    ineff_formula <- paste(ineff[[j]], collapse = " + ")
    full_formula <- as.formula(paste(formulas[[model_id]], "|", ineff_formula))
    
    model <- tryCatch({
      sfa(full_formula, data = df_main)
    }, error = function(e) NA)
    
    results[[paste0("model", model_id, "_ineff", j)]] <- model
  }
}

# Models 4 and 5 (same formula as model 1), different datasets
alt_datasets <- list(df_alt1, df_alt2)

for (i in 1:2) {
  for (j in seq_along(ineff)) {
    ineff_formula <- paste(ineff[[j]], collapse = " + ")
    full_formula <- as.formula(paste(formulas[[1]], "|", ineff_formula))
    
    model <- tryCatch({
      sfa(full_formula, data = alt_datasets[[i]])
    }, error = function(e) NA)
    
    results[[paste0("alt_model", i+3, "_ineff", j)]] <- model
  }
}