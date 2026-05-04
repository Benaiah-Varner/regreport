\name{interpret_coef}
\alias{interpret_coef}
\title{Interpret one regression coefficient in plain English}
\usage{interpret_coef(model, variable, labels = NULL, dep_label = NULL, digits = 3, effect_unit = "units")}
\arguments{
  \item{model}{An object created by \code{stats::lm()}.}
  \item{variable}{Name of the coefficient to interpret.}
  \item{labels}{Optional named character vector or list for prettier labels.}
  \item{dep_label}{Optional clean label for the dependent variable.}
  \item{digits}{Number of decimal places in the written estimate.}
  \item{effect_unit}{Unit to use for the dependent-variable effect.}
}
\value{A character string containing a plain-English interpretation.}
\description{Uses coefficient estimates, p-values, and a sentence template to explain one coefficient.}
