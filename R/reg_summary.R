#' Create plain-English interpretations for regression coefficients
#'
#' @param model An object created by [stats::lm()].
#' @param labels Optional named character vector or list for prettier labels.
#' @param dep_label Optional clean label for the dependent variable.
#' @param focus Optional character vector of coefficient names to explain.
#' @param digits Number of decimal places in written estimates.
#' @param effect_unit Unit to use for dependent-variable effects.
#' @param include_fit Logical. If `TRUE`, append a model-fit sentence.
#'
#' @return A single character string with one sentence per coefficient.
#' @export
reg_summary <- function(model,
                        labels = NULL,
                        dep_label = NULL,
                        focus = NULL,
                        digits = 3,
                        effect_unit = "units",
                        include_fit = TRUE) {
  .check_lm(model)

  if (is.null(focus)) {
    focus <- .coef_terms(model)
  }

  if (length(focus) == 0) {
    stop("No non-intercept coefficients were found to interpret.", call. = FALSE)
  }

  sentences <- vapply(
    focus,
    function(variable) {
      interpret_coef(
        model = model,
        variable = variable,
        labels = labels,
        dep_label = dep_label,
        digits = digits,
        effect_unit = effect_unit
      )
    },
    character(1)
  )

  if (isTRUE(include_fit)) {
    fit <- model_fit(model, digits = digits)
    dep <- .dep_var(model, labels, dep_label)
    fit_sentence <- paste0(
      "The model explains ",
      .format_num(100 * fit$r_squared, 1),
      "% of the variation in ",
      dep,
      " and has an adjusted R-squared of ",
      .format_num(fit$adj_r_squared, digits),
      "."
    )
    sentences <- c(sentences, fit_sentence)
  }

  paste(sentences, collapse = "\n\n")
}
