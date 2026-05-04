\name{plot_regression}
\alias{plot_regression}
\title{Plot a simple regression relationship}
\usage{plot_regression(data, x, y, x_label = NULL, y_label = NULL, main = NULL, add_line = TRUE, ...)}
\arguments{
  \item{data}{A data frame.}
  \item{x}{Unquoted column name or string for the x variable.}
  \item{y}{Unquoted column name or string for the y variable.}
  \item{x_label}{Optional x-axis label.}
  \item{y_label}{Optional y-axis label.}
  \item{main}{Optional plot title.}
  \item{add_line}{Logical. If \code{TRUE}, add an OLS fitted line.}
  \item{...}{Additional arguments passed to \code{graphics::plot()}.}
}
\value{Invisibly returns the fitted \code{lm} object used for the line.}
\description{Creates a base R scatterplot with an optional OLS fitted line.}
