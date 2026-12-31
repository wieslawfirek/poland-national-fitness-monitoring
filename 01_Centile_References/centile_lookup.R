# Reference-use utility for frozen ST2025_B4e6_v1.
# No source data or fitting required. Uses gamlss.dist probability functions.
load_reference <- function(directory = ".") {
  if (!requireNamespace("gamlss.dist", quietly = TRUE))
    stop("Install gamlss.dist (source version 6.1.11).")
  read <- function(name) read.csv(file.path(directory, name), stringsAsFactors = FALSE)
  list(
    daily = read("model_parameters_daily.csv.gz"),
    decimal = read("centiles_decimal.csv"),
    annual = read("centiles_annual.csv"),
    monthly = read("centiles_monthly.csv")
  )
}

reference_row <- function(tables, test, sex, age, grid = "daily") {
  if (!grid %in% c("daily", "decimal", "monthly", "annual")) stop("Unknown grid.")
  if (length(age) != 1L || !is.finite(age)) stop("Age must be a finite number.")
  d <- tables[[grid]]
  a <- d[d$test == test & d$sex == sex & abs(d$age_decimal - age) < 1e-8, ]
  if (nrow(a) != 1L) stop("No unique matching published model age. Do not extrapolate; use the documented age grids.")
  a
}

distribution_eval <- function(row, kind, value) {
  family <- row$family[[1]]
  if (!family %in% c("BCCG", "BCT", "BCPE")) stop("Unsupported family.")
  f <- getExportedValue("gamlss.dist", paste0(kind, family))
  args <- list(value, mu = row$mu[[1]], sigma = row$sigma[[1]], nu = row$nu[[1]])
  if (family != "BCCG") args$tau <- row$tau[[1]]
  do.call(f, args)
}

reference_quantile <- function(tables, test, sex, age, p, grid = "daily") {
  if (any(!is.finite(p) | p <= 0 | p >= 1)) stop("Probability must lie strictly between zero and one.")
  distribution_eval(reference_row(tables, test, sex, age, grid), "q", p)
}

reference_position <- function(tables, test, sex, age, score, grid = "daily") {
  row <- reference_row(tables, test, sex, age, grid)
  limits <- switch(test, beep = c(1,180,1), standing_long_jump_cm = c(15,350,1),
                   plank_sec = c(1,1000,0.01), shuttle_run_10x5_sec = c(12,60,0.01),
                   stop("Unknown test."))
  if (length(score) != 1L || !is.finite(score) || score < limits[1] || score > limits[2] ||
      abs(score / limits[3] - round(score / limits[3])) > 1e-7)
    stop("Result outside reference QC or measurement resolution.")
  delta <- limits[3] / 2
  cdf <- function(x) if (x <= 0) 0 else distribution_eval(row, "p", x)
  lower <- cdf(score - delta)
  upper <- cdf(score + delta)
  data.frame(cdf_at_score_pct = 100 * cdf(score),
             lower_pct = 100 * lower, upper_pct = 100 * upper,
             model_midrank_pct = 50 * (lower + upper),
             higher_score_is_better = test != "shuttle_run_10x5_sec")
}

# Check the probability functions and stored model parameters against every
# published decimal-grid quantile. Expected numerical precision is relative,
# not the number of decimal digits printed in the tables.
check_reference <- function(tables, tolerance = 1e-6) {
  d <- tables$decimal
  pcols <- grep("^P[0-9]+$", names(d), value = TRUE)
  probs <- as.numeric(sub("^P", "", pcols)) / 100
  err <- vapply(seq_len(nrow(d)), function(i) {
    predicted <- distribution_eval(d[i, ], "q", probs)
    expected <- as.numeric(unlist(d[i, pcols], use.names = FALSE))
    max(abs(predicted - expected) / pmax(1, abs(expected)))
  }, numeric(1))
  if (any(!is.finite(err)) || max(err) > tolerance)
    stop("Stored quantiles do not match installed probability functions.")
  invisible(max(err))
}
