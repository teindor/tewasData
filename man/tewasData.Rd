\name{tewasData}
\alias{tewasData}
\title{Retrieve one tewas tree map}
\usage{
tewasData(name)
}
\arguments{
\item{name}{One of \code{tewasData_resources()$name}.}
}
\value{
A \code{data.frame} with one row per probe and the columns \code{cpg},
\code{chr}, \code{pos}, \code{tad_id}, \code{tad_start}, \code{tad_end},
\code{tad_consensus}, \code{dmr1_unit} and \code{dmr1_source}. An empty
\code{dmr1_unit} means that the probe is in no cataloged region. The attributes
\code{source_sha256} and \code{text_sha256} identify the table it
was converted from.
}
\description{
Fetches the named resource from ExperimentHub (cached locally by the Hub
after the first download), or from a local directory when
\code{options(tewasData.local = "<dir>")} is set -- the directory must hold
the resource as \code{"<name>.rds"}. The local mode serves air-gapped
machines and lets tewas run against a pinned snapshot.
}
\examples{
# The default retrieval is ExperimentHub (cached after first use):
#   tree <- tewasData("treeB_epic_hg38")
# The local mode serves the same files from a directory, demonstrated
# here with a stand-in so the example runs without network access:
d <- tempfile(); dir.create(d)
saveRDS(data.frame(cpg = "cg00000029", chr = "chr16", pos = 53434200L),
        file.path(d, "treeB_hm450_hg38.rds"))
old <- options(tewasData.local = d)
tree <- tewasData("treeB_hm450_hg38")
head(tree)
options(old)
}
