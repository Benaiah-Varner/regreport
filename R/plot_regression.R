#' Plot a simple regression relationship
#'
#' @param data A data frame.
#' @param x Unquoted column name or string for the x variable.
#' @param y Unquoted column name or string for the y variable.
#' @param x_label Optional x-axis label.
#' @param y_label Optional y-axis label.
#' @param main Optional plot title.
#' @param add_line Logical. If `TRUE`, add an OLS fitted line.
#' @param ... Additional arguments passed to [graphics::plot()].
#'
#' @return Invisibly returns the fitted `lm` object used for the line.
#' @export
plot_regression <- function(data,
                            x,
                            y,
                            x_label = NULL,
                            y_label = NULL,
                            main = NULL,
                            add_line = TRUE,
                            ...) {
  if (!is.data.frame(data)) {
    stop("`data` must be a data frame.", call. = FALSE)
  }

  x_expr <- substitute(x)
  y_expr <- substitute(y)

  x_name <- if (is.character(x_expr)) as.character(x_expr) else deparse(x_expr)
  y_name <- if (is.character(y_expr)) as.character(y_expr) else deparse(y_expr)

  if (!x_name %in% names(data)) {
    stop("`x` was not found in `data`.", call. = FALSE)
  }

  if (!y_name %in% names(data)) {
    stop("`y` was not found in `data`.", call. = FALSE)
  }

  if (is.null(x_label)) {
    x_label <- x_name
  }

  if (is.null(y_label)) {
    y_label <- y_name
  }

  if (is.null(main)) {
    main <- paste(y_label, "vs.", x_label)
  }

  graphics::plot(
    data[[x_name]],
    data[[y_name]],
    xlab = x_label,
    ylab = y_label,
    main = main,
    ...
  )

  model <- stats::lm(stats::reformulate(x_name, response = y_name), data = data)

  if (isTRUE(add_line)) {
    graphics::abline(model, lwd = 2)
  }

  invisible(model)
}
