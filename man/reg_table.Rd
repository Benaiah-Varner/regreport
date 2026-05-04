\name{reg_table}
\alias{reg_table}
\title{Create a clean regression table}
\usage{reg_table(model, labels = NULL, digits = 3, conf_int = FALSE, conf_level = 0.95)}
\arguments{
  \item{model}{An object created by \code{stats::lm()}.}
  \item{labels}{Optional named character vector or list for prettier labels.}
  \item{digits}{Number of decimal places to round numeric columns.}
  \item{conf_int}{Logical. If \code{TRUE}, include confidence intervals.}
  \item{conf_level}{Confidence level for intervals when \code{conf_int = TRUE}.}
}
\value{A data frame containing coefficient estimates and test statistics.}
\description{Creates a clean regression table from an \code{lm} model.}
