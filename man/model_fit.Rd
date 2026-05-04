\name{model_fit}
\alias{model_fit}
\title{Summarize model fit statistics}
\usage{model_fit(model, digits = 3)}
\arguments{
  \item{model}{An object created by \code{stats::lm()}.}
  \item{digits}{Number of decimal places to round numeric columns.}
}
\value{A one-row data frame with model fit statistics.}
\description{Returns common OLS model fit statistics.}
