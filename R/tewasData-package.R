#' tewasData: the tree maps of the tewas package
#'
#' ExperimentHub companion to \pkg{tewas}. Bioconductor software packages are
#' capped at 5 MB per file, and the map of the EPIC arrays is larger than that, so
#' the maps live on the Hub and are fetched on first use (then cached locally by
#' ExperimentHub). Direct access goes through \code{\link{tewasData}} or the
#' named accessors.
#'
#' A tree map places each probe of an array in a topologically associating domain
#' (TAD) and, where a published blood catalog has one, in a region of co-methylated
#' probes. Every membership is fixed from published resources and from chromosomal
#' position (hg38) before any outcome is read.
#'
#' Sources: the TADs of GM12878 (Rao et al. 2014; the 3D Genome Browser call set,
#' hg38); the co-methylated regions of CoMeBack (Gatev et al. 2020); the correlated
#' methylation units of Jajoo et al. (2023); the probe positions of the hg38
#' manifests of the Zhou lab (SeSAMe). The conversion is in
#' \code{inst/scripts/make-data.R}, and each table is identified by its sha256.
#'
#' Provenance of the code: the choice of the sources, and every rule by which a
#' probe enters a map, are the author's. The R code was drafted and edited with
#' the assistance of Claude (Anthropic), and was run, tested and checked by the
#' author. The package follows the author's package cpgdirectionData.
#'
#' @importFrom ExperimentHub ExperimentHub
#' @importFrom AnnotationHub query
#' @docType package
#' @name tewasData-package
#' @aliases tewasData-package
"_PACKAGE"
