\name{reg_paragraph}
\alias{reg_paragraph}
\title{Create a paper-ready regression paragraph}
\usage{reg_paragraph(model, labels = NULL, dep_label = NULL, focus = NULL, digits = 3, effect_unit = "units")}
\arguments{
  \item{model}{An object created by \code{stats::lm()}.}
  \item{labels}{Optional named character vector or list for prettier labels.}
  \item{dep_label}{Optional clean label for the dependent variable.}
  \item{focus}{Optional character vector of coefficient names to emphasize.}
  \item{digits}{Number of decimal places in written estimates.}
  \item{effect_unit}{Unit to use for dependent-variable effects.}
}
\value{A single character string formatted as a paragraph.}
\description{Creates a compact regression interpretation paragraph.}
