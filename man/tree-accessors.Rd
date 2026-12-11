\name{tree-accessors}
\alias{tree-accessors}
\alias{getTreeBHm450}
\alias{getTreeBEpic}
\title{Named accessors for the tree maps}
\usage{
getTreeBHm450()

getTreeBEpic()
}
\value{
A \code{data.frame}; see \code{\link{tewasData}}.
}
\description{
Convenience wrappers around \code{\link{tewasData}}: \code{getTreeBHm450()}
returns the map for the 450K array and \code{getTreeBEpic()} the map for the
EPIC arrays, which holds the 450K map unchanged.
}
\examples{
# Hub retrieval (default):  tree <- getTreeBEpic()
# Local-mode stand-in so the example runs without network access:
d <- tempfile(); dir.create(d)
saveRDS(data.frame(cpg = "cg00000029", chr = "chr16", pos = 53434200L),
        file.path(d, "treeB_epic_hg38.rds"))
old <- options(tewasData.local = d)
head(getTreeBEpic())
options(old)
}
