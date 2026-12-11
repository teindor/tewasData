\name{tewasData_resources}
\alias{tewasData_resources}
\title{The tree maps this package serves}
\usage{
tewasData_resources()
}
\value{
A \code{data.frame} with one row per resource: \code{name} (the identifier
accepted by \code{\link{tewasData}}), \code{title} (the ExperimentHub
title), \code{description}, \code{genome}, \code{rows} (probes), and the
sha256 of the locked table the resource was converted from
(\code{source_sha256} of the gzip file, \code{text_sha256} of its text).
}
\description{
The registry of resources, with the identity of each locked table.
}
\examples{
tewasData_resources()[, c("name", "genome", "rows")]
}
