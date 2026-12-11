#' tewasData: the tree maps of the tewas package
#'
#' ExperimentHub companion to \pkg{tewas}. Bioconductor software packages
#' are capped at 5 MB per file; the tree maps served here are larger than
#' that, so they live on the Hub and are fetched on first use (then cached
#' locally by ExperimentHub). Direct access goes through
#' \code{\link{tewasData}} or the named accessors.
#'
#' A tree map (Tree B) places each array probe in a topologically
#' associating domain (TAD) and, where a published blood catalog has one,
#' in a tier-1 co-methylated unit. Every membership is fixed from published
#' resources and chromosomal position (hg38) before any outcome is read.
#'
#' Provenance: the resources are converted by
#' \code{inst/scripts/make-data.R} from the locked tables of the tewas
#' project, each identified by its sha256. Sources of the tables: TADs of
#' GM12878 (Rao et al. 2014, the 3D Genome Browser call set, hg38); the
#' co-methylated regions of CoMeBack (Gatev et al. 2020); the correlated
#' methylation units of Jajoo et al. (2023); probe positions from the
#' SeSAMe (Zhou lab) hg38 manifests.
#'
#' @importFrom ExperimentHub ExperimentHub
#' @importFrom AnnotationHub query
#' @docType package
#' @name tewasData-package
#' @aliases tewasData-package
"_PACKAGE"
