#' Interpret one regression coefficient in plain English
#'
#' @param model An object created by [stats::lm()].
#' @param variable Name of the coefficient to interpret.
#' @param labels Optional named character vector or list for prettier labels.
#' @param dep_label Optional clean label for the dependent variable.
#' @param digits Number of decimal places in the written estimate.
#' @param effect_unit Unit to use for the dependent-variable effect.
#'
#' @return A character string containing a plain-English interpretation.
#' @export
interpret_coef <- function(model,
                           variable,
                           labels = NULL,
                           dep_label = NULL,
                           digits = 3,
                           effect_unit = "units") {
  .check_lm(model)
  .validate_variable(model, variable)

  coef_matrix <- summary(model)$coefficients
  estimate <- coef_matrix[variable, "Estimate"]
  p_value <- coef_matrix[variable, "Pr(>|t|)"]

  variable_label <- .pretty_name(variable, labels)
  dependent_label <- .dep_var(model, labels, dep_label)
  direction <- .direction_word(estimate)
  effect <- .format_num(abs(estimate), digits)
  sig_text <- .p_value_label(p_value)
  holding <- .holding_text(model)

  paste0(
    "A one-unit increase in ",
    variable_label,
    " is associated with a ",
    effect,
    " ",
    effect_unit,
    " ",
    direction,
    " in ",
    dependent_label,
    ", ",
    holding,
    ". This relationship is ",
    sig_text,
    "."
  )
}
