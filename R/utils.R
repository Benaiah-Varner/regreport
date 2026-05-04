.check_lm <- function(model) {
  if (!inherits(model, "lm")) {
    stop("`model` must be an object created by stats::lm().", call. = FALSE)
  }
  invisible(TRUE)
}

.pretty_name <- function(name, labels = NULL) {
  if (is.null(labels)) {
    return(name)
  }

  if (is.list(labels)) {
    labels <- unlist(labels)
  }

  if (!is.null(names(labels)) && name %in% names(labels)) {
    return(as.character(labels[[name]]))
  }

  name
}

.dep_var <- function(model, labels = NULL, dep_label = NULL) {
  if (!is.null(dep_label)) {
    return(dep_label)
  }

  raw_dep <- paste(deparse(stats::formula(model)[[2]]), collapse = "")
  .pretty_name(raw_dep, labels)
}

.predictor_terms <- function(model) {
  attr(stats::terms(model), "term.labels")
}

.coef_terms <- function(model) {
  names(stats::coef(model))[names(stats::coef(model)) != "(Intercept)"]
}

.p_value_label <- function(p_value) {
  if (is.na(p_value)) {
    return("has no available p-value")
  }

  if (p_value < 0.01) {
    "statistically significant at the 1% level"
  } else if (p_value < 0.05) {
    "statistically significant at the 5% level"
  } else if (p_value < 0.10) {
    "marginally significant at the 10% level"
  } else {
    "not statistically significant"
  }
}

.significance_star <- function(p_value) {
  if (is.na(p_value)) {
    return("")
  }

  if (p_value < 0.001) {
    "***"
  } else if (p_value < 0.01) {
    "**"
  } else if (p_value < 0.05) {
    "*"
  } else if (p_value < 0.10) {
    "."
  } else {
    ""
  }
}

.round_num <- function(x, digits = 3) {
  ifelse(is.na(x), NA, round(x, digits))
}

.format_num <- function(x, digits = 3) {
  if (is.na(x)) {
    return("NA")
  }

  format(round(x, digits), nsmall = digits, trim = TRUE)
}

.direction_word <- function(estimate) {
  if (is.na(estimate)) {
    return("change")
  }

  if (estimate >= 0) {
    "increase"
  } else {
    "decrease"
  }
}

.holding_text <- function(model) {
  predictors <- .predictor_terms(model)

  if (length(predictors) <= 1) {
    "on average"
  } else {
    "holding the other variables constant"
  }
}

.validate_variable <- function(model, variable) {
  available <- .coef_terms(model)

  if (!variable %in% available) {
    msg <- paste0(
      "`variable` must be one of: ",
      paste(available, collapse = ", "),
      "."
    )
    stop(msg, call. = FALSE)
  }

  invisible(TRUE)
}
