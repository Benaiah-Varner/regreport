\name{reg_summary}
\alias{reg_summary}
\title{Create plain-English interpretations for regression coefficients}
\usage{reg_summary(model, labels = NULL, dep_label = NULL, focus = NULL, digits = 3, effect_unit = "units", include_fit = TRUE)}
\arguments{
  \item{model}{An object created by \code{stats::lm()}.}
  \item{labels}{Optional named character vector or list for prettier labels.}
  \item{dep_label}{Optional clean label for the dependent variable.}
  \item{focus}{Optional character vector of coefficient names to explain.}
  \item{digits}{Number of decimal places in written estimates.}
  \item{effect_unit}{Unit to use for dependent-variable effects.}
  \item{include_fit}{Logical. If \code{TRUE}, append a model-fit sentence.}
}
\value{A single character string with one sentence per coefficient.}
\description{Creates plain-English coefficient interpretations for an \code{lm} model.}
