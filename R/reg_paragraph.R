#' Create a paper-ready regression paragraph
#'
#' @param model An object created by [stats::lm()].
#' @param labels Optional named character vector or list for prettier labels.
#' @param dep_label Optional clean label for the dependent variable.
#' @param focus Optional character vector of coefficient names to emphasize.
#' @param digits Number of decimal places in written estimates.
#' @param effect_unit Unit to use for dependent-variable effects.
#'
#' @return A single character string formatted as a paragraph.
#' @export
reg_paragraph <- function(model,
                          labels = NULL,
                          dep_label = NULL,
                          focus = NULL,
                          digits = 3,
                          effect_unit = "units") {
  .check_lm(model)

  if (is.null(focus)) {
    focus <- .coef_terms(model)
  }

  predictors <- .predictor_terms(model)
  dep <- .dep_var(model, labels, dep_label)
  predictor_labels <- vapply(
    predictors,
    .pretty_name,
    character(1),
    labels = labels
  )

  intro <- paste0(
    "The regression estimates ",
    dep,
    " as a function of ",
    paste(predictor_labels, collapse = ", "),
    "."
  )

  coefficient_text <- paste(
    vapply(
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
    ),
    collapse = " "
  )

  fit <- model_fit(model, digits = digits)
  fit_text <- paste0(
    "Overall, the model uses ",
    fit$n,
    " observations and explains ",
    .format_num(100 * fit$r_squared, 1),
    "% of the variation in ",
    dep,
    "."
  )

  paste(intro, coefficient_text, fit_text)
}
