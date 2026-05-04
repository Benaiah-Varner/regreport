#' Summarize model fit statistics
#'
#' @param model An object created by [stats::lm()].
#' @param digits Number of decimal places to round numeric columns.
#'
#' @return A one-row data frame with model fit statistics.
#' @export
model_fit <- function(model, digits = 3) {
  .check_lm(model)

  model_summary <- summary(model)
  fstat <- model_summary$fstatistic

  if (is.null(fstat)) {
    f_value <- NA_real_
    f_p_value <- NA_real_
  } else {
    f_value <- unname(fstat["value"])
    f_p_value <- stats::pf(
      q = fstat["value"],
      df1 = fstat["numdf"],
      df2 = fstat["dendf"],
      lower.tail = FALSE
    )
  }

  data.frame(
    n = stats::nobs(model),
    r_squared = .round_num(model_summary$r.squared, digits),
    adj_r_squared = .round_num(model_summary$adj.r.squared, digits),
    residual_std_error = .round_num(model_summary$sigma, digits),
    f_statistic = .round_num(f_value, digits),
    f_p_value = .round_num(f_p_value, digits),
    row.names = NULL,
    check.names = FALSE
  )
}
