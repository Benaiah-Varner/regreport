#' Create a clean regression table
#'
#' @param model An object created by [stats::lm()].
#' @param labels Optional named character vector or list for prettier labels.
#' @param digits Number of decimal places to round numeric columns.
#' @param conf_int Logical. If `TRUE`, include confidence intervals.
#' @param conf_level Confidence level for intervals when `conf_int = TRUE`.
#'
#' @return A data frame containing coefficient estimates and test statistics.
#' @export
reg_table <- function(model,
                      labels = NULL,
                      digits = 3,
                      conf_int = FALSE,
                      conf_level = 0.95) {
  .check_lm(model)

  coef_matrix <- summary(model)$coefficients

  output <- data.frame(
    term = rownames(coef_matrix),
    label = vapply(
      rownames(coef_matrix),
      .pretty_name,
      character(1),
      labels = labels
    ),
    estimate = .round_num(coef_matrix[, "Estimate"], digits),
    std_error = .round_num(coef_matrix[, "Std. Error"], digits),
    t_value = .round_num(coef_matrix[, "t value"], digits),
    p_value = .round_num(coef_matrix[, "Pr(>|t|)"], digits),
    significance = vapply(
      coef_matrix[, "Pr(>|t|)"],
      .significance_star,
      character(1)
    ),
    row.names = NULL,
    check.names = FALSE
  )

  if (isTRUE(conf_int)) {
    ci <- stats::confint(model, level = conf_level)
    output$conf_low <- .round_num(ci[, 1], digits)
    output$conf_high <- .round_num(ci[, 2], digits)
  }

  output
}
